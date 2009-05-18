Date: Mon, 18 May 2009 13:08:06 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [RFC patch] Update to firewire-ipv4
Message-ID: <20090518170806.GA32034@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Note that this code does not yet conform to the kernel coding style.

Fixes:

Use Stefan Richter's is-local patch instead of attempting to match
node-ids.

Remove lots of #if 0 old code.

Added a module paramater to control how much memory it uses for ISO
receive packets.

Cleaned up the ISO receive code, and fixed a bug in re-queueing
buffers after an ISO packet is received.

Removed a double spinlock-unlock.

Removed an off-by-one error in the packet fragment code.

Fixed an endian problem in setting the MAC address of transmitted
packets.

Disable limiting setting the max MTU based on local DMA limits.  This
is for testing--the max mtu setting should still be limited in the
production code.

Add more debugging in several places.

Limit transmit speed to S400 or slower to work around still-remaining
bugs.


Known bugs:

We need to walk the topology map to determine the actual maximum speed
we can transmit to a given remote node.  Otherwise, two S800 hosts
connected by a S400 hub will attempt to talk to each other as S800.

We should keep track of the speed of all other IPv4-capable nodes on
the bus, so we can transmit broadcast packets at the highest speed
that all nodes support.  Currently we just use S100 for all
broadcasts, which wastes bus bandwidth.


Needs more testing:

The fragment reassembly code has only been tested under best-case
conditions.  It really needs a thorough pounding, including
overlapping fragments, fragments larger than the datagram size, etc.
I think eth1394 may have some dangerous bugs in this area.

It needs better throughput testing than just a couple of ad-hoc
"ping -f"s.

Multicast has not been tested at all.


Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- linux-old/drivers/firewire/fw-ipv4.c	2009-05-18 12:40:39.000000000 -0400
+++ linux-new/drivers/firewire/fw-ipv4.c	2009-05-15 17:35:15.000000000 -0400
@@ -21,17 +21,48 @@
 #include "fw-transaction.h"
 #include "fw-topology.h"
 
+/* Things to potentially make runtime cofigurable */
+/* must be at least as large as our maximum receive size */
+#define FIFO_SIZE 4096
+/* Network timeout in glibbles */
+#define IPV4_TIMEOUT       100000
+
+/* Runitme configurable paramaters */
+static int ipv4_mpd = 25;
+static int ipv4_max_xmt = 0;
+/* 16k for receiving arp and broadcast packets.  Enough? */
+static int ipv4_iso_page_count = 4;
+
+/*
+ * Based on the eth1394 module by Ben Collins (bcollins@debian.org),
+ * but all bugs are mine, not his.
+ */
+MODULE_AUTHOR("Jay Fenlason (fenlason@redhat.com)");
+MODULE_DESCRIPTION("Firewire IPv4 Driver (IPv4-over-IEEE1394 as per RFC 2734)");
+MODULE_LICENSE("GPL");
+MODULE_DEVICE_TABLE(ieee1394, ipv4_id_table);
+module_param_named(max_partial_datagrams, ipv4_mpd, int, S_IRUGO | S_IWUSR);
+MODULE_PARM_DESC(max_partial_datagrams, "Maximum number of received"
+ " incomplete fragmented datagrams (default = 25).");
+
+/* Max xmt is useful for forcing fragmentation, which makes testing easier. */
+module_param_named(max_transmit, ipv4_max_xmt, int, S_IRUGO | S_IWUSR);
+MODULE_PARM_DESC(max_transmit, "Maximum datagram size to transmit"
+ " (larger datagrams will be fragmented) (default = 0 (use hardware defaults).");
+
+/* iso page count controls how many pages will be used for receiving broadcast packets. */
+module_param_named(iso_pages, ipv4_iso_page_count, int, S_IRUGO | S_IWUSR);
+MODULE_PARM_DESC(iso_pages, "Number of pages to use for receiving broadcast packets"
+ " (default = 4).");
+
+/* uncomment this line to do debugging */
 #define fw_debug(s, args...) printk(KERN_DEBUG KBUILD_MODNAME ": " s, ## args)
-/* Remove these three lines to do debugging */
+
+/* comment out these lines to do debugging. */
 /* #undef fw_debug */
 /* #define fw_debug(s...) */
 /* #define print_hex_dump(l...) */
 
-
-/* 16k for receiving arp and broadcast packets.  Enough? */
-/* FIXME: make runtime configurable? */
-#define IPV4_ISO_PAGE_COUNT 4
-
 /* Define a fake hardware header format for the networking core.  Note that
  * header size cannot exceed 16 bytes as that is the size of the header cache.
  * Also, we do not need the source address in the header so we omit it and
@@ -40,10 +71,14 @@
 /* This must equal sizeof(struct ipv4_ether_hdr) */
 #define IPV4_HLEN (10)
 
+/* FIXME: what's a good size for this? */
+#define INVALID_FIFO_ADDR (u64)~0ULL
+
+/* Things specified by standards */
 #define BROADCAST_CHANNEL 31
 
-/* Network timeout in glibbles */
-#define IPV4_TIMEOUT       100000
+#define S100_BUFFER_SIZE 512
+#define MAX_BUFFER_SIZE 4096
 
 #define IPV4_GASP_SPECIFIER_ID	0x00005EU
 #define IPV4_GASP_VERSION	0x00000001U
@@ -54,8 +89,6 @@
 #define IPV4_FRAG_HDR_SIZE	(2 * sizeof(u32))
 #define IPV4_FRAG_OVERHEAD	sizeof(u32)
 
-#define FIFO_SIZE 4096
-#define INVALID_FIFO_ADDR (u64)~0ULL
 #define ALL_NODES 0x003f
 
 #define IPV4_HDR_UNFRAG		0	/* unfragmented		*/
@@ -101,6 +134,7 @@ enum ipv4_tx_type {
 enum ipv4_broadcast_state {
 	IPV4_BROADCAST_ERROR,
 	IPV4_BROADCAST_RUNNING,
+	IPV4_BROADCAST_STOPPED,
 };
 
 #define ipv4_get_hdr_lf(h)		(((h)->w0&0xC0000000)>>30)
@@ -194,15 +228,15 @@ struct ipv4_node {
 	/* Number of entries in pdg_list at the moment */
 	unsigned pdg_size;
 
-	/* current generation of the remote node */
-	u8 generation;
-	/* Current node_id of the remote node */
-	u16 nodeid;
 	/* max payload to transmit to this remote node */
 	/* This already includes the IPV4_FRAG_HDR_SIZE overhead */
 	u16 max_payload;
 	/* outgoing datagram label */
 	u16 datagram_label;
+	/* Current node_id of the remote node */
+	u16 nodeid;
+	/* current generation of the remote node */
+	u8 generation;
 	/* max speed that this node can receive at */
 	u8 xmt_speed;
 };
@@ -213,22 +247,10 @@ struct ipv4_priv {
 	enum ipv4_broadcast_state broadcast_state;
 	struct fw_iso_context *broadcast_rcv_context;
 	struct fw_iso_buffer broadcast_rcv_buffer;
-	void *broadcast_rcv_buffer_ptrs[IPV4_ISO_PAGE_COUNT];
-	unsigned broadcast_rcv_next_page;
-
-#if 0
-	struct fw_iso_context *broadcast_xmt_context;
-	struct fw_iso_buffer broadcast_xmt_buffer;
-	void *broadcast_xmt_buffer_ptrs[IPV4_ISO_PAGE_COUNT];
-	/* The next page to use for an xmt packet */
-	unsigned broadcast_xmt_next_page;
-	/* The page that was last used by an xmt packet */
-	/*
-	 * If free_page == next_page, all pages are free
-	 * If free_page == next_page - 1, all pages are in use
-	 */
-	unsigned broadcast_xmt_free_page;
-#endif
+	void **broadcast_rcv_buffer_ptrs;
+	unsigned broadcast_rcv_next_ptr;
+	unsigned num_broadcast_rcv_ptrs;
+	unsigned rcv_buffer_size;
 	/*
 	 * This value is the maximum unfragmented datagram size that can be
 	 * sent by the hardware.  It already has the GASP overhead and the
@@ -274,14 +296,11 @@ struct ipv4_packet_task {
 	int outstanding_pkts;
 	unsigned max_payload;
 	u64 fifo_addr;
-	unsigned speed;
 	u16 dest_node;
 	u8 generation;
+	u8 speed;
 };
 
-static int ipv4_mpd = 25;
-static int ipv4_max_xmt = 0;
-
 static struct kmem_cache *ipv4_packet_task_cache;
 
 static const char ipv4_driver_name[] = "firewire-ipv4";
@@ -318,22 +337,6 @@ static struct fw_descriptor ipv4_unit_di
 	.data = ipv4_unit_directory_data
 };
 
-/*
- * Based on the eth1394 module by Ben Collins (bcollins@debian.org),
- * but all bugs are mine, not his.
- */
-MODULE_AUTHOR("Jay Fenlason (fenlason@redhat.com)");
-MODULE_DESCRIPTION("Firewire IPv4 Driver (IPv4-over-IEEE1394 as per RFC 2734)");
-MODULE_LICENSE("GPL");
-MODULE_DEVICE_TABLE(ieee1394, ipv4_id_table);
-module_param_named(max_partial_datagrams, ipv4_mpd, int, S_IRUGO | S_IWUSR);
-MODULE_PARM_DESC(max_partial_datagrams, "Maximum number of received"
- " incomplete fragmented datagrams (default = 25).");
-
-module_param_named(max_transmit, ipv4_max_xmt, int, S_IRUGO | S_IWUSR);
-MODULE_PARM_DESC(max_transmit, "Maximum datagram size to transmit"
- " (larger datagrams will be fragmented) (default = 0 (use hardware defaults).");
-
 static int ipv4_send_packet(struct ipv4_packet_task *ptask );
 
 /* ------------------------------------------------------------------ */
@@ -621,7 +624,7 @@ static int ipv4_node_new ( struct fw_car
 	rmb();
 	node->nodeid = device->node_id;
 	 /* FIXME what should it really be? */
-	node->max_payload = 512 - IPV4_UNFRAG_HDR_SIZE;
+	node->max_payload = S100_BUFFER_SIZE - IPV4_UNFRAG_HDR_SIZE;
 	node->datagram_label = 0U;
 	node->xmt_speed = device->max_speed;
 	list_add_tail ( &node->ipv4_nodes, &card->ipv4_nodes );
@@ -698,13 +701,14 @@ static void ipv4_node_delete ( struct fw
 
 
 static int ipv4_finish_incoming_packet ( struct net_device *netdev,
- struct sk_buff *skb, bool is_broadcast, u16 ether_type ) {
+ struct sk_buff *skb, u16 source_node_id, bool is_broadcast, u16 ether_type ) {
 	struct ipv4_priv *priv;
 	static u64 broadcast_hw = ~0ULL;
 	int status;
+	u64 guid;
 
-	fw_debug ( "ipv4_finish_incoming_packet(%p, %p, %s, %x\n",
- netdev, skb, is_broadcast ? "true" : "false", ether_type );
+	fw_debug ( "ipv4_finish_incoming_packet(%p, %p, %x, %s, %x\n",
+ netdev, skb, source_node_id, is_broadcast ? "true" : "false", ether_type );
 	priv = netdev_priv(netdev);
 	/* Write metadata, and then pass to the receive level */
 	skb->dev = netdev;
@@ -730,7 +734,6 @@ static int ipv4_finish_incoming_packet (
 		u8 sspd;
 		u16 max_payload;
 		struct ipv4_node *node;
-		__be64 guid;
 		static const u16 ipv4_speed_to_max_payload[] = {
 			/* S100, S200, S400, S800, S1600, S3200 */
 			    512, 1024, 2048, 4096,  4096,  4096
@@ -764,13 +767,32 @@ static int ipv4_finish_incoming_packet (
 			fw_notify ( "No node for ARP packet from %llx\n", guid );
 			goto failed_proto;
 		}
+		if ( node->nodeid != source_node_id || node->generation != priv->card->generation ) {
+			fw_notify ( "Internal error: node->nodeid (%x) != soucre_node_id (%x) or node->generation (%x) != priv->card->generation(%x)\n",
+ node->nodeid, source_node_id, node->generation, priv->card->generation );
+			node->nodeid = source_node_id;
+			node->generation = priv->card->generation;
+		}
 
+		/* FIXME: for debugging */
+		if ( sspd > SCODE_400 )
+			sspd = SCODE_400;
 		/* Update our speed/payload/fifo_offset table */
+		/*
+		 * FIXME: this does not handle cases where two high-speed endpoints must use a slower speed because of
+		 * a lower speed hub between them.  We need to look at the actual topology map here.
+		 */
 		fw_debug ( "Setting node %p fifo %llx (was %llx), max_payload %x (was %x), speed %x (was %x)\n",
  node, fifo_addr, node->fifo, max_payload, node->max_payload, sspd, node->xmt_speed );
 		node->fifo =	fifo_addr;
 		node->max_payload = max_payload;
-		node->xmt_speed =	sspd;
+		/*
+		 * Only allow speeds to go down from their initial value.
+		 * Otherwise a local node that can only do S400 or slower may
+		 * be told to transmit at S800 to a faster remote node.
+		 */
+		if ( node->xmt_speed > sspd )
+			node->xmt_speed = sspd;
 
 		/*
 		 * Now that we're done with the 1394 specific stuff, we'll
@@ -796,7 +818,8 @@ static int ipv4_finish_incoming_packet (
 	}
 
 	/* Now add the ethernet header. */
-	if (dev_hard_header(skb, netdev, ether_type, is_broadcast ? &broadcast_hw : &priv->card->guid, NULL,
+	guid = cpu_to_be64(priv->card->guid);
+	if (dev_hard_header(skb, netdev, ether_type, is_broadcast ? &broadcast_hw : &guid, NULL,
  skb->len) >= 0) {
 		struct ipv4_ether_hdr *eth;
 		u16 *rawp;
@@ -816,7 +839,11 @@ static int ipv4_finish_incoming_packet (
 #endif
 		} else {
 			if (memcmp(eth->h_dest, netdev->dev_addr, netdev->addr_len)) {
-				fw_debug ( "Otherhost\n" );
+				u64 a1, a2;
+
+				memcpy ( &a1, eth->h_dest, sizeof(u64));
+				memcpy ( &a2, netdev->dev_addr, sizeof(u64));
+				fw_debug ( "Otherhost %llx %llx %x\n", a1, a2, netdev->addr_len );
 				skb->pkt_type = PACKET_OTHERHOST;
 			}
 		}
@@ -859,7 +886,7 @@ static int ipv4_finish_incoming_packet (
 
 /* ------------------------------------------------------------------ */
 
-static int ipv4_incoming_packet ( struct ipv4_priv *priv, u32 *buf, int len, u16 from_node, bool is_broadcast ) {
+static int ipv4_incoming_packet ( struct ipv4_priv *priv, u32 *buf, int len, u16 source_node_id, bool is_broadcast ) {
 	struct sk_buff *skb;
 	struct net_device *netdev;
 	struct ipv4_hdr hdr;
@@ -873,7 +900,7 @@ static int ipv4_incoming_packet ( struct
 	int retval;
 	u16 ether_type;
 
-	fw_debug ( "ipv4_incoming_packet(%p, %p, %d, %x, %s)\n", priv, buf, len, from_node, is_broadcast ? "true" : "false" );
+	fw_debug ( "ipv4_incoming_packet(%p, %p, %d, %x, %s)\n", priv, buf, len, source_node_id, is_broadcast ? "true" : "false" );
 	netdev = priv->card->netdev;
 
 	hdr.w0 = ntohl(buf[0]);
@@ -897,7 +924,7 @@ static int ipv4_incoming_packet ( struct
 		}
 		skb_reserve(skb, (netdev->hard_header_len + 15) & ~15);
 		memcpy(skb_put(skb, len), buf, len );
-		return ipv4_finish_incoming_packet(netdev, skb, is_broadcast, ether_type );
+		return ipv4_finish_incoming_packet(netdev, skb, source_node_id, is_broadcast, ether_type );
 	}
 	/* A datagram fragment has been received, now the fun begins. */
 	hdr.w1 = ntohl(buf[1]);
@@ -911,9 +938,9 @@ static int ipv4_incoming_packet ( struct
 		ether_type = 0; /* Shut up compiler! */
 	}
 	datagram_label = ipv4_get_hdr_dgl(&hdr);
-	dg_size = ipv4_get_hdr_dg_size(&hdr) + 1;
+	dg_size = ipv4_get_hdr_dg_size(&hdr); /* ??? + 1 */
 	fw_debug ( "fragmented: %x.%x = lf %x, ether_type %x, fg_off %x, dgl %x, dg_size %x\n", hdr.w0, hdr.w1, lf, ether_type, fg_off, datagram_label, dg_size );
-	node = ipv4_node_find_by_nodeid ( priv, from_node);
+	node = ipv4_node_find_by_nodeid ( priv, source_node_id);
 	spin_lock_irqsave(&node->pdg_lock, flags);
 	pd = ipv4_pd_find( node, datagram_label );
 	if (pd == NULL) {
@@ -970,7 +997,7 @@ static int ipv4_incoming_packet ( struct
 		skb = skb_get(pd->skb);
 		ipv4_pd_delete ( pd );
 		spin_unlock_irqrestore(&node->pdg_lock, flags);
-		return ipv4_finish_incoming_packet ( netdev, skb, false, ether_type );
+		return ipv4_finish_incoming_packet ( netdev, skb, source_node_id, false, ether_type );
 	}
 	/*
 	 * Datagram is not complete, we're done for the
@@ -1002,6 +1029,8 @@ static void ipv4_receive_packet ( struct
 	    || generation != card->generation
 	    || offset != priv->handler.offset ) {
 		fw_send_response(card, r, RCODE_CONFLICT_ERROR);
+		fw_debug("Conflict error card node_id=%x, card generation=%x, local offset %llx\n",
+ card->node_id, card->generation, (unsigned long long)priv->handler.offset );
 		return;
 	} 
 	status = ipv4_incoming_packet ( priv, payload, length, source, false );
@@ -1017,16 +1046,15 @@ static void ipv4_receive_broadcast(struc
  size_t header_length, void *header, void *data) {
 	struct ipv4_priv *priv;
 	struct fw_iso_packet packet;
-	unsigned long offset;
-	unsigned max_receive;
 	struct fw_card *card;
 	u16 *hdr_ptr;
 	u32 *buf_ptr;
 	int retval;
 	u32 length;
-	u32 source_id;
+	u16 source_node_id;
 	u32 specifier_id;
 	u32 ver;
+	unsigned long offset;
 	unsigned long flags;
 
 	fw_debug ( "ipv4_receive_broadcast ( context=%p, cycle=%x, header_length=%lx, header=%p, data=%p )\n", context, cycle, (unsigned long)header_length, header, data );
@@ -1036,9 +1064,10 @@ static void ipv4_receive_broadcast(struc
 	hdr_ptr = header;
 	length = ntohs(hdr_ptr[0]);
 	spin_lock_irqsave(&priv->lock,flags);
-	buf_ptr = priv->broadcast_rcv_buffer_ptrs[priv->broadcast_rcv_next_page++];
-	if ( priv->broadcast_rcv_next_page == IPV4_ISO_PAGE_COUNT )
-		priv->broadcast_rcv_next_page = 0;
+	offset = priv->rcv_buffer_size * priv->broadcast_rcv_next_ptr;
+	buf_ptr = priv->broadcast_rcv_buffer_ptrs[priv->broadcast_rcv_next_ptr++];
+	if ( priv->broadcast_rcv_next_ptr == priv->num_broadcast_rcv_ptrs )
+		priv->broadcast_rcv_next_ptr = 0;
 	spin_unlock_irqrestore(&priv->lock,flags);
 	fw_debug ( "length %u at %p\n", length, buf_ptr );
 	print_hex_dump ( KERN_DEBUG, "buffer: ", DUMP_PREFIX_OFFSET, 32, 1, buf_ptr, length, false );
@@ -1046,22 +1075,21 @@ static void ipv4_receive_broadcast(struc
 	specifier_id =    (be32_to_cpu(buf_ptr[0]) & 0xffff) << 8
 			| (be32_to_cpu(buf_ptr[1]) & 0xff000000) >> 24;
 	ver = be32_to_cpu(buf_ptr[1]) & 0xFFFFFF;
-	source_id = be32_to_cpu(buf_ptr[0]) >> 16;
-	/* fw_debug ( "source %x SpecID %x ver %x\n", source_id, specifier_id, ver ); */
+	source_node_id = be32_to_cpu(buf_ptr[0]) >> 16;
+	/* fw_debug ( "source %x SpecID %x ver %x\n", source_node_id, specifier_id, ver ); */
 	if ( specifier_id == IPV4_GASP_SPECIFIER_ID && ver == IPV4_GASP_VERSION ) {
 		buf_ptr += 2;
 		length -= IPV4_GASP_OVERHEAD;
-		ipv4_incoming_packet(priv, buf_ptr, length, source_id, true);
-	}
-	max_receive = PAGE_SIZE;
-	packet.payload_length = max_receive;
+		ipv4_incoming_packet(priv, buf_ptr, length, source_node_id, true);
+	} else
+		fw_debug ( "Ignoring packet: not GASP\n" );
+	packet.payload_length = priv->rcv_buffer_size;
 	packet.interrupt = 1;
 	packet.skip = 0;
 	packet.tag = 3;
 	packet.sy = 0;
 	packet.header_length = IPV4_GASP_OVERHEAD;
 	spin_lock_irqsave(&priv->lock,flags);
-	offset = PAGE_SIZE * priv->broadcast_rcv_next_page;
 	retval = fw_iso_context_queue ( priv->broadcast_rcv_context, &packet,
  &priv->broadcast_rcv_buffer, offset );
 	spin_unlock_irqrestore(&priv->lock,flags);
@@ -1144,7 +1172,7 @@ static void ipv4_write_complete ( struct
 	struct ipv4_packet_task *ptask;
 
 	ptask = data;
-	fw_debug ( "ipv4_write_complete ( %p, %d, %p, %lx, %p )\n",
+	fw_debug ( "ipv4_write_complete ( %p, %x, %p, %lx, %p )\n",
  card, rcode, payload, (unsigned long)length, data );
 	debug_ptask ( ptask );
 
@@ -1156,26 +1184,6 @@ static void ipv4_write_complete ( struct
 	}
 }
 
-#if 0
-static void
-ipv4_broadcast_complete(struct fw_packet *packet,
-			struct fw_card *card, int status)
-{
-	struct ipv4_packet_task *ptask;
-	struct fw_transaction *t;
-
-	fw_error( "ipv4_broadcast_complete(packet=%p { speed=%d, generation=%d, header=[%x,%x,%x,%x], header_length=%llx, payload=%p, payload_length=%llx, timestamp=%x, callback=%p, ack=%d, driver_data=%p }, card=%p, status=%d)\n",
- packet, packet->speed, packet->generation, packet->header[0], packet->header[1],
- packet->header[2], packet->header[3], (unsigned long long)(packet->header_length),
- packet->payload, (unsigned long long)packet->payload_length, packet->timestamp, packet->callback, packet->ack, packet->driver_data, card, status );
-	t = container_of(packet, struct fw_transaction, packet);
-	ptask = container_of(t, struct ipv4_packet_task, transaction);
-	debug_ptask(ptask);
-	/* ??? check status */
-	ipv4_transmit_packet_done(ptask);
-}
-#endif
-
 static int ipv4_send_packet ( struct ipv4_packet_task *ptask ) {
 	struct ipv4_priv *priv;
 	unsigned tx_len;
@@ -1218,91 +1226,29 @@ static int ipv4_send_packet ( struct ipv
 		packets[0] = htonl(nodeid << 16 | (IPV4_GASP_SPECIFIER_ID>>8));
 		packets[1] = htonl((IPV4_GASP_SPECIFIER_ID & 0xFF) << 24 | IPV4_GASP_VERSION);
 		fw_send_request ( priv->card, &ptask->transaction, TCODE_STREAM_DATA,
- fw_stream_packet_destination_id(0, BROADCAST_CHANNEL, 3),
- generation, ptask->speed, 0ULL, ptask->skb->data, tx_len + 8, ipv4_write_complete, ptask );
+ fw_stream_packet_destination_id(3, BROADCAST_CHANNEL, 0),
+ generation, SCODE_100, 0ULL, ptask->skb->data, tx_len + 8, ipv4_write_complete, ptask );
 		spin_lock_irqsave(&priv->lock,flags);
 		list_add_tail ( &ptask->packet_list, &priv->broadcasted_list );
 		spin_unlock_irqrestore(&priv->lock,flags);
-#if 0
-		/* This assumes that sizeof(struct fw_iso_packet) >= sizeof(u32) */
-		struct fw_iso_packet packets[3];
-		unsigned long offset;
-		unsigned char *ptr;
-
-		packets[0].payload_length = tx_len;
-		packets[0].interrupt = 1;
-		packets[0].skip = 0;
-		packets[0].tag = 3; /* ??? */
-		packets[0].sy = 0;
-		packets[0].header_length = IPV4_GASP_OVERHEAD;
-		/* FIXME: can race with bus reset? */
-		packets[0].header[0] = htonl(priv->card->node_id << 16 |
-		                                 (IPV4_GASP_SPECIFIER_ID>>8));
-		packets[0].header[1] = htonl((IPV4_GASP_SPECIFIER_ID & 0xFF) << 24 |
-						 IPV4_GASP_VERSION);
-		/* Maybe there's a way to use the skb's page directly? */
-		spin_lock_irqsave(&priv->lock,flags);
-		/* No free xmt pages? */
-		if ( ( priv->broadcast_xmt_free_page + 1 ) % IPV4_ISO_PAGE_COUNT == priv->broadcast_xmt_next_page )
-			return -ENOMEM;
-		offset = priv->broadcast_xmt_next_page * PAGE_SIZE;
-		ptr = priv->broadcast_xmt_buffer_ptrs[priv->broadcast_xmt_next_page];
-		priv->broadcast_xmt_next_page++;
-		if ( priv->broadcast_xmt_next_page == IPV4_ISO_PAGE_COUNT )
-			priv->broadcast_xmt_next_page = 0;
-		memcpy ( ptr, ptask->skb->data, tx_len );
-		retval = fw_iso_context_queue ( priv->broadcast_xmt_context, &packets[0],
- &priv->broadcast_xmt_buffer, offset );
-		if ( retval < 0 ) {
-			/* FIXME: free buffer */
-			goto fail;
-		}
-		retval = fw_iso_context_start ( priv->broadcast_xmt_context, -1, 0, FW_ISO_CONTEXT_MATCH_ALL_TAGS );
-		if ( retval < 0 ) /* FIXME: recover how??? */
-			goto fail;
-#endif
-		spin_unlock_irqrestore(&priv->lock,flags);
 		return retval;
 	}
-	fw_send_request ( priv->card, &ptask->transaction, TCODE_WRITE_BLOCK_REQUEST, ptask->dest_node, ptask->generation,
- ptask->speed, ptask->fifo_addr, ptask->skb->data, tx_len, ipv4_write_complete, ptask );
+	fw_debug("send_request (%p, %p, WRITE_BLOCK, %x, %x, %x, %llx, %p, %d, %p, %p\n",
+ priv->card, &ptask->transaction, ptask->dest_node, ptask->generation,
+ ptask->speed, (unsigned long long)ptask->fifo_addr, ptask->skb->data, tx_len,
+ ipv4_write_complete, ptask );
+	fw_send_request ( priv->card, &ptask->transaction,
+ TCODE_WRITE_BLOCK_REQUEST, ptask->dest_node, ptask->generation, ptask->speed,
+ ptask->fifo_addr, ptask->skb->data, tx_len, ipv4_write_complete, ptask );
 	spin_lock_irqsave(&priv->lock,flags);
 	list_add_tail ( &ptask->packet_list, &priv->sent_list );
 	spin_unlock_irqrestore(&priv->lock,flags);
 	netdev = priv->card->netdev;
 	netdev->trans_start = jiffies;
 	return 0;
-
-#if 0
- fail:
-	list_add_tail ( &ptask->packet_list, &priv->packet_list );
-	spin_unlock_irqrestore(&priv->lock,flags);
-	fw_error ( "ipv4_send_packet: Failed!!!\n" );
-	return retval;
-#endif
 }
 
-#if 0
-static void ipv4_transmit_broadcast_complete(struct fw_iso_context *context, u32 cycle,
- size_t header_length, void *header, void *data) {
-	struct ipv4_priv *priv;
-	struct ipv4_packet_task *ptask;
-
-	priv = data;
-	fw_debug ( "ipv4_transmit_broadcast_complete ( %p, %x, %lx, %p, %p )\n", context, cycle, (unsigned long)header_length, header, data );
-	if ( ++(priv->broadcast_xmt_free_page) == IPV4_ISO_PAGE_COUNT )
-		priv->broadcast_xmt_free_page = 0;
-	if ( list_empty(&priv->broadcasted_list) ) {
-		fw_error("Transmit broadcast complete without any broadcasted packets?\n" );
-		return;
-	}
-	ptask = list_first_entry ( &priv->broadcasted_list, struct ipv4_packet_task, packet_list );
-	ipv4_transmit_packet_done ( ptask );
-}
-#endif
-
 static int ipv4_broadcast_start ( struct ipv4_priv *priv ) {
-	unsigned iso_buf_size;
 	struct fw_iso_context *context;
 	int retval;
 	unsigned num_packets;
@@ -1314,6 +1260,7 @@ static int ipv4_broadcast_start ( struct
 
 	if ( priv->card->broadcast_channel != (BROADCAST_CHANNEL_VALID|BROADCAST_CHANNEL_INITIAL)) {
 		fw_notify ( "Invalid broadcast channel %x\n", priv->card->broadcast_channel );
+		/* FIXME: try again later? */
 		/* return -EINVAL; */
 	}
 	if ( priv->local_fifo == INVALID_FIFO_ADDR ) {
@@ -1331,37 +1278,45 @@ static int ipv4_broadcast_start ( struct
 			goto failed_initial;
 		priv->local_fifo = priv->handler.offset;
 	}
-	/* FIXME: rawiso limits us to PAGE_SIZE */
-	iso_buf_size = min((unsigned)PAGE_SIZE,
-			   2 * (1U << (priv->card->max_receive + 1)));
+
+	/*
+	 * FIXME: rawiso limits us to PAGE_SIZE.  This only matters if we ever have
+	 * a machine with PAGE_SIZE < 4096
+	 */
 	max_receive = 1U << (priv->card->max_receive + 1);
+	num_packets = ( ipv4_iso_page_count * PAGE_SIZE ) / max_receive;
 	if ( ! priv->broadcast_rcv_context ) {
+		void **ptrptr;
+
 		context = fw_iso_context_create ( priv->card,
  FW_ISO_CONTEXT_RECEIVE, BROADCAST_CHANNEL,
  priv->card->link_speed, 8, ipv4_receive_broadcast, priv );
 		if (IS_ERR(context)) {
 			retval = PTR_ERR(context);
-			goto failed_fifo;
+			goto failed_context_create;
 		}
 		retval = fw_iso_buffer_init ( &priv->broadcast_rcv_buffer,
- priv->card, IPV4_ISO_PAGE_COUNT, DMA_FROM_DEVICE );
+ priv->card, ipv4_iso_page_count, DMA_FROM_DEVICE );
 		if ( retval < 0 )
-			goto failed_rcv_buffer;
-		for ( u = 0; u < IPV4_ISO_PAGE_COUNT; u++ ) {
+			goto failed_buffer_init;
+		ptrptr = kmalloc ( sizeof(void*)*num_packets, GFP_KERNEL );
+		if ( ! ptrptr ) {
+			retval = -ENOMEM;
+			goto failed_ptrs_alloc;
+		}
+		priv->broadcast_rcv_buffer_ptrs = ptrptr;
+		for ( u = 0; u < ipv4_iso_page_count; u++ ) {
 			void *ptr;
+			unsigned v;
 
 			ptr = kmap ( priv->broadcast_rcv_buffer.pages[u] );
-			priv->broadcast_rcv_buffer_ptrs[u] = ptr;
+			for ( v = 0; v < num_packets / ipv4_iso_page_count; v++ )
+				*ptrptr++ = (void *)((char *)ptr + v * max_receive);
 		}
 		priv->broadcast_rcv_context = context;
 	} else
 		context = priv->broadcast_rcv_context;
 
-	/* num_packets = ( IPV4_ISO_PAGE_COUNT * PAGE_SIZE ) / max_receive; */
-	num_packets = 1;
-	if ( max_receive > PAGE_SIZE )
-		max_receive = PAGE_SIZE;
-	max_receive = PAGE_SIZE;
 	packet.payload_length = max_receive;
 	packet.interrupt = 1;
 	packet.skip = 0;
@@ -1374,64 +1329,29 @@ static int ipv4_broadcast_start ( struct
  &priv->broadcast_rcv_buffer, offset );
 		if ( retval < 0 )
 			goto failed_rcv_queue;
-		/* offset += max_receive; */
-		offset += PAGE_SIZE;
+		offset += max_receive;
 	}
+	priv->num_broadcast_rcv_ptrs = num_packets;
+	priv->rcv_buffer_size = max_receive;
+	priv->broadcast_rcv_next_ptr = 0U;
 	retval = fw_iso_context_start ( context, -1, 0, FW_ISO_CONTEXT_MATCH_ALL_TAGS ); /* ??? sync */
 	if ( retval < 0 )
 		goto failed_rcv_queue;
-#if 0
-	if ( ! priv->broadcast_xmt_context ) {
-		/*
-		 * FIXME: It would be good if we could send broadcast datagrams
-		 * at something other than S100, but juju makes that hard.
-		 * We only know what speed we can broadcast at when we know all
-		 * of the other ipv4-capable nodes on the bus, which is much later
-		 * than this.  And it can change, but we can't change the speed of
-		 * a created ISO context.
-		 */
-		transmit_speed = SCODE_100 /* priv->card->link_speed */;
-		context = fw_iso_context_create ( priv->card,
- FW_ISO_CONTEXT_TRANSMIT, BROADCAST_CHANNEL,
- transmit_speed, 8, ipv4_transmit_broadcast_complete, priv );
-		if (IS_ERR(context)) {
-			retval = PTR_ERR(context);
-			goto failed_xmt;
-		}
-		retval = fw_iso_buffer_init ( &priv->broadcast_xmt_buffer, priv->card, IPV4_ISO_PAGE_COUNT, DMA_TO_DEVICE );
-		if ( retval < 0 )
-			goto failed_xmt_buffer;
-		for ( u = 0; u < IPV4_ISO_PAGE_COUNT; u++ ) {
-			void *ptr;
-
-			ptr = kmap ( priv->broadcast_xmt_buffer.pages[u] );
-			priv->broadcast_xmt_buffer_ptrs[u] = ptr;
-		}
-		priv->broadcast_xmt_context = context;
-		/* since we only xmt at S100 ??? */
-		priv->broadcast_xmt_max_payload = 512 - IPV4_GASP_OVERHEAD - IPV4_UNFRAG_HDR_SIZE;
-		priv->broadcast_xmt_free_page = 0;
-		priv->broadcast_xmt_next_page = 0;
-	}
-#else
+	/* FIXME: adjust this when we know the max receive speeds of all other IP nodes on the bus. */
 	/* since we only xmt at S100 ??? */
-	priv->broadcast_xmt_max_payload = 512 - IPV4_GASP_OVERHEAD - IPV4_UNFRAG_HDR_SIZE;
-#endif
+	priv->broadcast_xmt_max_payload = S100_BUFFER_SIZE - IPV4_GASP_OVERHEAD - IPV4_UNFRAG_HDR_SIZE;
 	priv->broadcast_state = IPV4_BROADCAST_RUNNING;
 	return 0;
 
-#if 0
- failed_xmt_buffer:
- 	fw_iso_context_destroy ( priv->broadcast_xmt_context );
-	priv->broadcast_xmt_context = NULL;
- failed_xmt:
-#endif
  failed_rcv_queue:
+	kfree ( priv->broadcast_rcv_buffer_ptrs );
+	priv->broadcast_rcv_buffer_ptrs = NULL;
+ failed_ptrs_alloc:
 	fw_iso_buffer_destroy ( &priv->broadcast_rcv_buffer, priv->card );
- failed_rcv_buffer:
-	fw_iso_context_destroy ( priv->broadcast_rcv_context );
+ failed_buffer_init:
+	fw_iso_context_destroy ( context );
 	priv->broadcast_rcv_context = NULL;
- failed_fifo:
+ failed_context_create:
 	fw_core_remove_address_handler ( &priv->handler );
  failed_initial:
 	priv->local_fifo = INVALID_FIFO_ADDR;
@@ -1507,7 +1427,7 @@ static int ipv4_tx(struct sk_buff *skb, 
 		tx_type = IPV4_GASP;
 		dest_node = LOCAL_BUS | ALL_NODES;
 		max_payload = priv->broadcast_xmt_max_payload;
-		/* BUG_ON(max_payload < 512 - IPV4_GASP_OVERHEAD); */
+		/* BUG_ON(max_payload < S100_BUFFER_SIZE - IPV4_GASP_OVERHEAD); */
 		datagram_label_ptr = &priv->broadcast_xmt_datagramlabel;
 		ptask->fifo_addr = INVALID_FIFO_ADDR;
 		ptask->generation = 0U;
@@ -1532,7 +1452,7 @@ static int ipv4_tx(struct sk_buff *skb, 
 		generation = node->generation;
 		dest_node = node->nodeid;
 		max_payload = node->max_payload;
-		/* BUG_ON(max_payload < 512 - IPV4_FRAG_HDR_SIZE); */
+		/* BUG_ON(max_payload < S100_BUFFER_SIZE - IPV4_FRAG_HDR_SIZE); */
 
 		datagram_label_ptr = &node->datagram_label;
 		tx_type = IPV4_WRREQ;
@@ -1627,20 +1547,24 @@ static void ipv4_tx_timeout(struct net_d
 }
 
 static int ipv4_change_mtu ( struct net_device *dev, int new_mtu ) {
+#if 0
 	int max_mtu;
 	struct ipv4_priv *priv;
+#endif
 
 	if (new_mtu < 68)
 		return -EINVAL;
 
+#if 0
 	priv = netdev_priv(dev);
-	/* ??? */
+	/* This is not actually true because we can fragment packets at the firewire layer */
 	max_mtu = (1 << (priv->card->max_receive + 1))
 		                - sizeof(struct ipv4_hdr) - IPV4_GASP_OVERHEAD;
 	if (new_mtu > max_mtu) {
 		fw_notify ( "%s: Local node constrains MTU to %d\n", dev->name, max_mtu);
 		return -ERANGE;
 	}
+#endif
 	dev->mtu = new_mtu;
 	return 0;
 }
@@ -1679,27 +1603,9 @@ static void ipv4_init_dev ( struct net_d
 	dev->tx_queue_len	= 1000;
 }
 
-#if 0
-/*
- * Wake the queue up after commonly encountered transmit failure conditions are
- * hopefully over.  Currently only tlabel exhaustion is accounted for.
- */
-static void ipv4_handle_queue(struct work_struct *work) {
-	struct ipv4_priv *priv;
-	struct ipv4_packet_task *ptask, *next;
-
-	priv = container_of(work, struct ipv4_priv, wake);
-	list_for_each_entry_safe(ptask, next, &priv->packet_list, packet_list ) {
-		list_del ( &ptask->packet_list );
-		ipv4_send_packet ( ptask );
-	}
-}
-#endif
-
 static int ipv4_probe ( struct device *dev ) {
 	struct fw_unit * unit;
 	struct fw_device *device;
-	int is_local;
 	unsigned long flags;
 	struct fw_card *card;
 	struct net_device *netdev;
@@ -1713,9 +1619,8 @@ static int ipv4_probe ( struct device *d
 	card = device->card;
 
 	spin_lock_irqsave(&card->lock, flags);
-	is_local = ( device->node_id == card->local_node->node_id );
 	spin_unlock_irqrestore(&card->lock, flags);
-	if ( ! is_local ) {
+	if ( ! device->is_local ) {
 		int added;
 
 		fw_debug ( "Non-local, adding remote node entry\n" );
@@ -1735,9 +1640,6 @@ static int ipv4_probe ( struct device *d
 	spin_lock_init(&priv->lock);
 	priv->broadcast_state = IPV4_BROADCAST_ERROR;
 	priv->broadcast_rcv_context = NULL;
-#if 0
-	priv->broadcast_xmt_context = NULL;
-#endif
 	priv->broadcast_xmt_max_payload = 0;
 	priv->broadcast_xmt_datagramlabel = 0;
 
@@ -1782,8 +1684,6 @@ static int ipv4_probe ( struct device *d
 static int ipv4_remove ( struct device *dev ) {
 	struct fw_unit * unit;
 	struct fw_device *device;
-	int is_local;
-	unsigned long flags;
 	struct fw_card *card;
 	struct net_device *netdev;
 	struct ipv4_priv *priv;
@@ -1796,10 +1696,7 @@ static int ipv4_remove ( struct device *
 	device = fw_device ( unit->device.parent );
 	card = device->card;
 
-	spin_lock_irqsave(&card->lock, flags);
-	is_local = ( device->node_id == card->local_node->node_id );
-	spin_unlock_irqrestore(&card->lock, flags);
-	if ( ! is_local ) {
+	if ( ! device->is_local ) {
 		fw_debug ( "Node %x is non-local, removing remote node entry\n", device->node_id );
 		ipv4_node_delete ( card, device );
 		return 0;
@@ -1819,14 +1716,6 @@ static int ipv4_remove ( struct device *
 			fw_iso_context_destroy ( priv->broadcast_rcv_context );
 			fw_debug ( "rcv stopped\n" );
 		}
-#if 0
-		if ( priv->broadcast_xmt_context ) {
-			fw_iso_context_stop ( priv->broadcast_xmt_context );
-			fw_iso_buffer_destroy ( &priv->broadcast_xmt_buffer, priv->card );
-			fw_iso_context_destroy ( priv->broadcast_xmt_context );
-			fw_debug ( "xmt stopped\n" );
-		}
-#endif
 		list_for_each_entry_safe( ptask, pt_next, &priv->packet_list, packet_list ) {
 			dev_kfree_skb_any ( ptask->skb );
 			kmem_cache_free( ipv4_packet_task_cache, ptask );
@@ -1859,16 +1748,11 @@ static int ipv4_remove ( struct device *
 static void ipv4_update ( struct fw_unit *unit ) {
 	struct fw_device *device;
 	struct fw_card *card;
-	unsigned long flags;
-	bool is_local;
 
 	fw_debug ( "ipv4_update unit %p\n", unit );
 	device = fw_device ( unit->device.parent );
 	card = device->card;
-	spin_lock_irqsave(&card->lock, flags);
-	is_local = ( device->node_id == card->local_node->node_id );
-	spin_unlock_irqrestore(&card->lock, flags);
-	if ( ! is_local ) {
+	if ( ! device->is_local ) {
 		struct ipv4_node *node;
 		u64 guid;
 		struct net_device *netdev;



