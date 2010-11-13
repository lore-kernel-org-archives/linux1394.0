From: Maxim Levitsky <maximlevitsky@gmail.com>
Subject: [PATCH 3/3] firewire: ohci: use 8K buffers
Date: Sun, 14 Nov 2010 01:55:54 +0200
Message-Id: <1289692554-16679-4-git-send-email-maximlevitsky@gmail.com>
In-Reply-To: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
References: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

This allows to assume that packet will only be split in two
halves maximum.
Should improve performance, although no significant improvements
were seen here.

Signed-off-by: Maxim Levitsky <maximlevitsky@gmail.com>
---
 drivers/firewire/ohci.c |   86 +++++++++++++++++++++--------------------------
 1 files changed, 38 insertions(+), 48 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index ebf3fda..a26a492 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -154,8 +154,10 @@ struct context {
 	struct tasklet_struct tasklet;
 };
 
-#define AR_BUFFER_SIZE (PAGE_SIZE - offsetof(struct ar_buffer, data))
-#define AR_TOTAL_BUFFER_SIZE	(64 * 1024) /* arbitary limit */
+#define AR_DMA_SEGMENT_SIZE      8096
+#define AR_DMA_SEGMENTS          8
+
+#define AR_BUFFER_SIZE (AR_DMA_SEGMENT_SIZE - offsetof(struct ar_buffer, data))
 
 #define IT_HEADER_SY(v)          ((v) <<  0)
 #define IT_HEADER_TCODE(v)       ((v) <<  4)
@@ -590,17 +592,17 @@ static int ohci_update_phy_reg(struct fw_card *card, int addr,
 
 static void ar_context_link_page(struct ar_context *ctx, struct ar_buffer *ab)
 {
-	size_t offset;
-
 	ab->next = NULL;
 	memset(&ab->descriptor, 0, sizeof(ab->descriptor));
+
 	ab->descriptor.control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
 						    DESCRIPTOR_STATUS |
 						    DESCRIPTOR_BRANCH_ALWAYS);
-	offset = offsetof(struct ar_buffer, data);
-	ab->descriptor.req_count      = cpu_to_le16(PAGE_SIZE - offset);
-	ab->descriptor.data_address   = cpu_to_le32(ab->bus_address + offset);
-	ab->descriptor.res_count      = cpu_to_le16(PAGE_SIZE - offset);
+	ab->descriptor.data_address   = cpu_to_le32(ab->bus_address +
+					offsetof(struct ar_buffer, data));
+
+	ab->descriptor.req_count      = cpu_to_le16(AR_BUFFER_SIZE);
+	ab->descriptor.res_count      = cpu_to_le16(AR_BUFFER_SIZE);
 	ab->descriptor.branch_address = 0;
 
 	wmb(); /* finish init of new descriptors before branch_address update */
@@ -613,13 +615,14 @@ static void ar_context_link_page(struct ar_context *ctx, struct ar_buffer *ab)
 	flush_writes(ctx->ohci);
 }
 
-static int ar_context_add_page(struct ar_context *ctx)
+static int ar_context_add_buffer(struct ar_context *ctx)
 {
 	struct device *dev = ctx->ohci->card.device;
 	struct ar_buffer *ab;
 	dma_addr_t bus_address;
 
-	ab = dma_alloc_coherent(dev, PAGE_SIZE, &bus_address, GFP_ATOMIC);
+	ab = dma_alloc_coherent(dev, AR_DMA_SEGMENT_SIZE,
+					&bus_address, GFP_ATOMIC);
 	if (ab == NULL)
 		return -ENOMEM;
 
@@ -651,7 +654,7 @@ static void ar_context_release(struct ar_context *ctx)
 		ab_next = ab->next;
 		offset = offsetof(struct ar_buffer, data);
 		ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
-		dma_free_coherent(ctx->ohci->card.device, PAGE_SIZE,
+		dma_free_coherent(ctx->ohci->card.device, AR_DMA_SEGMENT_SIZE,
 				  ab, ab_bus);
 	}
 
@@ -796,7 +799,8 @@ static void ar_context_tasklet(unsigned long data)
 again:
 	ab = ctx->current_buffer;
 	res_count = ACCESS_ONCE(ab->descriptor.res_count);
-	ctx->write_pointer = (u32 *)((u8 *)ab + PAGE_SIZE - res_count);
+	ctx->write_pointer =
+		(u32 *)((u8 *)ab + AR_DMA_SEGMENT_SIZE - res_count);
 
 	/* handle full packets in the page */
 	while (1) {
@@ -831,48 +835,35 @@ again:
 		return;
 	}
 
+	/* Handle split packet */
 	ctx->buffer_len = ctx->write_pointer - ctx->read_pointer;
 	memcpy(ctx->buffer, ctx->read_pointer, ctx->buffer_len * 4);
 
-	/* loop over the buffers till we have full packet */
-	while (1) {
-
-		ar_context_next_page(ctx);
-		ab = ctx->current_buffer;
+	ar_context_next_page(ctx);
+	ab = ctx->current_buffer;
 
-		/* if packet is split in such way that we don't know its
-			length, just take whole next buffer */
-		if (packet_len < 0)
-			packet_len = ctx->buffer_len + AR_BUFFER_SIZE / 4;
+	/* if packet is split in such way that we don't know its
+		length, just take whole next buffer */
+	if (packet_len < 0)
+		packet_len = ctx->buffer_len + AR_BUFFER_SIZE / 4;
 
-		new_buffer_len = min(packet_len, OHCI_MAX_ASYNC_PACKET / 4);
+	new_buffer_len = min(packet_len, OHCI_MAX_ASYNC_PACKET / 4);
 
-		if (new_buffer_len == ctx->buffer_len) {
-			WARN_ON(1);
-			return;
-		}
-
-		/* Concat all next page to the
-				assembly buffer and try to send it */
-		memcpy(ctx->buffer + ctx->buffer_len, ab->data,
-					(new_buffer_len - ctx->buffer_len) * 4);
+	if (new_buffer_len == ctx->buffer_len) {
+		WARN_ON(1);
+		return;
+	}
 
-		error = ar_handle_packet(ctx, ctx->buffer,
-						new_buffer_len, &packet_len);
+	memcpy(ctx->buffer + ctx->buffer_len,
+			ab->data, (new_buffer_len - ctx->buffer_len) * 4);
 
-		/* If we got success, update the pointer to current DMA buffer
-			and continue */
-		if (!error) {
-			ctx->read_pointer = ab->data +
-						(packet_len - ctx->buffer_len);
-			goto again;
-		}
+	error = ar_handle_packet(ctx, ctx->buffer, new_buffer_len, &packet_len);
 
-		if (error != -ENOSPC)
-			return;
+	if (error) /* Shouldn't happen */
+		return;
 
-		ctx->buffer_len = new_buffer_len;
-	}
+	ctx->read_pointer = ab->data + (packet_len - ctx->buffer_len);
+	goto again;
 }
 
 
@@ -892,8 +883,8 @@ static int ar_context_init(struct ar_context *ctx,
 	if (!ctx->buffer)
 		return -ENOMEM;
 
-	for (i = 0 ; i < AR_TOTAL_BUFFER_SIZE / PAGE_SIZE ; i++)
-		ar_context_add_page(ctx);
+	for (i = 0 ; i < AR_DMA_SEGMENTS ; i++)
+		ar_context_add_buffer(ctx);
 
 	ctx->current_buffer = ab.next;
 	return 0;
@@ -902,11 +893,10 @@ static int ar_context_init(struct ar_context *ctx,
 static void ar_context_run(struct ar_context *ctx)
 {
 	struct ar_buffer *ab = ctx->current_buffer;
-	size_t offset = offsetof(struct ar_buffer, data);
 
 	/* Some controllers reinitialize the res_count to req_count,
 	so to workaround, always set it here, and reset read pointer */
-	ab->descriptor.res_count  = cpu_to_le16(PAGE_SIZE - offset);
+	ab->descriptor.res_count  = cpu_to_le16(AR_BUFFER_SIZE);
 	ctx->read_pointer = ctx->current_buffer->data;
 
 	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ab->bus_address | 1);
-- 
1.7.1




