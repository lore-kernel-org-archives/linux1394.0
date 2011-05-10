Message-ID: <4DC96107.3060102@ladisch.de>
Date: Tue, 10 May 2011 18:00:07 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 1/3] firewire: synchronize iso packet payload for DMA
References: <4DC960B2.40406@ladisch.de>
In-Reply-To: <4DC960B2.40406@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The isochronous packet buffers use streaming DMA mappings, so we have to
call the dma_sync_* functions at the proper time to ensure that the
packet data does not get corrupted by stale cache entries on non-
coherent architectures.

This patch adds some helper functions and the necessary calls.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-iso.c             |   40 ++++++++++++++++++++
 drivers/firewire/net.c                  |    3 +
 drivers/media/dvb/firewire/firedtv-fw.c |   15 +++++++
 include/linux/firewire.h                |    2 +
 sound/firewire/amdtp.c                  |    4 ++
 sound/firewire/packets-buffer.c         |   46 ++++++++++++++++++++++++
 sound/firewire/packets-buffer.h         |    5 ++
 7 files changed, 115 insertions(+)

--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -118,6 +118,46 @@ void fw_iso_buffer_destroy(struct fw_iso
 }
 EXPORT_SYMBOL(fw_iso_buffer_destroy);
 
+static void dma_sync_in_page(struct fw_iso_buffer *buffer, struct fw_card *card,
+			     unsigned int page_index,
+			     unsigned int offset, unsigned int size)
+{
+	dma_addr_t address = page_private(buffer->pages[page_index]);
+
+	if (buffer->direction == DMA_FROM_DEVICE)
+		dma_sync_single_for_cpu(card->device, address + offset,
+					size, buffer->direction);
+	else
+		dma_sync_single_for_device(card->device, address + offset,
+					   size, buffer->direction);
+}
+
+void fw_iso_buffer_sync(struct fw_iso_buffer *buffer, struct fw_card *card,
+			unsigned long offset, size_t size)
+{
+	unsigned int page_index = offset / PAGE_SIZE;
+	size_t chunk_offset, chunk_size;
+
+	chunk_offset = offset % PAGE_SIZE;
+	if (chunk_offset > 0) {
+		chunk_size = min(PAGE_SIZE - chunk_offset, size);
+		dma_sync_in_page(buffer, card, page_index,
+				 chunk_offset, chunk_size);
+		size -= chunk_size;
+		page_index++;
+	}
+
+	while (size >= PAGE_SIZE) {
+		dma_sync_in_page(buffer, card, page_index, 0, PAGE_SIZE);
+		size -= PAGE_SIZE;
+		page_index++;
+	}
+
+	if (size > 0)
+		dma_sync_in_page(buffer, card, page_index, 0, size);
+}
+EXPORT_SYMBOL(fw_iso_buffer_sync);
+
 /* Convert DMA address to offset into virtually contiguous buffer. */
 size_t fw_iso_buffer_lookup(struct fw_iso_buffer *buffer, dma_addr_t completed)
 {
--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -855,6 +855,9 @@ static void fwnet_receive_broadcast(stru
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 
+	fw_iso_buffer_sync(&dev->broadcast_rcv_buffer, dev->card,
+			   offset, dev->rcv_buffer_size);
+
 	specifier_id =    (be32_to_cpu(buf_ptr[0]) & 0xffff) << 8
 			| (be32_to_cpu(buf_ptr[1]) & 0xff000000) >> 24;
 	ver = be32_to_cpu(buf_ptr[1]) & 0xffffff;
--- a/drivers/media/dvb/firewire/firedtv-fw.c
+++ b/drivers/media/dvb/firewire/firedtv-fw.c
@@ -95,6 +95,20 @@ static int queue_iso(struct fdtv_ir_cont
 				    index * MAX_PACKET_SIZE);
 }
 
+static void sync_buffer(struct firedtv *fdtv, unsigned int packets)
+{
+	struct fdtv_ir_context *ctx = fdtv->ir_context;
+	int index = ctx->current_packet;
+
+	while (packets >= IRQ_INTERVAL) {
+		fw_iso_buffer_sync(&ctx->buffer, device_of(fdtv)->card,
+				   index * MAX_PACKET_SIZE,
+				   IRQ_INTERVAL * MAX_PACKET_SIZE);
+		index = (index + IRQ_INTERVAL) & (N_PACKETS - 1);
+		packets -= IRQ_INTERVAL;
+	}
+}
+
 static void handle_iso(struct fw_iso_context *context, u32 cycle,
 		       size_t header_length, void *header, void *data)
 {
@@ -104,6 +118,7 @@ static void handle_iso(struct fw_iso_con
 	int length, err, i = ctx->current_packet;
 	char *p, *p_end;
 
+	sync_buffer(fdtv, header_length / 4);
 	for (h = header, h_end = h + header_length / 4; h < h_end; h++) {
 		length = be32_to_cpup(h) >> 16;
 		if (unlikely(length > MAX_PACKET_SIZE)) {
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -411,6 +411,8 @@ struct fw_iso_buffer {
 int fw_iso_buffer_init(struct fw_iso_buffer *buffer, struct fw_card *card,
 		       int page_count, enum dma_data_direction direction);
 void fw_iso_buffer_destroy(struct fw_iso_buffer *buffer, struct fw_card *card);
+void fw_iso_buffer_sync(struct fw_iso_buffer *buffer, struct fw_card *card,
+			unsigned long offset, size_t size);
 size_t fw_iso_buffer_lookup(struct fw_iso_buffer *buffer, dma_addr_t completed);
 
 struct fw_iso_context;
--- a/sound/firewire/amdtp.c
+++ b/sound/firewire/amdtp.c
@@ -389,6 +389,7 @@ static void out_packet_callback(struct f
 				size_t header_length, void *header, void *data)
 {
 	struct amdtp_out_stream *s = data;
+	int packet_index = s->packet_index;
 	unsigned int i, packets = header_length / 4;
 
 	/*
@@ -400,6 +401,9 @@ static void out_packet_callback(struct f
 
 	for (i = 0; i < packets; ++i)
 		queue_out_packet(s, ++cycle);
+	if (packet_index >= 0)
+		iso_packets_buffer_sync(&s->buffer, s->unit,
+					packet_index, packets);
 	fw_iso_context_queue_flush(s->context);
 }
 
--- a/sound/firewire/packets-buffer.c
+++ b/sound/firewire/packets-buffer.c
@@ -53,6 +53,10 @@ int iso_packets_buffer_init(struct iso_p
 		b->packets[i].offset = page_index * PAGE_SIZE + offset_in_page;
 	}
 
+	b->packet_size = packet_size;
+	b->packets_per_page = packets_per_page;
+	b->count = count;
+
 	return 0;
 
 err_packets:
@@ -74,3 +78,45 @@ void iso_packets_buffer_destroy(struct i
 	kfree(b->packets);
 }
 EXPORT_SYMBOL(iso_packets_buffer_destroy);
+
+static unsigned int packet_offset(struct iso_packets_buffer *b,
+				  unsigned int index)
+{
+	unsigned int page_index, offset_in_page;
+
+	page_index = index / b->packets_per_page;
+	offset_in_page = (index % b->packets_per_page) * b->packet_size;
+	return page_index * PAGE_SIZE + offset_in_page;
+}
+
+/**
+ * iso_packets_buffer_sync - synchronize caches for packet payload DMA
+ * @b: the buffer for the packet payloads
+ * @unit: the device at the other end of the stream
+ * @index: the index of the first to-be-sent/received packet
+ * @count: the number of packets; may wrap around
+ *
+ * This function must be called, for DMA_TO_DEVICE streams, after the packets'
+ * buffer has been filled by the driver, or, for DMA_FROM_DEVICE streams,
+ * before the packets' buffer is read by the driver.  This ensures that the
+ * caching of DMA data is properly handled on non-coherent architectures.
+ */
+void iso_packets_buffer_sync(struct iso_packets_buffer *b, struct fw_unit *unit,
+			     unsigned int index, unsigned int count)
+{
+	struct fw_card *card = fw_parent_device(unit)->card;
+	unsigned int end_index;
+	size_t offset, size;
+
+	offset = packet_offset(b, index);
+	end_index = min(index + count, b->count);
+	size = packet_offset(b, end_index) - offset;
+	fw_iso_buffer_sync(&b->iso_buffer, card, offset, size);
+
+	if (index + count > b->count) {
+		end_index = index + count - b->count;
+		size = packet_offset(b, end_index);
+		fw_iso_buffer_sync(&b->iso_buffer, card, 0, size);
+	}
+}
+EXPORT_SYMBOL(iso_packets_buffer_sync);
--- a/sound/firewire/packets-buffer.h
+++ b/sound/firewire/packets-buffer.h
@@ -15,6 +15,9 @@ struct iso_packets_buffer {
 		void *buffer;
 		unsigned int offset;
 	} *packets;
+	unsigned int packet_size;
+	unsigned int packets_per_page;
+	unsigned int count;
 };
 
 int iso_packets_buffer_init(struct iso_packets_buffer *b, struct fw_unit *unit,
@@ -22,5 +25,7 @@ int iso_packets_buffer_init(struct iso_p
 			    enum dma_data_direction direction);
 void iso_packets_buffer_destroy(struct iso_packets_buffer *b,
 				struct fw_unit *unit);
+void iso_packets_buffer_sync(struct iso_packets_buffer *b, struct fw_unit *unit,
+			     unsigned int index, unsigned int count);
 
 #endif



