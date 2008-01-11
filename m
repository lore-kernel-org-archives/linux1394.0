Date: Fri, 11 Jan 2008 20:40:56 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
In-Reply-To: <4787C0E8.1030602@s5r6.in-berlin.de>
Message-ID: <tkrat.2c1f5fcc29d4eb59@s5r6.in-berlin.de>
References: <1199658102.30959.10.camel@pisces.mit.edu>
	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
	<4787C0E8.1030602@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

> David, are you OK with me committing this with the following changes:

Date: Sun, 06 Jan 2008 17:21:41 -0500
From: David Moore <dcm@MIT.EDU>
Subject: firewire: fw-ohci: Dynamically allocate buffers for DMA descriptors

Previously, the fw-ohci driver used fixed-length buffers for storing
descriptors for isochronous receive DMA programs.  If an application
(such as libdc1394) generated a DMA program that was too large, fw-ohci
would reach the limit of its fixed-sized buffer and return an error to
userspace.

This patch replaces the fixed-length ring-buffer with a linked-list of
page-sized buffers.  Additional buffers can be dynamically allocated and
appended to the list when necessary.  For a particular context, buffers
are kept around after use and reused as necessary, so there is no
allocation taking place after the DMA program is generated for the first
time.

In addition, the buffers it uses are coherent for DMA so there is no
syncing required before and after writes.  This syncing wasn't properly
done in the previous version of the code.

-

This is the fourth version of my patch that replaces a fixed-length
buffer for DMA descriptors with a dynamically allocated linked-list of
buffers.

As we discovered with the last attempt, new context programs are
sometimes queued from interrupt context, making it unacceptable to call
tasklet_disable() from context_get_descriptors().

This version of the patch uses ohci->lock for all locking needs instead
of tasklet_disable/enable.  There is a new requirement that
context_get_descriptors() be called while holding ohci->lock.  It was
already held for the AT context, so adding the requirement for the iso
context did not seem particularly onerous.  In addition, this has the
side benefit of allowing iso queue to be safely called from concurrent
user-space threads, which previously was not safe.

Signed-off-by: David Moore <dcm@acm.org>
Signed-off-by: Kristian H=F8gsberg <krh@redhat.com>
Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-

Fixes the following issues:
  - Isochronous reception stopped prematurely if an application used a
    larger buffer.  (Reproduced with coriander.)
  - Isochronous reception stopped after one or a few frames on VT630x
    in OHCI 1.0 mode.  (Fixes reception in coriander, but dvgrab still
    doesn't work with these chips.)

Patch update: struct member alignment, whitespace nits

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-ohci.c |  218 +++++++++++++++++++++++--------------
 1 file changed, 140 insertions(+), 78 deletions(-)

Index: linux/drivers/firewire/fw-ohci.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-ohci.c
+++ linux/drivers/firewire/fw-ohci.c
@@ -98,17 +98,38 @@ struct context;
 typedef int (*descriptor_callback_t)(struct context *ctx,
 				     struct descriptor *d,
 				     struct descriptor *last);
+
+/* A buffer that contains a block of DMA-able coherent memory used for
+ * storing a portion of a DMA descriptor program. */
+struct descriptor_buffer {
+	struct list_head list;
+	dma_addr_t buffer_bus;
+	size_t buffer_size;
+	size_t used;
+	struct descriptor buffer[0];
+};
+
 struct context {
 	struct fw_ohci *ohci;
 	u32 regs;
+	int total_allocation;
=20
-	struct descriptor *buffer;
-	dma_addr_t buffer_bus;
-	size_t buffer_size;
-	struct descriptor *head_descriptor;
-	struct descriptor *tail_descriptor;
-	struct descriptor *tail_descriptor_last;
-	struct descriptor *prev_descriptor;
+	/* List of page-sized buffers for storing DMA descriptors.  Head of
+	 * list contains buffers in use and tail of list contains free
+	 * buffers. */
+	struct list_head buffer_list;
+
+	/* Pointer to a buffer inside buffer_list that contains the tail
+	 * end of the current DMA program. */
+	struct descriptor_buffer *buffer_tail;
+
+	/* The descriptor containing the branch address of the first
+	 * descriptor that has not yet been filled by the device. */
+	struct descriptor *last;
+
+	/* The last descriptor in the DMA program.  It contains the branch
+	 * address that must be updated upon appending a new descriptor. */
+	struct descriptor *prev;
=20
 	descriptor_callback_t callback;
=20
@@ -198,8 +219,6 @@ static inline struct fw_ohci *fw_ohci(st
 #define SELF_ID_BUF_SIZE		0x800
 #define OHCI_TCODE_PHY_PACKET		0x0e
 #define OHCI_VERSION_1_1		0x010010
-#define ISO_BUFFER_SIZE			(64 * 1024)
-#define AT_BUFFER_SIZE			4096
=20
 static char ohci_driver_name[] =3D KBUILD_MODNAME;
=20
@@ -456,71 +475,104 @@ find_branch_descriptor(struct descriptor
 static void context_tasklet(unsigned long data)
 {
 	struct context *ctx =3D (struct context *) data;
-	struct fw_ohci *ohci =3D ctx->ohci;
 	struct descriptor *d, *last;
 	u32 address;
 	int z;
+	struct descriptor_buffer *desc;
=20
-	dma_sync_single_for_cpu(ohci->card.device, ctx->buffer_bus,
-				ctx->buffer_size, DMA_TO_DEVICE);
-
-	d    =3D ctx->tail_descriptor;
-	last =3D ctx->tail_descriptor_last;
-
+	desc =3D list_entry(ctx->buffer_list.next,
+			struct descriptor_buffer, list);
+	last =3D ctx->last;
 	while (last->branch_address !=3D 0) {
+		struct descriptor_buffer *old_desc =3D desc;
 		address =3D le32_to_cpu(last->branch_address);
 		z =3D address & 0xf;
-		d =3D ctx->buffer + (address - ctx->buffer_bus) / sizeof(*d);
+		address &=3D ~0xf;
+
+		/* If the branch address points to a buffer outside of the
+		 * current buffer, advance to the next buffer. */
+		if (address < desc->buffer_bus ||
+				address >=3D desc->buffer_bus + desc->used)
+			desc =3D list_entry(desc->list.next,
+					struct descriptor_buffer, list);
+		d =3D desc->buffer + (address - desc->buffer_bus) / sizeof(*d);
 		last =3D find_branch_descriptor(d, z);
=20
 		if (!ctx->callback(ctx, d, last))
 			break;
=20
-		ctx->tail_descriptor      =3D d;
-		ctx->tail_descriptor_last =3D last;
+		if (old_desc !=3D desc) {
+			/* If we've advanced to the next buffer, move the
+			 * previous buffer to the free list. */
+			unsigned long flags;
+			old_desc->used =3D 0;
+			spin_lock_irqsave(&ctx->ohci->lock, flags);
+			list_move_tail(&old_desc->list, &ctx->buffer_list);
+			spin_unlock_irqrestore(&ctx->ohci->lock, flags);
+		}
+		ctx->last =3D last;
 	}
 }
=20
+/* Allocate a new buffer and add it to the list of free buffers for this
+ * context.  Must be called with ohci->lock held. */
+static int
+context_add_buffer(struct context *ctx)
+{
+	struct descriptor_buffer *desc;
+	dma_addr_t bus_addr;
+	int offset;
+
+	/* 16MB of descriptors should be far more than enough for any DMA
+	 * program.  This will catch run-away userspace or DoS attacks. */
+	if (ctx->total_allocation >=3D 16*1024*1024)
+		return -ENOMEM;
+
+	desc =3D dma_alloc_coherent(ctx->ohci->card.device, PAGE_SIZE,
+			&bus_addr, GFP_ATOMIC);
+	if (!desc)
+		return -ENOMEM;
+
+	offset =3D (void *)&desc->buffer - (void *)desc;
+	desc->buffer_size =3D PAGE_SIZE - offset;
+	desc->buffer_bus =3D bus_addr + offset;
+	desc->used =3D 0;
+
+	list_add_tail(&desc->list, &ctx->buffer_list);
+	ctx->total_allocation +=3D PAGE_SIZE;
+
+	return 0;
+}
+
 static int
 context_init(struct context *ctx, struct fw_ohci *ohci,
-	     size_t buffer_size, u32 regs,
-	     descriptor_callback_t callback)
+	     u32 regs, descriptor_callback_t callback)
 {
 	ctx->ohci =3D ohci;
 	ctx->regs =3D regs;
-	ctx->buffer_size =3D buffer_size;
-	ctx->buffer =3D kmalloc(buffer_size, GFP_KERNEL);
-	if (ctx->buffer =3D=3D NULL)
+	ctx->total_allocation =3D 0;
+
+	INIT_LIST_HEAD(&ctx->buffer_list);
+	if (context_add_buffer(ctx) < 0)
 		return -ENOMEM;
=20
+	ctx->buffer_tail =3D list_entry(ctx->buffer_list.next,
+			struct descriptor_buffer, list);
+
 	tasklet_init(&ctx->tasklet, context_tasklet, (unsigned long)ctx);
 	ctx->callback =3D callback;
=20
-	ctx->buffer_bus =3D
-		dma_map_single(ohci->card.device, ctx->buffer,
-			       buffer_size, DMA_TO_DEVICE);
-	if (dma_mapping_error(ctx->buffer_bus)) {
-		kfree(ctx->buffer);
-		return -ENOMEM;
-	}
-
-	ctx->head_descriptor      =3D ctx->buffer;
-	ctx->prev_descriptor      =3D ctx->buffer;
-	ctx->tail_descriptor      =3D ctx->buffer;
-	ctx->tail_descriptor_last =3D ctx->buffer;
-
 	/*
 	 * We put a dummy descriptor in the buffer that has a NULL
 	 * branch address and looks like it's been sent.  That way we
-	 * have a descriptor to append DMA programs to.  Also, the
-	 * ring buffer invariant is that it always has at least one
-	 * element so that head =3D=3D tail means buffer full.
+	 * have a descriptor to append DMA programs to.
 	 */
-
-	memset(ctx->head_descriptor, 0, sizeof(*ctx->head_descriptor));
-	ctx->head_descriptor->control =3D cpu_to_le16(DESCRIPTOR_OUTPUT_LAST);
-	ctx->head_descriptor->transfer_status =3D cpu_to_le16(0x8011);
-	ctx->head_descriptor++;
+	memset(ctx->buffer_tail->buffer, 0, sizeof(*ctx->buffer_tail->buffer));
+	ctx->buffer_tail->buffer->control =3D cpu_to_le16(DESCRIPTOR_OUTPUT_LAST);
+	ctx->buffer_tail->buffer->transfer_status =3D cpu_to_le16(0x8011);
+	ctx->buffer_tail->used +=3D sizeof(*ctx->buffer_tail->buffer);
+	ctx->last =3D ctx->buffer_tail->buffer;
+	ctx->prev =3D ctx->buffer_tail->buffer;
=20
 	return 0;
 }
@@ -529,35 +581,42 @@ static void
 context_release(struct context *ctx)
 {
 	struct fw_card *card =3D &ctx->ohci->card;
+	struct descriptor_buffer *desc, *tmp;
=20
-	dma_unmap_single(card->device, ctx->buffer_bus,
-			 ctx->buffer_size, DMA_TO_DEVICE);
-	kfree(ctx->buffer);
+	list_for_each_entry_safe(desc, tmp, &ctx->buffer_list, list)
+		dma_free_coherent(card->device, PAGE_SIZE, desc,
+			desc->buffer_bus -
+			((void *)&desc->buffer - (void *)desc));
 }
=20
+/* Must be called with ohci->lock held */
 static struct descriptor *
 context_get_descriptors(struct context *ctx, int z, dma_addr_t *d_bus)
 {
-	struct descriptor *d, *tail, *end;
+	struct descriptor *d =3D NULL;
+	struct descriptor_buffer *desc =3D ctx->buffer_tail;
=20
-	d =3D ctx->head_descriptor;
-	tail =3D ctx->tail_descriptor;
-	end =3D ctx->buffer + ctx->buffer_size / sizeof(*d);
+	if (z * sizeof(*d) > desc->buffer_size)
+		return NULL;
=20
-	if (d + z <=3D tail) {
-		goto has_space;
-	} else if (d > tail && d + z <=3D end) {
-		goto has_space;
-	} else if (d > tail && ctx->buffer + z <=3D tail) {
-		d =3D ctx->buffer;
-		goto has_space;
+	if (z * sizeof(*d) > desc->buffer_size - desc->used) {
+		/* No room for the descriptor in this buffer, so advance to the
+		 * next one. */
+
+		if (desc->list.next =3D=3D &ctx->buffer_list) {
+			/* If there is no free buffer next in the list,
+			 * allocate one. */
+			if (context_add_buffer(ctx) < 0)
+				return NULL;
+		}
+		desc =3D list_entry(desc->list.next,
+				struct descriptor_buffer, list);
+		ctx->buffer_tail =3D desc;
 	}
=20
-	return NULL;
-
- has_space:
+	d =3D desc->buffer + desc->used / sizeof(*d);
 	memset(d, 0, z * sizeof(*d));
-	*d_bus =3D ctx->buffer_bus + (d - ctx->buffer) * sizeof(*d);
+	*d_bus =3D desc->buffer_bus + desc->used;
=20
 	return d;
 }
@@ -567,7 +626,7 @@ static void context_run(struct context *
 	struct fw_ohci *ohci =3D ctx->ohci;
=20
 	reg_write(ohci, COMMAND_PTR(ctx->regs),
-		  le32_to_cpu(ctx->tail_descriptor_last->branch_address));
+		  le32_to_cpu(ctx->last->branch_address));
 	reg_write(ohci, CONTROL_CLEAR(ctx->regs), ~0);
 	reg_write(ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN | extra);
 	flush_writes(ohci);
@@ -577,15 +636,13 @@ static void context_append(struct contex
 			   struct descriptor *d, int z, int extra)
 {
 	dma_addr_t d_bus;
+	struct descriptor_buffer *desc =3D ctx->buffer_tail;
=20
-	d_bus =3D ctx->buffer_bus + (d - ctx->buffer) * sizeof(*d);
-
-	ctx->head_descriptor =3D d + z + extra;
-	ctx->prev_descriptor->branch_address =3D cpu_to_le32(d_bus | z);
-	ctx->prev_descriptor =3D find_branch_descriptor(d, z);
+	d_bus =3D desc->buffer_bus + (d - desc->buffer) * sizeof(*d);
=20
-	dma_sync_single_for_device(ctx->ohci->card.device, ctx->buffer_bus,
-				   ctx->buffer_size, DMA_TO_DEVICE);
+	desc->used +=3D (z + extra) * sizeof(*d);
+	ctx->prev->branch_address =3D cpu_to_le32(d_bus | z);
+	ctx->prev =3D find_branch_descriptor(d, z);
=20
 	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
 	flush_writes(ctx->ohci);
@@ -1571,8 +1628,7 @@ ohci_allocate_iso_context(struct fw_card
 	if (ctx->header =3D=3D NULL)
 		goto out;
=20
-	retval =3D context_init(&ctx->context, ohci, ISO_BUFFER_SIZE,
-			      regs, callback);
+	retval =3D context_init(&ctx->context, ohci, regs, callback);
 	if (retval < 0)
 		goto out_with_header;
=20
@@ -1933,16 +1989,22 @@ ohci_queue_iso(struct fw_iso_context *ba
 	       unsigned long payload)
 {
 	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
+	unsigned long flags;
+	int retval;
=20
+	spin_lock_irqsave(&ctx->context.ohci->lock, flags);
 	if (base->type =3D=3D FW_ISO_CONTEXT_TRANSMIT)
-		return ohci_queue_iso_transmit(base, packet, buffer, payload);
+		retval =3D ohci_queue_iso_transmit(base, packet, buffer, payload);
 	else if (ctx->context.ohci->version >=3D OHCI_VERSION_1_1)
-		return ohci_queue_iso_receive_dualbuffer(base, packet,
+		retval =3D ohci_queue_iso_receive_dualbuffer(base, packet,
 							 buffer, payload);
 	else
-		return ohci_queue_iso_receive_packet_per_buffer(base, packet,
+		retval =3D ohci_queue_iso_receive_packet_per_buffer(base, packet,
 								buffer,
 								payload);
+	spin_unlock_irqrestore(&ctx->context.ohci->lock, flags);
+
+	return retval;
 }
=20
 static const struct fw_card_driver ohci_driver =3D {
@@ -2014,10 +2076,10 @@ pci_probe(struct pci_dev *dev, const str
 	ar_context_init(&ohci->ar_response_ctx, ohci,
 			OHCI1394_AsRspRcvContextControlSet);
=20
-	context_init(&ohci->at_request_ctx, ohci, AT_BUFFER_SIZE,
+	context_init(&ohci->at_request_ctx, ohci,
 		     OHCI1394_AsReqTrContextControlSet, handle_at_packet);
=20
-	context_init(&ohci->at_response_ctx, ohci, AT_BUFFER_SIZE,
+	context_init(&ohci->at_response_ctx, ohci,
 		     OHCI1394_AsRspTrContextControlSet, handle_at_packet);
=20
 	reg_write(ohci, OHCI1394_IsoRecvIntMaskSet, ~0);

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--- ---=3D -=3D-=3D=3D
http://arcgraph.de/sr/





