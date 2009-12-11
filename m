Date: Fri, 11 Dec 2009 17:18:29 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
Message-ID: <20091211221829.GE15837@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Also lots of documentation updates.

This has been lightly tested on a few machines.

Things to ponder:
Should we restrict MULTICHANNEL receive to root?  It can interfere
with other receive contexts by stealing their packets.

Is there enough documentation?

This update makes FW_CDEV_ISO_CONTEXT_RECEIVE mean the same as
FW_CDEV_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER, which is a significant
change.  Is it a good idea?

Do we need a GET_CHANNELS to go with SET_CHANNELS on multichannel?
Or return the old set of channels or something.

Also, come to think of it, we should initialize the multichannel
registers on context creation.  Next patch.

The changes to dualbuffer queueing may be excessive.  They came about
as I was trying to understand the code and deal with the
0-data-length-receive problem.

The next challenge will be to make libraw1394 or ffado or something
use the new modes.


 drivers/firewire/core-cdev.c  |   68 +++++++++--
 drivers/firewire/core.h       |    1 
 drivers/firewire/ohci.c       |  256 ++++++++++++++++++++++++++++++++++--------
 include/linux/firewire-cdev.h |  110 ++++++++++++++++--
 include/linux/firewire.h      |    8 +
 5 files changed, 374 insertions(+), 69 deletions(-)

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- linux-2.6.32/include/linux/firewire-cdev.h.orig	2009-12-11 14:49:14.000000000 -0500
+++ linux-2.6.32/include/linux/firewire-cdev.h	2009-12-11 15:32:23.000000000 -0500
@@ -247,6 +247,7 @@
 #define FW_CDEV_IOC_GET_SPEED                     _IO('#', 0x11) /* returns speed code */
 #define FW_CDEV_IOC_SEND_BROADCAST_REQUEST       _IOW('#', 0x12, struct fw_cdev_send_request)
 #define FW_CDEV_IOC_SEND_STREAM_PACKET           _IOW('#', 0x13, struct fw_cdev_send_stream_packet)
+#define FW_CDEV_IOC_SET_ISO_CHANNELS             _IOW('#', 0x14, struct fw_cdev_iso_set_channels)
 
 /*
  * FW_CDEV_VERSION History
@@ -418,22 +419,57 @@
 	__u32 handle;
 };
 
-#define FW_CDEV_ISO_CONTEXT_TRANSMIT	0
-#define FW_CDEV_ISO_CONTEXT_RECEIVE	1
+#define FW_CDEV_ISO_CONTEXT_TRANSMIT			0
+/*
+ * RECEIVE used to default to RECEIVE_DUALBUFFER, falling back
+ * to PACKET_PER_BUFFER if DUALBUFFER was not available.
+ * Now it is an alias for PACKET_PER_BUFFER, which has been
+ * much more reliable on the majority of hardware.
+ */
+#define FW_CDEV_ISO_CONTEXT_RECEIVE			1
+/*
+ * Only create the context if dual-buffer mode is available, otherwise
+ * return -EINVAL
+ *
+ * In DUALBUFFER mode, the data part of received packets may be written
+ * consecutively in memory, until the entire area allocated by a
+ * QUEUE_ISO call is filled.  This may lead to unexpected results if
+ * the packets received ar smaller than the data size you queued.
+ */
+#define FW_CDEV_ISO_CONTEXT_RECEIVE_DUALBUFFER		2
+/*
+ * In PACKET_PER_BUFFER mode, each packet is allocated a fixed amount of
+ * memory, and will always be received at the location passed to QUEUE_ISO
+ * If packets smaller than the allocated size are received, the space between
+ * packets will not be written to
+ */
+#define FW_CDEV_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER	3
+/* header_size must be zero for FILL_BUFFER or MULTICHANNEL */
+/* In FILL_BUFFER and MULTICHANNEL mode, you have no explicit control over the
+ * number of packets to receive.  You can only tell the device how large a
+ * buffer you wish to receive packets into.  Unlike the other modes, where
+ * header and timestamp information is returned in the ISO_INTERRUPT event,
+ * in these modes, the header and timestamp are stored in the buffer before
+ * and after the packet data.  Because of this, the buffer passed to QUEUE_ISO
+ * must be aligned on a quadlet (4-byte) boundry.
+ */
+#define FW_CDEV_ISO_CONTEXT_RECEIVE_FILL_BUFFER		4
+#define FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL	5
 
 /**
  * struct fw_cdev_create_iso_context - Create a context for isochronous IO
- * @type:	%FW_CDEV_ISO_CONTEXT_TRANSMIT or %FW_CDEV_ISO_CONTEXT_RECEIVE
- * @header_size: Header size to strip for receive contexts
- * @channel:	Channel to bind to
- * @speed:	Speed to transmit at
+ * @type:	One of the %FW_CDEV_ISO_CONTEXT_ macros defined above.
+ * @header_size: Header size to strip for receive contexts, ignored on transmit
+ * @channel:	Channel to bind to, ignored on multichannel receive
+ * @speed:	Speed to transmit at, ignored on receive
  * @closure:	To be returned in &fw_cdev_event_iso_interrupt
  * @handle:	Handle to context, written back by kernel
  *
  * Prior to sending or receiving isochronous I/O, a context must be created.
  * The context records information about the transmit or receive configuration
  * and typically maps to an underlying hardware resource.  A context is set up
- * for either sending or receiving.  It is bound to a specific isochronous
+ * for either sending or receiving.  Except for the multichannel receive context,
+ * of which there is one per controller, it is bound to a specific isochronous
  * channel.
  *
  * If a context was successfully created, the kernel writes back a handle to the
@@ -441,6 +477,12 @@
  *
  * Note that the effect of a @header_size > 4 depends on
  * &fw_cdev_get_info.version, as documented at &fw_cdev_event_iso_interrupt.
+ *
+ * Note that there are hardware-defined limits on the number of contexts
+ * available.  For example, most devices have only a single multichannel
+ * receiver.  Also note that using the multichannel receiver may interfere
+ * with non multichannel contexts attempting to receive packets on the same
+ * channels.
  */
 struct fw_cdev_create_iso_context {
 	__u32 type;
@@ -460,6 +502,19 @@
 #define FW_CDEV_ISO_HEADER_LENGTH(v)	((v) << 24)
 
 /**
+ * struct fw_cdev_iso_set_channels - change the channels on a multichannel
+ * receive context
+ * @channels:	Bitmask of channels to receive on, bitwise | of 1<<N where N is
+ *		each channel to receive on
+ * @handle:	Handle of the multichannel receive context
+ */
+struct fw_cdev_iso_set_channels {
+	__u64 channels;
+	__u32 handle;
+};
+
+
+/**
  * struct fw_cdev_iso_packet - Isochronous packet
  * @control:	Contains the header length (8 uppermost bits), the sy field
  *		(4 bits), the tag field (2 bits), a sync flag (1 bit),
@@ -472,8 +527,39 @@
  * Use the FW_CDEV_ISO_ macros to fill in @control.  The sy and tag fields are
  * specified by IEEE 1394a and IEC 61883.
  *
+ * For transmit packets:
+ * ISO_HEADER_LENGTH() is the number of {header[]} bytes
+ *     to prepend to the outgoing packet (note that non-multiple-of-four values
+ *     have not been tested.)
+ * INTERRUPT is whether to send an EVENT_ISO_INTERRUPT event after the packet
+ *    is transmitted
+ * ISO_SKIP is whether to transmit the packet at all (you may queue packets
+ *    with ISO_SKIP set, to, for example, transmit packets on every other cycle)
+ * ISO_TAG() is the tag field to use for this packet
+ * ISO_SY() is the sy field to use for this packet
+ * ISO_PAYLOAD_LENGTH() is the amount of data to take from {data}.
+ * The total length of the packet will be ISO_HEADER_LENGTH+ISO_PAYLOAD_LENGTH
+ *
+ * For receive packets:
+ * ISO_HEADER_LENGTH() must be a multiple of the header size passed to
+ *    CREATE_ISO_CONTEXT and defines the number of packets to be received.
+ *    For DUALBUFFER contexts, the packets may be different sizes whose total
+ *    length adds up to ISO_PAYLOAD_LENGTH.  For PACKET_PER_BUFFER packets,
+ *    each packet is allocated ISO_PAYLOAD_LENGTH/n bytes.  If
+ *    ISO_PAYLOAD_LENGTH is not evenly divsible by n, the behavior is undefined.
+ * ISO_INTERRUPT is whether to send an EVENT_ISO_INTERRUPT event to userspace
+ *    after the last of these packets is received.
+ * ISO_SYNC, if set, causes reception of the first of these packets to be
+ *    delayed until a packet with a {sy} field matching the {sync} value passed
+ *    to START_ISO is received.
+ * ISO_TAG() is ignored
+ * ISO_SY() is ignored
+ * ISO_PAYLOAD_LENGTH is the amount of
+ *    memory to allocate in {data} for reception of these packets.
+ *
  * FIXME - finish this documentation
  */
+
 struct fw_cdev_iso_packet {
 	__u32 control;
 	__u32 header[0];
@@ -512,10 +598,14 @@
 
 /**
  * struct fw_cdev_start_iso - Start an isochronous transmission or reception
- * @cycle:	Cycle in which to start I/O.  If @cycle is greater than or
- *		equal to 0, the I/O will start on that cycle.
+ * @cycle:	If negative, I/O starts immediately.  Otherwise the low-order
+ *		13 bits define the subsecond cycle to start the I/O in, and
+ *		bits 13 and 14 define the two low order bits of the
+ *		cycleSeconds second in which to start.  If the cycle is
+ *		insufficiently far in the future, I/O start may be delayed for
+ *		up to four seconds.
  * @sync:	Determines the value to wait for for receive packets that have
- *		the %FW_CDEV_ISO_SYNC bit set
+ *		the %FW_CDEV_ISO_SYNC bit set.
  * @tags:	Tag filter bit mask.  Only valid for isochronous reception.
  *		Determines the tag values for which packets will be accepted.
  *		Use FW_CDEV_ISO_CONTEXT_MATCH_ macros to set @tags.
--- linux-2.6.32/include/linux/firewire.h.orig	2009-12-11 14:50:20.000000000 -0500
+++ linux-2.6.32/include/linux/firewire.h	2009-12-11 15:39:45.000000000 -0500
@@ -364,9 +364,16 @@
 	u32 header[0];
 };
 
+/* These must match firewire-cdev.h */
 #define FW_ISO_CONTEXT_TRANSMIT	0
 #define FW_ISO_CONTEXT_RECEIVE	1
+#define FW_ISO_CONTEXT_RECEIVE_DUALBUFFER          2
+#define FW_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER   3
+#define FW_ISO_CONTEXT_RECEIVE_FILL_BUFFER         4
+#define FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL        5
 
+
+/* These must match firewire-cdev.h */
 #define FW_ISO_CONTEXT_MATCH_TAG0	 1
 #define FW_ISO_CONTEXT_MATCH_TAG1	 2
 #define FW_ISO_CONTEXT_MATCH_TAG2	 4
@@ -414,6 +421,7 @@
 int fw_iso_context_start(struct fw_iso_context *ctx,
 			 int cycle, int sync, int tags);
 int fw_iso_context_stop(struct fw_iso_context *ctx);
+int fw_iso_set_channels(struct fw_iso_context *ctx,__u64 channels);
 void fw_iso_context_destroy(struct fw_iso_context *ctx);
 
 #endif /* _LINUX_FIREWIRE_H */
--- linux-2.6.32/drivers/firewire/core-cdev.c.orig	2009-12-11 16:05:21.000000000 -0500
+++ linux-2.6.32/drivers/firewire/core-cdev.c	2009-12-11 16:12:56.000000000 -0500
@@ -837,7 +837,22 @@ static int ioctl_create_iso_context(stru
 		return -EINVAL;
 
 	switch (request->type) {
-	case FW_ISO_CONTEXT_RECEIVE:
+	case FW_CDEV_ISO_CONTEXT_RECEIVE_FILL_BUFFER:
+	case FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+		if (request->header_size)
+			return -EINVAL;
+		break;
+
+	case FW_CDEV_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER:
+	case FW_CDEV_ISO_CONTEXT_RECEIVE_DUALBUFFER:
+	case FW_CDEV_ISO_CONTEXT_RECEIVE:
+		if (   request->header_size < 4 || (request->header_size & 3)
+		    || request->header_size > 252)
+			return -EINVAL;
+ 
+ 		break;
+ 
+	case FW_CDEV_ISO_CONTEXT_TRANSMIT:
 		if (request->header_size < 4 || (request->header_size & 3))
 			return -EINVAL;
 
@@ -887,6 +902,7 @@ static int ioctl_queue_iso(struct client
 	unsigned long payload, buffer_end, header_length;
 	u32 control;
 	int count;
+	int ret;
 	struct {
 		struct fw_iso_packet packet;
 		u8 header[256];
@@ -930,20 +946,33 @@ static int ioctl_queue_iso(struct client
 		u.packet.sy = GET_SY(control);
 		u.packet.header_length = GET_HEADER_LENGTH(control);
 
-		if (ctx->type == FW_ISO_CONTEXT_TRANSMIT) {
+		switch (ctx->type) {
+
+		case FW_ISO_CONTEXT_TRANSMIT:
 			header_length = u.packet.header_length;
-		} else {
+			break;
+
+		case FW_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER:
+		case FW_ISO_CONTEXT_RECEIVE:
+		case FW_ISO_CONTEXT_RECEIVE_DUALBUFFER:
 			/*
 			 * We require that header_length is a multiple of
 			 * the fixed header size, ctx->header_size.
 			 */
-			if (ctx->header_size == 0) {
-				if (u.packet.header_length > 0)
-					return -EINVAL;
-			} else if (u.packet.header_length % ctx->header_size != 0) {
+			/* ctx->header_size can never be zero */
+			if (   u.packet.header_length == 0
+			    || u.packet.header_length % ctx->header_size != 0)
+				return -EINVAL;
+			header_length = 0;
+			break;
+
+		case FW_ISO_CONTEXT_RECEIVE_FILL_BUFFER:
+		case FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+			/* buffer memory must be quadlet aligned */
+			if (u.packet.header_length || (payload & 3))
 				return -EINVAL;
-			}
 			header_length = 0;
+			break;
 		}
 
 		next = (struct fw_cdev_iso_packet __user *)
@@ -959,9 +988,12 @@ static int ioctl_queue_iso(struct client
 		if (payload + u.packet.payload_length > buffer_end)
 			return -EINVAL;
 
-		if (fw_iso_context_queue(ctx, &u.packet,
-					 &client->buffer, payload))
+		ret = fw_iso_context_queue(ctx, &u.packet,
+					 &client->buffer, payload);
+		if (ret) {
+			count = ret;
 			break;
+		}
 
 		p = next;
 		payload += u.packet.payload_length;
@@ -982,7 +1014,7 @@ static int ioctl_start_iso(struct client
 	if (client->iso_context == NULL || request->handle != 0)
 		return -EINVAL;
 
-	if (client->iso_context->type == FW_ISO_CONTEXT_RECEIVE) {
+	if (client->iso_context->type != FW_ISO_CONTEXT_TRANSMIT) {
 		if (request->tags == 0 || request->tags > 15)
 			return -EINVAL;
 
@@ -1274,6 +1306,18 @@ static int ioctl_send_stream_packet(stru
 	return init_request(client, &request, dest, p->speed);
 }
 
+static int ioctl_set_iso_channels(struct client *client, void *buffer)
+{
+	struct fw_cdev_iso_set_channels *request = buffer;
+
+	if (client->iso_context == NULL || request->handle != 0)
+		return -EINVAL;
+
+	if (client->iso_context->type != FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL)
+		return -EINVAL;
+	return fw_iso_set_channels(client->iso_context, request->channels);
+}
+
 static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
 	ioctl_get_info,
 	ioctl_send_request,
@@ -1295,6 +1339,7 @@ static int (* const ioctl_handlers[])(st
 	ioctl_get_speed,
 	ioctl_send_broadcast_request,
 	ioctl_send_stream_packet,
+	iocts_set_iso_channels,
 };
 
 static int dispatch_ioctl(struct client *client,
@@ -1316,6 +1361,7 @@ static int dispatch_ioctl(struct client 
 		struct fw_cdev_get_cycle_timer		_0c;
 		struct fw_cdev_allocate_iso_resource	_0d;
 		struct fw_cdev_send_stream_packet	_13;
+		struct fw_cdev_iso_set_channels		_14;
 	})];
 	int ret;
 
--- linux-2.6.32/drivers/firewire/core.h.orig	2009-12-11 16:15:55.000000000 -0500
+++ linux-2.6.32/drivers/firewire/core.h	2009-12-11 16:16:49.000000000 -0500
@@ -86,6 +86,7 @@
 			 unsigned long payload);
 
 	int (*stop_iso)(struct fw_iso_context *ctx);
+	int (*iso_set_channels)(struct fw_iso_context *ctx,__u64 channels);
 };
 
 void fw_card_initialize(struct fw_card *card,
--- linux-2.6.32/drivers/firewire/ohci.c.orig	2009-12-11 16:17:31.000000000 -0500
+++ linux-2.6.32/drivers/firewire/ohci.c	2009-12-11 16:30:29.000000000 -0500
@@ -1907,6 +1907,32 @@ static int handle_ir_packet_per_buffer(s
 	return 1;
 }
 
+static int handle_ir_fill_buffer(struct context *context,
+				       struct descriptor *d,
+				       struct descriptor *last)
+{
+	struct iso_context *ctx =
+		container_of(context, struct iso_context, context);
+	struct descriptor *pd;
+
+	for (pd = d; pd <= last; pd++) {
+		if (pd->transfer_status)
+			break;
+	}
+	if (pd > last)
+		/* Descriptor(s) not done yet, stop iteration */
+		return 0;
+
+	if (le16_to_cpu(last->control) & DESCRIPTOR_IRQ_ALWAYS) {
+		ctx->base.callback(&ctx->base,
+				   ~0,
+				   0, NULL,
+				   ctx->base.callback_data);
+	}
+
+	return 1;
+}
+
 static int handle_it_packet(struct context *context,
 			    struct descriptor *d,
 			    struct descriptor *last)
@@ -1951,19 +1977,37 @@ static struct fw_iso_context *ohci_alloc
 	unsigned long flags;
 	int index, ret = -ENOMEM;
 
-	if (type == FW_ISO_CONTEXT_TRANSMIT) {
+	switch (type) {
+
+	case FW_ISO_CONTEXT_TRANSMIT:
 		channels = &dont_care;
 		mask = &ohci->it_context_mask;
 		list = ohci->it_context_list;
 		callback = handle_it_packet;
-	} else {
+		break;
+
+	case FW_ISO_CONTEXT_RECEIVE_DUALBUFFER:
+		if (!ohci->use_dualbuffer)
+			return ERR_PTR(-EINVAL);
+		callback = handle_ir_dualbuffer_packet;
+		goto handle_receive;
+
+	case FW_ISO_CONTEXT_RECEIVE:
+	case FW_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER:
+		callback = handle_ir_packet_per_buffer;
+		goto handle_receive;
+
+	case FW_ISO_CONTEXT_RECEIVE_FILL_BUFFER:
+	case FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+		callback = handle_ir_fill_buffer;
+	handle_receive:
 		channels = &ohci->ir_context_channels;
 		mask = &ohci->ir_context_mask;
 		list = ohci->ir_context_list;
-		if (ohci->use_dualbuffer)
-			callback = handle_ir_dualbuffer_packet;
-		else
-			callback = handle_ir_packet_per_buffer;
+		break;
+
+	default:
+		return ERR_PTR(-EINVAL);
 	}
 
 	spin_lock_irqsave(&ohci->lock, flags);
@@ -2013,7 +2057,9 @@ static int ohci_start_iso(struct fw_iso_
 	u32 control, match;
 	int index;
 
-	if (ctx->base.type == FW_ISO_CONTEXT_TRANSMIT) {
+	switch (ctx->base.type) {
+
+	case FW_ISO_CONTEXT_TRANSMIT:
 		index = ctx - ohci->it_context_list;
 		match = 0;
 		if (cycle >= 0)
@@ -2023,11 +2069,26 @@ static int ohci_start_iso(struct fw_iso_
 		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 1 << index);
 		reg_write(ohci, OHCI1394_IsoXmitIntMaskSet, 1 << index);
 		context_run(&ctx->context, match);
-	} else {
+		break;
+
+	case FW_ISO_CONTEXT_RECEIVE_DUALBUFFER:
+		control = IR_CONTEXT_DUAL_BUFFER_MODE;
+		goto do_receive;
+
+	case FW_ISO_CONTEXT_RECEIVE:
+	case FW_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER:
+		control = 0;
+		goto do_receive;
+
+	case FW_ISO_CONTEXT_RECEIVE_FILL_BUFFER:
+		control = IR_CONTEXT_BUFFER_FILL;
+		goto do_receive;
+
+	case FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+		control = IR_CONTEXT_BUFFER_FILL|IR_CONTEXT_MULTI_CHANNEL_MODE;
+	do_receive:
 		index = ctx - ohci->ir_context_list;
-		control = IR_CONTEXT_ISOCH_HEADER;
-		if (ohci->use_dualbuffer)
-			control |= IR_CONTEXT_DUAL_BUFFER_MODE;
+		control |= IR_CONTEXT_ISOCH_HEADER;
 		match = (tags << 28) | (sync << 8) | ctx->base.channel;
 		if (cycle >= 0) {
 			match |= (cycle & 0x07fff) << 12;
@@ -2038,6 +2099,7 @@ static int ohci_start_iso(struct fw_iso_
 		reg_write(ohci, OHCI1394_IsoRecvIntMaskSet, 1 << index);
 		reg_write(ohci, CONTEXT_MATCH(ctx->context.regs), match);
 		context_run(&ctx->context, control);
+		break;
 	}
 
 	return 0;
@@ -2196,7 +2258,8 @@ static int ohci_queue_iso_receive_dualbu
 	struct fw_iso_packet *p;
 	dma_addr_t d_bus, page_bus;
 	u32 z, header_z, length, rest;
-	int page, offset, packet_count, header_size;
+	int page, offset, packet_count, header_size, pkt_header_size, flags;
+	__le32 io_buf;
 
 	/*
 	 * FIXME: Cycle lost behavior should be configurable: lose
@@ -2211,56 +2274,68 @@ static int ohci_queue_iso_receive_dualbu
 	 * buffer, so we need at least 8 bytes.
 	 */
 	packet_count = p->header_length / ctx->base.header_size;
-	header_size = packet_count * max(ctx->base.header_size, (size_t)8);
+	pkt_header_size = max(ctx->base.header_size, (size_t)8);
 
-	/* Get header size in number of descriptors. */
-	header_z = DIV_ROUND_UP(header_size, sizeof(*d));
 	page     = payload >> PAGE_SHIFT;
 	offset   = payload & ~PAGE_MASK;
 	rest     = p->payload_length;
+	/*
+	 * The controllers I've tried have not worked with a second_req_count
+	 * of zero, so bail out rather than trying something we know won't
+	 * work.
+	 */
+	if (!rest)
+		return -EINVAL;
 
-	/* FIXME: make packet-per-buffer/dual-buffer a context option */
-	while (rest > 0) {
-		d = context_get_descriptors(&ctx->context,
-					    z + header_z, &d_bus);
+	do {
+		flags = 0;
+		if (p->skip) {
+			flags |= DESCRIPTOR_WAIT;
+			/*
+			 * We need to queue something here, so make it as
+			 * small as possible, since we don't know what packet
+			 * size we'll actually get.  Note that this will
+			 * Do The Wrong Thing on a zero-length sync packet
+			 */
+			length = min(rest, 4U);
+			header_size = pkt_header_size;
+			if (packet_count>1)
+				--packet_count;
+		} else {
+			header_size = packet_count * pkt_header_size;
+			if (offset + rest < PAGE_SIZE)
+				length = rest;
+			else
+				length = PAGE_SIZE - offset;
+		}
+		page_bus = page_private(buffer->pages[page]);
+		io_buf = cpu_to_le32(page_bus + offset);
+		if (p->interrupt && length == rest)
+			flags |= cpu_to_le16(DESCRIPTOR_IRQ_ALWAYS);
+
+		header_z = DIV_ROUND_UP(header_size, sizeof(*d));
+		d = context_get_descriptors(&ctx->context, z + header_z, &d_bus);
 		if (d == NULL)
 			return -ENOMEM;
 
 		db = (struct db_descriptor *) d;
 		db->control = cpu_to_le16(DESCRIPTOR_STATUS |
 					  DESCRIPTOR_BRANCH_ALWAYS);
-		db->first_size =
-		    cpu_to_le16(max(ctx->base.header_size, (size_t)8));
-		if (p->skip && rest == p->payload_length) {
-			db->control |= cpu_to_le16(DESCRIPTOR_WAIT);
-			db->first_req_count = db->first_size;
-		} else {
-			db->first_req_count = cpu_to_le16(header_size);
-		}
+		db->control |= cpu_to_le16(flags);
+		db->first_size = cpu_to_le16(pkt_header_size);
+		db->first_req_count = db->first_size;
 		db->first_res_count = db->first_req_count;
 		db->first_buffer = cpu_to_le32(d_bus + sizeof(*db));
-
-		if (p->skip && rest == p->payload_length)
-			length = 4;
-		else if (offset + rest < PAGE_SIZE)
-			length = rest;
-		else
-			length = PAGE_SIZE - offset;
-
 		db->second_req_count = cpu_to_le16(length);
 		db->second_res_count = db->second_req_count;
-		page_bus = page_private(buffer->pages[page]);
-		db->second_buffer = cpu_to_le32(page_bus + offset);
-
-		if (p->interrupt && length == rest)
-			db->control |= cpu_to_le16(DESCRIPTOR_IRQ_ALWAYS);
-
+		db->second_buffer = io_buf;
 		context_append(&ctx->context, d, z, header_z);
+
 		offset = (offset + length) & ~PAGE_MASK;
 		rest -= length;
 		if (offset == 0)
 			page++;
-	}
+	} while (rest>0);
 
 	return 0;
 }
@@ -2271,7 +2346,7 @@ static int ohci_queue_iso_receive_packet
 					unsigned long payload)
 {
 	struct iso_context *ctx = container_of(base, struct iso_context, base);
-	struct descriptor *d = NULL, *pd = NULL;
+	struct descriptor *d, *pd;
 	struct fw_iso_packet *p = packet;
 	dma_addr_t d_bus, page_bus;
 	u32 z, header_z, rest;
@@ -2309,8 +2384,9 @@ static int ohci_queue_iso_receive_packet
 		d->data_address = cpu_to_le32(d_bus + (z * sizeof(*d)));
 
 		rest = payload_per_buffer;
+		pd = d;
 		for (j = 1; j < z; j++) {
-			pd = d + j;
+			pd++;
 			pd->control = cpu_to_le16(DESCRIPTOR_STATUS |
 						  DESCRIPTOR_INPUT_MORE);
 
@@ -2342,6 +2418,60 @@ static int ohci_queue_iso_receive_packet
 	return 0;
 }
 
+/*
+ * In fill buffer mode, the header/trailer are put in the buffer with the
+ * data, so no headers are sent in the interrupt event.  This makes the
+ * DMA program trivially easy.
+ * "p->payload_length" is the total memory area to use, so the maximum
+ * payload data that can be received is p->payload_length-(number_of_packets)*8
+ */
+static int ohci_queue_iso_receive_fill_buffer(struct fw_iso_context *base,
+					struct fw_iso_packet *packet,
+					struct fw_iso_buffer *buffer,
+					unsigned long payload)
+{
+	struct iso_context *ctx = container_of(base, struct iso_context, base);
+	struct descriptor *d;
+	struct fw_iso_packet *p = packet;
+	dma_addr_t d_bus, page_bus;
+	u32 z, rest;
+	int i, length, is_last;
+	int page, offset;
+
+	page     = payload >> PAGE_SHIFT;
+	offset   = payload & ~PAGE_MASK;
+	rest = p->payload_length;
+	/* we need a descriptor for each page in the buffer, that's it. */
+	z = DIV_ROUND_UP( offset + rest, PAGE_SIZE);
+	for ( i = 0; i < z; i++ ) {
+		d = context_get_descriptors(&ctx->context, 1, &d_bus);
+		if (d == NULL)
+			return -ENOMEM;
+		is_last = i == z - 1;
+		d->control      = cpu_to_le16(DESCRIPTOR_INPUT_MORE | DESCRIPTOR_BRANCH_ALWAYS );
+		if (p->skip && i == 0)
+			d->control |= cpu_to_le16(DESCRIPTOR_WAIT);
+		if (p->interrupt && is_last) {
+			d->control |= cpu_to_le16(DESCRIPTOR_IRQ_ALWAYS);
+		}
+		if (offset + rest < PAGE_SIZE)
+			length = rest;
+		else
+			length = PAGE_SIZE - offset;
+		d->req_count = cpu_to_le16(length);
+		d->res_count = d->req_count;
+		d->transfer_status = 0;
+		page_bus = page_private(buffer->pages[page]);
+		d->data_address = cpu_to_le32(page_bus + offset );
+		rest -= length;
+		offset = (offset + length) & ~PAGE_MASK;
+		if (offset == 0)
+			page++;
+		context_append(&ctx->context, d, 1, 0);
+	}
+	return 0;
+}
+
 static int ohci_queue_iso(struct fw_iso_context *base,
 			  struct fw_iso_packet *packet,
 			  struct fw_iso_buffer *buffer,
@@ -2352,19 +2482,48 @@ static int ohci_queue_iso(struct fw_iso_
 	int ret;
 
 	spin_lock_irqsave(&ctx->context.ohci->lock, flags);
-	if (base->type == FW_ISO_CONTEXT_TRANSMIT)
+	switch (base->type) {
+
+	case FW_ISO_CONTEXT_TRANSMIT:
 		ret = ohci_queue_iso_transmit(base, packet, buffer, payload);
-	else if (ctx->context.ohci->use_dualbuffer)
+		break;
+
+	case FW_ISO_CONTEXT_RECEIVE_DUALBUFFER:
 		ret = ohci_queue_iso_receive_dualbuffer(base, packet,
 							buffer, payload);
-	else
+		break;
+
+	case FW_ISO_CONTEXT_RECEIVE:
+	case FW_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER:
 		ret = ohci_queue_iso_receive_packet_per_buffer(base, packet,
-							buffer, payload);
+							       buffer, payload);
+		break;
+
+	case FW_ISO_CONTEXT_RECEIVE_FILL_BUFFER:
+	case FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+		ret = ohci_queue_iso_receive_fill_buffer ( base, packet, buffer, payload );
+		break;
+
+	default: /* SHUT UP GCC */
+		ret = -EIO;
+	}
 	spin_unlock_irqrestore(&ctx->context.ohci->lock, flags);
 
 	return ret;
 }
 
+
+static int ohci_iso_set_channels(struct fw_iso_context *base, __u64 channels)
+{
+	struct fw_ohci *ohci = fw_ohci(base->card);
+
+	reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, ~0);
+	reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, ~0);
+	reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet, channels>>32);
+	reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet, channels);
+	return 0;
+}
+
 static const struct fw_card_driver ohci_driver = {
 	.enable			= ohci_enable,
 	.update_phy_reg		= ohci_update_phy_reg,
@@ -2380,6 +2539,7 @@ static const struct fw_card_driver ohci_
 	.queue_iso		= ohci_queue_iso,
 	.start_iso		= ohci_start_iso,
 	.stop_iso		= ohci_stop_iso,
+	.iso_set_channels	= ohci_iso_set_channels,
 };
 
 #ifdef CONFIG_PPC_PMAC



