Message-ID: <4BF10F93.60009@ladisch.de>
Date: Mon, 17 May 2010 11:42:43 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 3/3] firewire: cdev: allow multiple iso buffers
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
In-Reply-To: <4BF10F08.20204@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Move the iso buffer handling from the client structure into a separate
structure to allow multiple iso buffers per file handle.

Proper lifetime management of the iso buffers requires that we track
contexts that might reference buffer data.  This simple implementation
does not support more than one buffer per context, but since there was
only one buffer previously, this restriction is backwards compatible.

Loosely based on firewire-multiple-iso-dma-contexts.patch by
Jay Fenlason <fenlason@redhat.com>.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 include/linux/firewire-cdev.h |    5 -
 drivers/firewire/core-cdev.c  |  126 ++++++++++++++++++++++++++++------
 2 files changed, 107 insertions(+), 24 deletions(-)

--- a/include/linux/firewire-cdev.h
+++ b/include/linux/firewire-cdev.h
@@ -268,7 +268,7 @@ union fw_cdev_event {
  *     (2.6.33)  - IR has always packet-per-buffer semantics now, not one of
  *                 dual-buffer or packet-per-buffer depending on hardware
  *  3  (2.6.34)  - made &fw_cdev_get_cycle_timer reliable
- *     (TBD)     - allow multiple iso contexts
+ *     (TBD)     - allow multiple iso contexts and iso buffers
  */
 #define FW_CDEV_VERSION 3
 
@@ -539,7 +539,8 @@ struct fw_cdev_iso_packet {
  * which describe how to transmit from or receive into a contiguous region
  * of a mmap()'ed payload buffer.  As part of transmit packet descriptors,
  * a series of headers can be supplied, which will be prepended to the
- * payload during DMA.
+ * payload during DMA.  All packets of one isochronous context must use the
+ * same mmap()'ed payload buffer.
  *
  * The kernel may or may not queue all packets, but will write back updated
  * values of the @packets, @data and @size fields, so the ioctl can be
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -58,11 +58,9 @@ struct client {
 	wait_queue_head_t wait;
 	u64 bus_reset_closure;
 
-	struct fw_iso_buffer buffer;
-	unsigned long vm_start;
-
 	struct list_head link;
 	struct kref kref;
+	struct file *file;
 };
 
 static inline void client_get(struct client *client)
@@ -116,11 +114,18 @@ struct descriptor_resource {
 	u32 data[0];
 };
 
+struct iso_buffer {
+	struct client *client;
+	struct kref kref;
+	struct fw_iso_buffer buffer;
+};
+
 struct iso_context_resource {
 	struct client_resource resource;
 	struct kref kref;
 	struct client *client;
 	struct fw_iso_context *context;
+	struct iso_buffer *buffer;
 	u64 closure;
 };
 
@@ -226,6 +231,7 @@ static int fw_device_op_open(struct inod
 	INIT_LIST_HEAD(&client->event_list);
 	init_waitqueue_head(&client->wait);
 	kref_init(&client->kref);
+	client->file = file;
 
 	file->private_data = client;
 
@@ -865,12 +871,16 @@ static void iso_callback(struct fw_iso_c
 		    sizeof(e->interrupt) + header_length, NULL, 0);
 }
 
+static void iso_buffer_put(struct iso_buffer *b);
+
 static void release_iso_context_kref(struct kref *kref)
 {
 	struct iso_context_resource *r =
 			container_of(kref, struct iso_context_resource, kref);
 
 	fw_iso_context_destroy(r->context);
+	if (r->buffer)
+		iso_buffer_put(r->buffer);
 	kfree(r);
 }
 
@@ -917,6 +927,7 @@ static int ioctl_create_iso_context(stru
 		return -ENOMEM;
 	kref_init(&r->kref);
 	r->client = client;
+	r->buffer = NULL;
 	r->closure = a->closure;
 
 	r->context = fw_iso_context_create(client->device->card, a->type,
@@ -971,6 +982,8 @@ static struct iso_context_resource *get_
 	return context;
 }
 
+static void iso_buffer_get(struct iso_buffer *b);
+
 /* Macros for decoding the iso packet control header. */
 #define GET_PAYLOAD_LENGTH(v)	((v) & 0xffff)
 #define GET_INTERRUPT(v)	(((v) >> 16) & 0x01)
@@ -985,7 +998,10 @@ static int ioctl_queue_iso(struct client
 	struct fw_cdev_iso_packet __user *p, *end, *next;
 	struct iso_context_resource *ctx_resource;
 	struct fw_iso_context *ctx;
-	unsigned long payload, buffer_end, header_length;
+	struct mm_struct *mm = current->mm;
+	struct vm_area_struct *vma = NULL;
+	struct iso_buffer *buffer;
+	unsigned long vm_start, payload, buffer_end, header_length;
 	u32 control;
 	int count, ret = -EINVAL;
 	struct {
@@ -1008,13 +1024,37 @@ static int ioctl_queue_iso(struct client
 	 * and the a->data pointer is ignored.
 	 */
 
-	payload = (unsigned long)a->data - client->vm_start;
-	buffer_end = client->buffer.page_count << PAGE_SHIFT;
-	if (a->data == 0 || client->buffer.pages == NULL ||
-	    payload >= buffer_end) {
+	down_read(&mm->mmap_sem);
+	if (a->data)
+		vma = find_vma(mm, (unsigned long)a->data);
+	if (vma && vma->vm_file != client->file)
+		vma = NULL;
+	if (vma) {
+		buffer = vma->vm_private_data;
+		vm_start = vma->vm_start;
+		buffer_end = buffer->buffer.page_count << PAGE_SHIFT;
+	} else {
+		buffer = NULL;
+		vm_start = 0;
+		buffer_end = 0;
+	}
+	payload = (unsigned long)a->data - vm_start;
+	if (payload < buffer_end) {
+		spin_lock_irq(&client->lock);
+		if (!ctx_resource->buffer) {
+			ctx_resource->buffer = buffer;
+			iso_buffer_get(buffer);
+		} else if (ctx_resource->buffer != buffer) {
+			spin_unlock_irq(&client->lock);
+			up_read(&mm->mmap_sem);
+			goto out;
+		}
+		spin_unlock_irq(&client->lock);
+	} else {
 		payload = 0;
 		buffer_end = 0;
 	}
+	up_read(&mm->mmap_sem);
 
 	p = (struct fw_cdev_iso_packet __user *)u64_to_uptr(a->packets);
 
@@ -1072,7 +1112,8 @@ static int ioctl_queue_iso(struct client
 			goto out;
 
 		if (fw_iso_context_queue(ctx, &u.packet,
-					 &client->buffer, payload))
+					 buffer ? &buffer->buffer : NULL,
+					 payload))
 			break;
 
 		p = next;
@@ -1082,7 +1123,7 @@ static int ioctl_queue_iso(struct client
 
 	a->size    -= uptr_to_u64(p) - a->packets;
 	a->packets  = uptr_to_u64(p);
-	a->data     = client->vm_start + payload;
+	a->data     = vm_start + payload;
 	ret         = count;
 
 out:
@@ -1492,27 +1533,56 @@ static long fw_device_op_compat_ioctl(st
 }
 #endif
 
+static void release_iso_buffer(struct kref *kref)
+{
+	struct iso_buffer *b = container_of(kref, struct iso_buffer, kref);
+
+	fw_iso_buffer_destroy(&b->buffer, b->client->device->card);
+	kfree(b);
+}
+
+static void iso_buffer_get(struct iso_buffer *b)
+{
+	kref_get(&b->kref);
+}
+
+static void iso_buffer_put(struct iso_buffer *b)
+{
+	kref_put(&b->kref, release_iso_buffer);
+}
+
+static void iso_buffer_vma_open(struct vm_area_struct *vma)
+{
+	iso_buffer_get(vma->vm_private_data);
+}
+
+static void iso_buffer_vma_close(struct vm_area_struct *vma)
+{
+	iso_buffer_put(vma->vm_private_data);
+}
+
+static const struct vm_operations_struct iso_buffer_vm_ops = {
+	.open = iso_buffer_vma_open,
+	.close = iso_buffer_vma_close,
+};
+
 static int fw_device_op_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct client *client = file->private_data;
 	enum dma_data_direction direction;
 	unsigned long size;
 	int page_count, ret;
+	struct iso_buffer *buffer;
 
 	if (fw_device_is_shutdown(client->device))
 		return -ENODEV;
 
-	/* FIXME: We could support multiple buffers, but we don't. */
-	if (client->buffer.pages != NULL)
-		return -EBUSY;
-
 	if (!(vma->vm_flags & VM_SHARED))
 		return -EINVAL;
 
 	if (vma->vm_start & ~PAGE_MASK)
 		return -EINVAL;
 
-	client->vm_start = vma->vm_start;
 	size = vma->vm_end - vma->vm_start;
 	page_count = size >> PAGE_SHIFT;
 	if (size & ~PAGE_MASK)
@@ -1523,14 +1593,29 @@ static int fw_device_op_mmap(struct file
 	else
 		direction = DMA_FROM_DEVICE;
 
-	ret = fw_iso_buffer_init(&client->buffer, client->device->card,
+	buffer = kmalloc(sizeof(*buffer), GFP_KERNEL);
+	if (!buffer)
+		return -ENOMEM;
+	buffer->client = client;
+	kref_init(&buffer->kref);
+
+	ret = fw_iso_buffer_init(&buffer->buffer, client->device->card,
 				 page_count, direction);
 	if (ret < 0)
-		return ret;
+		goto error_memory;
 
-	ret = fw_iso_buffer_map(&client->buffer, vma);
+	ret = fw_iso_buffer_map(&buffer->buffer, vma);
 	if (ret < 0)
-		fw_iso_buffer_destroy(&client->buffer, client->device->card);
+		goto error_buffer;
+	vma->vm_private_data = buffer;
+	vma->vm_ops = &iso_buffer_vm_ops;
+
+	return 0;
+
+error_buffer:
+	fw_iso_buffer_destroy(&buffer->buffer, client->device->card);
+error_memory:
+	kfree(buffer);
 
 	return ret;
 }
@@ -1564,9 +1649,6 @@ static int fw_device_op_release(struct i
 	idr_remove_all(&client->resource_idr);
 	idr_destroy(&client->resource_idr);
 
-	if (client->buffer.pages)
-		fw_iso_buffer_destroy(&client->buffer, client->device->card);
-
 	list_for_each_entry_safe(event, next_event, &client->event_list, link)
 		kfree(event);
 



