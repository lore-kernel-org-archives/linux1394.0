Subject: [PATCH RFC] firewire: ohci: rewrite AR
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CDCEA10.8000608@s5r6.in-berlin.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>
	<1289537394.15161.20.camel@maxim-laptop>
	<4CDCEA10.8000608@s5r6.in-berlin.de>
Date: Sat, 13 Nov 2010 07:34:57 +0200
Message-ID: <1289626497.30591.19.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Since I was so worried  about having yet another issue of 'device dies
under the load' (I had this with my wireless card, and only by a chance
one very smart guy discovered that it was due to PCIE ASPM...) Today, I
just bit the bullet and rewrote the AR code.

Problem disappeared!

firewire-net also doesn't show any errors.

I don't mind at all to see your version merged instead, nether do I
think that mine version is very good. But it works.
It isn't tested with packets > PAGE_SIZE too.

>>>From 50d4bdf743b5fea0711cdd3e803e1ac0b76fb7fe Mon Sep 17 00:00:00 2001
From: Maxim Levitsky <maximlevitsky@gmail.com>
Date: Sat, 13 Nov 2010 04:17:47 +0200
Subject: [PATCH] firewire: ohci: rewrite AR

Signed-off-by: Maxim Levitsky <maximlevitsky@gmail.com>
---
 drivers/firewire/ohci.c |  195 ++++++++++++++++++++++++++++-------------------
 1 files changed, 117 insertions(+), 78 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 84eb607..bb1a037 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -90,7 +90,12 @@ struct ar_context {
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
@@ -589,12 +594,13 @@ static void ar_context_link_page(struct ar_context *ctx,
 						    DESCRIPTOR_BRANCH_ALWAYS);
 	offset = offsetof(struct ar_buffer, data);
 	ab->descriptor.req_count      = cpu_to_le16(PAGE_SIZE - offset);
-	ab->descriptor.data_address   = cpu_to_le32(ab_bus + offset);
+	ab->descriptor.data_address   = cpu_to_le32(ab_bus);
 	ab->descriptor.res_count      = cpu_to_le16(PAGE_SIZE - offset);
 	ab->descriptor.branch_address = 0;
 
 	wmb(); /* finish init of new descriptors before branch_address update */
-	ctx->last_buffer->descriptor.branch_address = cpu_to_le32(ab_bus | 1);
+	ctx->last_buffer->descriptor.branch_address =
+					cpu_to_le32((ab_bus - offset) | 1);
 	ctx->last_buffer->next = ab;
 	ctx->last_buffer = ab;
 
@@ -612,11 +618,28 @@ static int ar_context_add_page(struct ar_context *ctx)
 	if (ab == NULL)
 		return -ENOMEM;
 
-	ar_context_link_page(ctx, ab, ab_bus);
+	ar_context_link_page(ctx, ab, ab_bus +
+					offsetof(struct ar_buffer, data));
 
 	return 0;
 }
 
+#define AR_BUFFER_SIZE (PAGE_SIZE - offsetof(struct ar_buffer, data))
+#define AR_MAX_BUFFERS 16
+#define AR_ASSEMBLY_BUFFER_LEN (AR_BUFFER_SIZE * (AR_MAX_BUFFERS + 2))
+
+static void ar_context_next_page(struct ar_context *ctx)
+{
+	struct ar_buffer *ab = ctx->current_buffer;
+
+	ctx->current_buffer = ab->next;
+	ar_context_link_page(ctx, ab,
+		le32_to_cpu(ab->descriptor.data_address));
+
+	ctx->read_pointer = ctx->current_buffer->data;
+}
+
+
 static void ar_context_release(struct ar_context *ctx)
 {
 	struct ar_buffer *ab, *ab_next;
@@ -630,6 +653,8 @@ static void ar_context_release(struct ar_context *ctx)
 		dma_free_coherent(ctx->ohci->card.device, PAGE_SIZE,
 				  ab, ab_bus);
 	}
+
+	kfree(ctx->buffer);
 }
 
 #if defined(CONFIG_PPC_PMAC) && defined(CONFIG_PPC32)
@@ -639,13 +664,17 @@ static void ar_context_release(struct ar_context *ctx)
 #define cond_le32_to_cpu(v) le32_to_cpu(v)
 #endif
 
-static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
+static int ar_handle_packet(struct ar_context *ctx, __le32 *buffer, int buf_len)
 {
 	struct fw_ohci *ohci = ctx->ohci;
 	struct fw_packet p;
 	u32 status, length, tcode;
 	int evt;
 
+	if (buf_len < 3)
+		return -ENOSPC;
+
+
 	p.header[0] = cond_le32_to_cpu(buffer[0]);
 	p.header[1] = cond_le32_to_cpu(buffer[1]);
 	p.header[2] = cond_le32_to_cpu(buffer[2]);
@@ -654,12 +683,20 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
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
@@ -669,6 +706,10 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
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
@@ -685,12 +726,18 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 		/* FIXME: Stop context, discard everything, and restart? */
 		p.header_length = 0;
 		p.payload_length = 0;
+		fw_notify("AR: badly corrupted packet");
+		return -EIO;
 	}
 
 	p.payload = (void *) buffer + p.header_length;
 
 	/* FIXME: What to do about evt_* errors? */
 	length = (p.header_length + p.payload_length + 3) / 4;
+
+	if (buf_len < length + 1)
+		return -ENOSPC;
+
 	status = cond_le32_to_cpu(buffer[length]);
 	evt    = (status >> 16) & 0x1f;
 
@@ -731,110 +778,102 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 		fw_core_handle_response(&ohci->card, &p);
 	}
 
-	return buffer + length + 1;
+	return length + 1;
 }
 
 static void ar_context_tasklet(unsigned long data)
 {
 	struct ar_context *ctx = (struct ar_context *)data;
 	struct ar_buffer *ab;
-	struct descriptor *d;
-	void *buffer, *end;
-	__le16 res_count;
-
+	u16 res_count;
+	int consumed, new_buffer_len;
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
+		/* If we consumed perfectly the buffer, we might have more
+			data in next buffer */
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
+		consumed = ar_handle_packet(ctx, ctx->read_pointer,
+				ctx->write_pointer - ctx->read_pointer);
 
-			while (buffer < end)
-				buffer = handle_ar_packet(ctx, buffer);
+		if (consumed == -ENOSPC)
+			break;
 
-			ctx->current_buffer = ab;
-			ctx->pointer = end;
+		if (consumed < 0)
+			return;
 
-			ar_context_link_page(ctx, start, start_bus);
-		} else {
-			ctx->pointer = start + PAGE_SIZE;
+		ctx->read_pointer += consumed;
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
+		new_buffer_len = ctx->buffer_len + AR_BUFFER_SIZE / 4;
+
+		if (new_buffer_len >= AR_ASSEMBLY_BUFFER_LEN) {
+			fw_notify("AR buffer overrun");
+			return;
+		}
+
+		/* Concat all next page to the
+				assembly buffer and try to send it */
+		memcpy(ctx->buffer + ctx->buffer_len, ab->data, AR_BUFFER_SIZE);
+
+		consumed = ar_handle_packet(ctx, ctx->buffer, new_buffer_len);
+
+		/* If we got success, update the pointer to current DMA buffer
+			and continue */
+		if (consumed > 0) {
+			ctx->read_pointer = ab->data +
+						(consumed - ctx->buffer_len);
+			goto again;
 		}
-	} else {
-		buffer = ctx->pointer;
-		ctx->pointer = end =
-			(void *) ab + PAGE_SIZE - le16_to_cpu(res_count);
 
-		while (buffer < end)
-			buffer = handle_ar_packet(ctx, buffer);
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
+	ctx->buffer = kzalloc(AR_ASSEMBLY_BUFFER_LEN, GFP_KERNEL);
+
+	if (!ctx->buffer)
+		return -ENOMEM;
+
+	for (i = 0 ; i < AR_MAX_BUFFERS ; i++)
+		ar_context_add_page(ctx);
+
 	ctx->current_buffer = ab.next;
-	ctx->pointer = ctx->current_buffer->data;
+	ctx->read_pointer = ctx->current_buffer->data;
 
 	return 0;
 }
-- 
1.7.1






