Message-ID: <41CB45BA.9060403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [SVN-Commits] rev 1238 - trunk
Content-Type: multipart/mixed;
 boundary="------------070308050506030201000909"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 23 14:24:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------070308050506030201000909
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

> Removes many unnecessary EXPORT_SYMBOL's.

"hpsb_send_phy_config" does not need to be exported as well. Selecting a 
new root or setting the gap count is only useful to BM/IRM code, in 
other words, nodemgr.

Furthermore I attached a patch that not only removes the export, but also
  - moves the function to nodemgr.c,
  - renames it and defines it static,
  - removes the currently unused gapcount parameter and respective code.
Please ignore this second patch if you find it ugly.
-- 
Stefan Richter
-=====-=-=-- ==-- =-===
http://arcgraph.de/sr/





--------------070308050506030201000909
Content-Type: text/x-patch;
 name="exportsymbol_cleanup.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="exportsymbol_cleanup.diff"

Index: trunk/ieee1394_core.c
===================================================================
--- trunk/ieee1394_core.c	(revision 1240)
+++ trunk/ieee1394_core.c	(working copy)
@@ -1209,7 +1209,6 @@
 EXPORT_SYMBOL(hpsb_set_packet_complete_task);
 EXPORT_SYMBOL(hpsb_alloc_packet);
 EXPORT_SYMBOL(hpsb_free_packet);
-EXPORT_SYMBOL(hpsb_send_phy_config);
 EXPORT_SYMBOL(hpsb_send_packet);
 EXPORT_SYMBOL(hpsb_send_packet_and_wait);
 EXPORT_SYMBOL(hpsb_reset_bus);

--------------070308050506030201000909
Content-Type: text/x-patch;
 name="sendphypacket_cleanup.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="sendphypacket_cleanup.diff"

Index: trunk/ieee1394_core.c
===================================================================
--- trunk/ieee1394_core.c	(revision 1240)
+++ trunk/ieee1394_core.c	(working copy)
@@ -436,54 +436,6 @@
 }
 
 /**
- * hpsb_send_phy_config - transmit a PHY configuration packet on the bus
- * @host: host that PHY config packet gets sent through
- * @rootid: root whose force_root bit should get set (-1 = don't set force_root)
- * @gapcnt: gap count value to set (-1 = don't set gap count)
- *
- * This function sends a PHY config packet on the bus through the specified host.
- *
- * Return value: 0 for success or error number otherwise.
- */
-int hpsb_send_phy_config(struct hpsb_host *host, int rootid, int gapcnt)
-{
-	struct hpsb_packet *packet;
-	int retval = 0;
-
-	if (rootid >= ALL_NODES || rootid < -1 || gapcnt > 0x3f || gapcnt < -1 ||
-	   (rootid == -1 && gapcnt == -1)) {
-		HPSB_DEBUG("Invalid Parameter: rootid = %d   gapcnt = %d",
-			   rootid, gapcnt);
-		return -EINVAL;
-	}
-
-	packet = hpsb_alloc_packet(0);
-	if (!packet)
-		return -ENOMEM;
-
-	packet->host = host;
-	packet->header_size = 8;
-	packet->data_size = 0;
-	packet->expect_response = 0;
-	packet->no_waiter = 0;
-	packet->type = hpsb_raw;
-	packet->header[0] = 0;
-	if (rootid != -1)
-		packet->header[0] |= rootid << 24 | 1 << 23;
-	if (gapcnt != -1)
-		packet->header[0] |= gapcnt << 16 | 1 << 22;
-
-	packet->header[1] = ~packet->header[0];
-
-	packet->generation = get_hpsb_generation(host);
-
-	retval = hpsb_send_packet_and_wait(packet);
-	hpsb_free_packet(packet);
-
-	return retval;
-}
-
-/**
  * hpsb_send_packet - transmit a packet on the bus
  * @packet: packet to send
  *
@@ -1209,7 +1161,6 @@
 EXPORT_SYMBOL(hpsb_set_packet_complete_task);
 EXPORT_SYMBOL(hpsb_alloc_packet);
 EXPORT_SYMBOL(hpsb_free_packet);
-EXPORT_SYMBOL(hpsb_send_phy_config);
 EXPORT_SYMBOL(hpsb_send_packet);
 EXPORT_SYMBOL(hpsb_send_packet_and_wait);
 EXPORT_SYMBOL(hpsb_reset_bus);
Index: trunk/ieee1394_core.h
===================================================================
--- trunk/ieee1394_core.h	(revision 1240)
+++ trunk/ieee1394_core.h	(working copy)
@@ -106,12 +106,6 @@
 }
 
 /*
- * Send a PHY configuration packet, return 0 on success, negative
- * errno on failure.
- */
-int hpsb_send_phy_config(struct hpsb_host *host, int rootid, int gapcnt);
-
-/*
  * Queue packet for transmitting, return 0 on success, negative errno
  * on failure.
  */
Index: trunk/nodemgr.c
===================================================================
--- trunk/nodemgr.c	(revision 1240)
+++ trunk/nodemgr.c	(working copy)
@@ -1386,6 +1386,37 @@
 	return;
 }
 
+/* transmit a PHY configuration packet with R bit */
+static int nodemgr_select_new_root(struct hpsb_host *host, int rootid)
+{
+	struct hpsb_packet *packet;
+	int retval = 0;
+
+	if (rootid >= ALL_NODES || rootid < 0) {
+		HPSB_DEBUG("Invalid root ID = %d", rootid);
+		return -EINVAL;
+	}
+
+	packet = hpsb_alloc_packet(0);
+	if (!packet)
+		return -ENOMEM;
+
+	packet->host = host;
+	packet->header_size = 8;
+	packet->data_size = 0;
+	packet->expect_response = 0;
+	packet->no_waiter = 0;
+	packet->type = hpsb_raw;
+	packet->header[0] = rootid << 24 | 1 << 23;
+	packet->header[1] = ~packet->header[0];
+	packet->generation = get_hpsb_generation(host);
+
+	retval = hpsb_send_packet_and_wait(packet);
+	hpsb_free_packet(packet);
+
+	return retval;
+}
+
 /* Because we are a 1394a-2000 compliant IRM, we need to inform all the other
  * nodes of the broadcast channel.  (Really we're only setting the validity
  * bit). Other IRM responsibilities go in here as well. */
@@ -1414,7 +1445,7 @@
 		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
 
 		if (ne && ne->busopt.cmc)
-			hpsb_send_phy_config(host, root_node, -1);
+			nodemgr_select_new_root(host, root_node);
 		else {
 			HPSB_DEBUG("The root node is not cycle master capable; "
 				   "selecting a new root node and resetting...");
@@ -1425,7 +1456,7 @@
 				return 1;
 			}
 
-			hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
+			nodemgr_select_new_root(host, NODEID_TO_NODE(host->node_id));
 			hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 
 			return 0;
@@ -1462,7 +1493,7 @@
 			return 1;
 		}
 
-		hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
+		nodemgr_select_new_root(host, NODEID_TO_NODE(host->node_id));
 		hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 
 		return 0;
@@ -1680,6 +1711,8 @@
 	return;
 }
 
+
+
 static struct hpsb_highlevel nodemgr_highlevel = {
 	.name =		"Node manager",
 	.add_host =	nodemgr_add_host,

--------------070308050506030201000909--



