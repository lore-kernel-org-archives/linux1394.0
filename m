Message-ID: <4BF10F69.10306@ladisch.de>
Date: Mon, 17 May 2010 11:42:01 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 2/3] firewire: cdev: allow multiple iso contexts
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
In-Reply-To: <4BF10F08.20204@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Move the iso context handling from the client structure into a separate
client_resource-handled structure to allow multiple iso contexts per
file handle.

Loosely based on firewire-multiple-iso-dma-contexts.patch by
Jay Fenlason <fenlason@redhat.com>.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 include/linux/firewire-cdev.h |    1
 drivers/firewire/core-cdev.c  |  189 ++++++++++++++++++++++++----------
 2 files changed, 136 insertions(+), 54 deletions(-)

--- a/include/linux/firewire-cdev.h
+++ b/include/linux/firewire-cdev.h
@@ -268,6 +268,7 @@ union fw_cdev_event {
  *     (2.6.33)  - IR has always packet-per-buffer semantics now, not one of
  *                 dual-buffer or packet-per-buffer depending on hardware
  *  3  (2.6.34)  - made &fw_cdev_get_cycle_timer reliable
+ *     (TBD)     - allow multiple iso contexts
  */
 #define FW_CDEV_VERSION 3
 
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -58,8 +58,6 @@ struct client {
 	wait_queue_head_t wait;
 	u64 bus_reset_closure;
 
-	struct fw_iso_context *iso_context;
-	u64 iso_closure;
 	struct fw_iso_buffer buffer;
 	unsigned long vm_start;
 
@@ -118,6 +116,14 @@ struct descriptor_resource {
 	u32 data[0];
 };
 
+struct iso_context_resource {
+	struct client_resource resource;
+	struct kref kref;
+	struct client *client;
+	struct fw_iso_context *context;
+	u64 closure;
+};
+
 struct iso_resource {
 	struct client_resource resource;
 	struct client *client;
@@ -842,7 +848,8 @@ static int ioctl_remove_descriptor(struc
 static void iso_callback(struct fw_iso_context *context, u32 cycle,
 			 size_t header_length, void *header, void *data)
 {
-	struct client *client = data;
+	struct iso_context_resource *r = data;
+	struct client *client = r->client;
 	struct iso_interrupt_event *e;
 
 	e = kzalloc(sizeof(*e) + header_length, GFP_ATOMIC);
@@ -850,7 +857,7 @@ static void iso_callback(struct fw_iso_c
 		return;
 
 	e->interrupt.type      = FW_CDEV_EVENT_ISO_INTERRUPT;
-	e->interrupt.closure   = client->iso_closure;
+	e->interrupt.closure   = r->closure;
 	e->interrupt.cycle     = cycle;
 	e->interrupt.header_length = header_length;
 	memcpy(e->interrupt.header, header, header_length);
@@ -858,14 +865,34 @@ static void iso_callback(struct fw_iso_c
 		    sizeof(e->interrupt) + header_length, NULL, 0);
 }
 
+static void release_iso_context_kref(struct kref *kref)
+{
+	struct iso_context_resource *r =
+			container_of(kref, struct iso_context_resource, kref);
+
+	fw_iso_context_destroy(r->context);
+	kfree(r);
+}
+
+static void iso_context_put(struct iso_context_resource *context)
+{
+	kref_put(&context->kref, release_iso_context_kref);
+}
+
+static void release_iso_context(struct client *client,
+				struct client_resource *resource)
+{
+	struct iso_context_resource *r =
+		container_of(resource, struct iso_context_resource, resource);
+
+	iso_context_put(r);
+}
+
 static int ioctl_create_iso_context(struct client *client, union ioctl_arg *arg)
 {
 	struct fw_cdev_create_iso_context *a = &arg->create_iso_context;
-	struct fw_iso_context *context;
-
-	/* We only support one context at this time. */
-	if (client->iso_context != NULL)
-		return -EBUSY;
+	struct iso_context_resource *r;
+	int err;
 
 	if (a->channel > 63)
 		return -EINVAL;
@@ -885,33 +912,63 @@ static int ioctl_create_iso_context(stru
 		return -EINVAL;
 	}
 
-	context = fw_iso_context_create(client->device->card, a->type,
-					a->channel, a->speed, a->header_size,
-					iso_callback, client);
-	if (IS_ERR(context))
-		return PTR_ERR(context);
+	r = kmalloc(sizeof(*r), GFP_KERNEL);
+	if (!r)
+		return -ENOMEM;
+	kref_init(&r->kref);
+	r->client = client;
+	r->closure = a->closure;
+
+	r->context = fw_iso_context_create(client->device->card, a->type,
+					   a->channel, a->speed, a->header_size,
+					   iso_callback, r);
+	if (IS_ERR(r->context)) {
+		err = PTR_ERR(r->context);
+		goto error_memory;
+	}
+
+	r->resource.release = release_iso_context;
+	err = add_client_resource(client, &r->resource, GFP_KERNEL);
+	if (err < 0)
+		goto error_context;
+	a->handle = r->resource.handle;
 
-	client->iso_closure = a->closure;
-	client->iso_context = context;
+	return 0;
 
-	/* We only support one context at this time. */
-	a->handle = 0;
+error_context:
+	fw_iso_context_destroy(r->context);
+error_memory:
+	kfree(r);
 
-	return 0;
+	return err;
 }
 
 static int ioctl_destroy_iso_context(struct client *client,
 				     union ioctl_arg *arg)
 {
-	struct fw_cdev_deallocate *a = &arg->deallocate;
+	return release_client_resource(client, arg->deallocate.handle,
+				       release_iso_context, NULL);
+}
 
-	if (a->handle != 0 || !client->iso_context)
-		return -EINVAL;
+static struct iso_context_resource *get_iso_context(struct client *client,
+						    u32 handle)
+{
+	struct client_resource *resource;
+	struct iso_context_resource *context;
+	unsigned long flags;
 
-	fw_iso_context_destroy(client->iso_context);
-	client->iso_context = NULL;
+	spin_lock_irqsave(&client->lock, flags);
+	resource = idr_find(&client->resource_idr, handle);
+	if (resource && resource->release == release_iso_context) {
+		context = container_of(resource,
+				       struct iso_context_resource, resource);
+		kref_get(&context->kref);
+	} else {
+		context = NULL;
+	}
+	spin_unlock_irqrestore(&client->lock, flags);
 
-	return 0;
+	return context;
 }
 
 /* Macros for decoding the iso packet control header. */
@@ -926,17 +983,20 @@ static int ioctl_queue_iso(struct client
 {
 	struct fw_cdev_queue_iso *a = &arg->queue_iso;
 	struct fw_cdev_iso_packet __user *p, *end, *next;
-	struct fw_iso_context *ctx = client->iso_context;
+	struct iso_context_resource *ctx_resource;
+	struct fw_iso_context *ctx;
 	unsigned long payload, buffer_end, header_length;
 	u32 control;
-	int count;
+	int count, ret = -EINVAL;
 	struct {
 		struct fw_iso_packet packet;
 		u8 header[256];
 	} u;
 
-	if (ctx == NULL || a->handle != 0)
+	ctx_resource = get_iso_context(client, a->handle);
+	if (!ctx_resource)
 		return -EINVAL;
+	ctx = ctx_resource->context;
 
 	/*
 	 * If the user passes a non-NULL data pointer, has mmap()'ed
@@ -958,14 +1018,18 @@ static int ioctl_queue_iso(struct client
 
 	p = (struct fw_cdev_iso_packet __user *)u64_to_uptr(a->packets);
 
-	if (!access_ok(VERIFY_READ, p, a->size))
-		return -EFAULT;
+	if (!access_ok(VERIFY_READ, p, a->size)) {
+		ret = -EFAULT;
+		goto out;
+	}
 
 	end = (void __user *)p + a->size;
 	count = 0;
 	while (p < end) {
-		if (get_user(control, &p->control))
-			return -EFAULT;
+		if (get_user(control, &p->control)) {
+			ret = -EFAULT;
+			goto out;
+		}
 		u.packet.payload_length = GET_PAYLOAD_LENGTH(control);
 		u.packet.interrupt = GET_INTERRUPT(control);
 		u.packet.skip = GET_SKIP(control);
@@ -975,7 +1039,7 @@ static int ioctl_queue_iso(struct client
 
 		if (ctx->type == FW_ISO_CONTEXT_TRANSMIT) {
 			if (u.packet.header_length % 4 != 0)
-				return -EINVAL;
+				goto out;
 			header_length = u.packet.header_length;
 		} else {
 			/*
@@ -984,10 +1048,10 @@ static int ioctl_queue_iso(struct client
 			 */
 			if (ctx->header_size == 0) {
 				if (u.packet.header_length > 0)
-					return -EINVAL;
+					goto out;
 			} else if (u.packet.header_length == 0 ||
 				   u.packet.header_length % ctx->header_size != 0) {
-				return -EINVAL;
+				goto out;
 			}
 			header_length = 0;
 		}
@@ -995,15 +1059,17 @@ static int ioctl_queue_iso(struct client
 		next = (struct fw_cdev_iso_packet __user *)
 			&p->header[header_length / 4];
 		if (next > end)
-			return -EINVAL;
+			goto out;
 		if (__copy_from_user
-		    (u.packet.header, p->header, header_length))
-			return -EFAULT;
+		    (u.packet.header, p->header, header_length)) {
+			ret = -EFAULT;
+			goto out;
+		}
 		if (u.packet.skip && ctx->type == FW_ISO_CONTEXT_TRANSMIT &&
 		    u.packet.header_length + u.packet.payload_length > 0)
-			return -EINVAL;
+			goto out;
 		if (payload + u.packet.payload_length > buffer_end)
-			return -EINVAL;
+			goto out;
 
 		if (fw_iso_context_queue(ctx, &u.packet,
 					 &client->buffer, payload))
@@ -1017,33 +1083,51 @@ static int ioctl_queue_iso(struct client
 	a->size    -= uptr_to_u64(p) - a->packets;
 	a->packets  = uptr_to_u64(p);
 	a->data     = client->vm_start + payload;
+	ret         = count;
 
-	return count;
+out:
+	iso_context_put(ctx_resource);
+
+	return ret;
 }
 
 static int ioctl_start_iso(struct client *client, union ioctl_arg *arg)
 {
 	struct fw_cdev_start_iso *a = &arg->start_iso;
+	struct iso_context_resource *context;
+	int ret;
 
-	if (client->iso_context == NULL || a->handle != 0)
+	context = get_iso_context(client, a->handle);
+	if (!context)
 		return -EINVAL;
 
-	if (client->iso_context->type == FW_ISO_CONTEXT_RECEIVE &&
+	if (context->context->type == FW_ISO_CONTEXT_RECEIVE &&
 	    (a->tags == 0 || a->tags > 15 || a->sync > 15))
-		return -EINVAL;
+		ret = -EINVAL;
+	else
+		ret = fw_iso_context_start(context->context,
+					   a->cycle, a->sync, a->tags);
+
+	iso_context_put(context);
 
-	return fw_iso_context_start(client->iso_context,
-				    a->cycle, a->sync, a->tags);
+	return ret;
 }
 
 static int ioctl_stop_iso(struct client *client, union ioctl_arg *arg)
 {
 	struct fw_cdev_stop_iso *a = &arg->stop_iso;
+	struct iso_context_resource *context;
+	int ret;
 
-	if (client->iso_context == NULL || a->handle != 0)
+	context = get_iso_context(client, a->handle);
+	if (!context)
 		return -EINVAL;
 
-	return fw_iso_context_stop(client->iso_context);
+	ret = fw_iso_context_stop(context->context);
+
+	iso_context_put(context);
+
+	return ret;
 }
 
 static int ioctl_get_cycle_timer2(struct client *client, union ioctl_arg *arg)
@@ -1471,12 +1555,6 @@ static int fw_device_op_release(struct i
 	list_del(&client->link);
 	mutex_unlock(&client->device->client_list_mutex);
 
-	if (client->iso_context)
-		fw_iso_context_destroy(client->iso_context);
-
-	if (client->buffer.pages)
-		fw_iso_buffer_destroy(&client->buffer, client->device->card);
-
 	/* Freeze client->resource_idr and client->event_list */
 	spin_lock_irq(&client->lock);
 	client->in_shutdown = true;
@@ -1486,6 +1564,9 @@ static int fw_device_op_release(struct i
 	idr_remove_all(&client->resource_idr);
 	idr_destroy(&client->resource_idr);
 
+	if (client->buffer.pages)
+		fw_iso_buffer_destroy(&client->buffer, client->device->card);
+
 	list_for_each_entry_safe(event, next_event, &client->event_list, link)
 		kfree(event);
 



