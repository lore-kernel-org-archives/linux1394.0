From: Maxim Levitsky <maximlevitsky@gmail.com>
Subject: [PATCH 1/3] firewire: ohci: rewrite AR
Date: Sun, 14 Nov 2010 01:55:52 +0200
Message-Id: <1289692554-16679-2-git-send-email-maximlevitsky@gmail.com>
In-Reply-To: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
References: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Signed-off-by: Maxim Levitsky <maximlevitsky@gmail.com>
---
 drivers/firewire/ohci.c |  233 +++++++++++++++++++++++++++++------------------
 1 files changed, 145 insertions(+), 88 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 84eb607..4716d45 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -83,6 +83,7 @@ struct descriptor {
 struct ar_buffer {
 	struct descriptor descriptor;
 	struct ar_buffer *next;
+	dma_addr_t bus_address;
 	__le32 data[0];
 };
 
@@ -90,7 +91,12 @@ struct ar_context {
 	struct fw_ohci *ohci;
 	struct ar_buffer *current_buffer;
 	struct ar_buffer *last_buffer;
-	void *pointer;
+	__le32 *read_pointer;
+	__le32 *write_pointer;
+
+	__le32 *buffer;
+	int buffer_len;
+
 	u32 regs;
 	struct tasklet_struct tasklet;
 };
@@ -148,6 +154,9 @@ struct context {
 	struct tasklet_struct tasklet;
 };
 
+#define AR_BUFFER_SIZE (PAGE_SIZE - offsetof(struct ar_buffer, data))
+#define AR_TOTAL_BUFFER_SIZE	(64 * 1024) /* arbitary limit */
+
 #define IT_HEADER_SY(v)          ((v) <<  0)
 #define IT_HEADER_TCODE(v)       ((v) <<  4)
 #define IT_HEADER_CHANNEL(v)     ((v) <<  8)
@@ -239,6 +248,8 @@ static inline struct fw_ohci *fw_ohci(struct fw_card *card)
 #define SELF_ID_BUF_SIZE		0x800
 #define OHCI_TCODE_PHY_PACKET		0x0e
 #define OHCI_VERSION_1_1		0x010010
+#define OHCI_MAX_ASYNC_PACKET		(4096 + 20)
+
 
 static char ohci_driver_name[] = KBUILD_MODNAME;
 
@@ -577,8 +588,7 @@ static int ohci_update_phy_reg(struct fw_card *card, int addr,
 	return ret;
 }
 
-static void ar_context_link_page(struct ar_context *ctx,
-				 struct ar_buffer *ab, dma_addr_t ab_bus)
+static void ar_context_link_page(struct ar_context *ctx, struct ar_buffer *ab)
 {
 	size_t offset;
 
@@ -589,12 +599,13 @@ static void ar_context_link_page(struct ar_context *ctx,
 						    DESCRIPTOR_BRANCH_ALWAYS);
 	offset = offsetof(struct ar_buffer, data);
 	ab->descriptor.req_count      = cpu_to_le16(PAGE_SIZE - offset);
-	ab->descriptor.data_address   = cpu_to_le32(ab_bus + offset);
+	ab->descriptor.data_address   = cpu_to_le32(ab->bus_address + offset);
 	ab->descriptor.res_count      = cpu_to_le16(PAGE_SIZE - offset);
 	ab->descriptor.branch_address = 0;
 
 	wmb(); /* finish init of new descriptors before branch_address update */
-	ctx->last_buffer->descriptor.branch_address = cpu_to_le32(ab_bus | 1);
+	ctx->last_buffer->descriptor.branch_address =
+					cpu_to_le32(ab->bus_address | 1);
 	ctx->last_buffer->next = ab;
 	ctx->last_buffer = ab;
 
@@ -606,17 +617,30 @@ static int ar_context_add_page(struct ar_context *ctx)
 {
 	struct device *dev = ctx->ohci->card.device;
 	struct ar_buffer *ab;
-	dma_addr_t uninitialized_var(ab_bus);
+	dma_addr_t bus_address;
 
-	ab = dma_alloc_coherent(dev, PAGE_SIZE, &ab_bus, GFP_ATOMIC);
+	ab = dma_alloc_coherent(dev, PAGE_SIZE, &bus_address, GFP_ATOMIC);
 	if (ab == NULL)
 		return -ENOMEM;
 
-	ar_context_link_page(ctx, ab, ab_bus);
+	ab->bus_address = bus_address;
+
+	ar_context_link_page(ctx, ab);
 
 	return 0;
 }
 
+
+static void ar_context_next_page(struct ar_context *ctx)
+{
+	struct ar_buffer *ab = ctx->current_buffer;
+
+	ctx->current_buffer = ab->next;
+	ar_context_link_page(ctx, ab);
+	ctx->read_pointer = ctx->current_buffer->data;
+}
+
+
 static void ar_context_release(struct ar_context *ctx)
 {
 	struct ar_buffer *ab, *ab_next;
@@ -630,6 +654,8 @@ static void ar_context_release(struct ar_context *ctx)
 		dma_free_coherent(ctx->ohci->card.device, PAGE_SIZE,
 				  ab, ab_bus);
 	}
+
+	kfree(ctx->buffer);
 }
 
 #if defined(CONFIG_PPC_PMAC) && defined(CONFIG_PPC32)
@@ -639,13 +665,20 @@ static void ar_context_release(struct ar_context *ctx)
 #define cond_le32_to_cpu(v) le32_to_cpu(v)
 #endif
 
-static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
+static int ar_handle_packet(struct ar_context *ctx, __le32 *buffer,
+						int buf_len, int *packet_len)
 {
 	struct fw_ohci *ohci = ctx->ohci;
 	struct fw_packet p;
 	u32 status, length, tcode;
 	int evt;
 
+	*packet_len = -1;
+
+	if (buf_len < 3)
+		return -ENOSPC;
+
+
 	p.header[0] = cond_le32_to_cpu(buffer[0]);
 	p.header[1] = cond_le32_to_cpu(buffer[1]);
 	p.header[2] = cond_le32_to_cpu(buffer[2]);
@@ -654,12 +687,20 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 	switch (tcode) {
 	case TCODE_WRITE_QUADLET_REQUEST:
 	case TCODE_READ_QUADLET_RESPONSE:
+
+		if (buf_len < 4)
+			return -ENOSPC;
+
 		p.header[3] = (__force __u32) buffer[3];
 		p.header_length = 16;
 		p.payload_length = 0;
 		break;
 
 	case TCODE_READ_BLOCK_REQUEST :
+
+		if (buf_len < 4)
+			return -ENOSPC;
+
 		p.header[3] = cond_le32_to_cpu(buffer[3]);
 		p.header_length = 16;
 		p.payload_length = 0;
@@ -669,6 +710,10 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 	case TCODE_READ_BLOCK_RESPONSE:
 	case TCODE_LOCK_REQUEST:
 	case TCODE_LOCK_RESPONSE:
+
+		if (buf_len < 4)
+			return -ENOSPC;
+
 		p.header[3] = cond_le32_to_cpu(buffer[3]);
 		p.header_length = 16;
 		p.payload_length = p.header[3] >> 16;
@@ -685,12 +730,19 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 		/* FIXME: Stop context, discard everything, and restart? */
 		p.header_length = 0;
 		p.payload_length = 0;
+		fw_notify("AR: badly corrupted packet");
+		return -EIO;
 	}
 
 	p.payload = (void *) buffer + p.header_length;
 
 	/* FIXME: What to do about evt_* errors? */
 	length = (p.header_length + p.payload_length + 3) / 4;
+	*packet_len = length + 1;
+
+	if (buf_len < *packet_len)
+		return -ENOSPC;
+
 	status = cond_le32_to_cpu(buffer[length]);
 	evt    = (status >> 16) & 0x1f;
 
@@ -731,124 +783,129 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 		fw_core_handle_response(&ohci->card, &p);
 	}
 
-	return buffer + length + 1;
+	return 0;
 }
 
+
 static void ar_context_tasklet(unsigned long data)
 {
 	struct ar_context *ctx = (struct ar_context *)data;
 	struct ar_buffer *ab;
-	struct descriptor *d;
-	void *buffer, *end;
-	__le16 res_count;
-
+	u16 res_count;
+	int packet_len, new_buffer_len, error;
+again:
 	ab = ctx->current_buffer;
-	d = &ab->descriptor;
+	res_count = ACCESS_ONCE(ab->descriptor.res_count);
+	ctx->write_pointer = (u32 *)((u8 *)ab + PAGE_SIZE - res_count);
 
-	res_count = ACCESS_ONCE(d->res_count);
-	if (res_count == 0) {
-		size_t size, size2, rest, pktsize, size3, offset;
-		dma_addr_t start_bus;
-		void *start;
+	/* handle full packets in the page */
+	while (1) {
 
-		/*
-		 * This descriptor is finished and we may have a
-		 * packet split across this and the next buffer. We
-		 * reuse the page for reassembling the split packet.
-		 */
+		if (ctx->read_pointer == ctx->write_pointer) {
 
-		offset = offsetof(struct ar_buffer, data);
-		start = ab;
-		start_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
-		buffer = ab->data;
-
-		ab = ab->next;
-		d = &ab->descriptor;
-		size = start + PAGE_SIZE - ctx->pointer;
-		/* valid buffer data in the next page */
-		rest = le16_to_cpu(d->req_count) - le16_to_cpu(d->res_count);
-		/* what actually fits in this page */
-		size2 = min(rest, (size_t)PAGE_SIZE - offset - size);
-		memmove(buffer, ctx->pointer, size);
-		memcpy(buffer + size, ab->data, size2);
-
-		while (size > 0) {
-			void *next = handle_ar_packet(ctx, buffer);
-			pktsize = next - buffer;
-			if (pktsize >= size) {
-				/*
-				 * We have handled all the data that was
-				 * originally in this page, so we can now
-				 * continue in the next page.
-				 */
-				buffer = next;
-				break;
-			}
-			/* move the next packet to the start of the buffer */
-			memmove(buffer, next, size + size2 - pktsize);
-			size -= pktsize;
-			/* fill up this page again */
-			size3 = min(rest - size2,
-				    (size_t)PAGE_SIZE - offset - size - size2);
-			memcpy(buffer + size + size2,
-			       (void *) ab->data + size2, size3);
-			size2 += size3;
+			/* If we consumed perfectly the buffer,
+			 * we might have more data in next buffer.
+			 * non zero res_count rules that out */
+			if (res_count)
+				return;
+
+			ar_context_next_page(ctx);
+			goto again;
 		}
 
-		if (rest > 0) {
-			/* handle the packets that are fully in the next page */
-			buffer = (void *) ab->data +
-					(buffer - (start + offset + size));
-			end = (void *) ab->data + rest;
+		if (ctx->write_pointer - ctx->read_pointer < 0) {
+			WARN_ON(1);
+			return;
+		}
 
-			while (buffer < end)
-				buffer = handle_ar_packet(ctx, buffer);
+		error = ar_handle_packet(ctx, ctx->read_pointer,
+			ctx->write_pointer - ctx->read_pointer, &packet_len);
 
-			ctx->current_buffer = ab;
-			ctx->pointer = end;
+		if (!error) {
+			ctx->read_pointer += packet_len;
+			continue;
+		}
 
-			ar_context_link_page(ctx, start, start_bus);
-		} else {
-			ctx->pointer = start + PAGE_SIZE;
+		if (error == -ENOSPC)
+			break;
+		return;
+	}
+
+	ctx->buffer_len = ctx->write_pointer - ctx->read_pointer;
+	memcpy(ctx->buffer, ctx->read_pointer, ctx->buffer_len * 4);
+
+	/* loop over the buffers till we have full packet */
+	while (1) {
+
+		ar_context_next_page(ctx);
+		ab = ctx->current_buffer;
+
+		/* if packet is split in such way that we don't know its
+			length, just take whole next buffer */
+		if (packet_len < 0)
+			packet_len = ctx->buffer_len + AR_BUFFER_SIZE / 4;
+
+		new_buffer_len = min(packet_len, OHCI_MAX_ASYNC_PACKET / 4);
+
+		if (new_buffer_len == ctx->buffer_len) {
+			WARN_ON(1);
+			return;
 		}
-	} else {
-		buffer = ctx->pointer;
-		ctx->pointer = end =
-			(void *) ab + PAGE_SIZE - le16_to_cpu(res_count);
 
-		while (buffer < end)
-			buffer = handle_ar_packet(ctx, buffer);
+		/* Concat all next page to the
+				assembly buffer and try to send it */
+		memcpy(ctx->buffer + ctx->buffer_len, ab->data,
+					(new_buffer_len - ctx->buffer_len) * 4);
+
+		error = ar_handle_packet(ctx, ctx->buffer,
+						new_buffer_len, &packet_len);
+
+		/* If we got success, update the pointer to current DMA buffer
+			and continue */
+		if (!error) {
+			ctx->read_pointer = ab->data +
+						(packet_len - ctx->buffer_len);
+			goto again;
+		}
+
+		if (error != -ENOSPC)
+			return;
+
+		ctx->buffer_len = new_buffer_len;
 	}
 }
 
+
 static int ar_context_init(struct ar_context *ctx,
 			   struct fw_ohci *ohci, u32 regs)
 {
 	struct ar_buffer ab;
+	int i;
 
 	ctx->regs        = regs;
 	ctx->ohci        = ohci;
 	ctx->last_buffer = &ab;
 	tasklet_init(&ctx->tasklet, ar_context_tasklet, (unsigned long)ctx);
 
-	ar_context_add_page(ctx);
-	ar_context_add_page(ctx);
-	ctx->current_buffer = ab.next;
-	ctx->pointer = ctx->current_buffer->data;
+	ctx->buffer = kzalloc(OHCI_MAX_ASYNC_PACKET, GFP_KERNEL);
+
+	if (!ctx->buffer)
+		return -ENOMEM;
+
+	for (i = 0 ; i < AR_TOTAL_BUFFER_SIZE / PAGE_SIZE ; i++)
+		ar_context_add_page(ctx);
 
+	ctx->current_buffer = ab.next;
 	return 0;
 }
 
 static void ar_context_run(struct ar_context *ctx)
 {
 	struct ar_buffer *ab = ctx->current_buffer;
-	dma_addr_t ab_bus;
-	size_t offset;
 
-	offset = offsetof(struct ar_buffer, data);
-	ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
+	ctx->read_pointer = ab->data;
 
-	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ab_bus | 1);
+	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ab->bus_address | 1);
 	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN);
 	flush_writes(ctx->ohci);
 }
-- 
1.7.1




