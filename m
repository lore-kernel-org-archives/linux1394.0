Message-Id: <200511261510.jAQF9mXm010123@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: resume remote ports when starting a host
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 26 07:11:01 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Will Dormann <wdormann@yahoo.com>

ieee1394: resume remote ports when starting a host

After initializing an IEEE 1394 host, broadcast a resume packet.  This makes
remote nodes visible which suspended their ports while the host was down.
Such nodes had to be unplugged and replugged in order to be recognized.

Motorola DCT6200 cable reciever was affected, probably other devices too.
http://marc.theaimsgroup.com/?t=113202715800001
---
 hosts.h   |    1 +
 nodemgr.c |   24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff -uprN -X linux-2.6.14.3/Documentation/dontdiff linux-2.6.14.3/drivers/ieee1394.orig/hosts.h linux-2.6.14.3/drivers/ieee1394/hosts.h
--- linux-2.6.14.3/drivers/ieee1394.orig/hosts.h	2005-11-24 23:10:21.000000000 +0100
+++ linux-2.6.14.3/drivers/ieee1394/hosts.h	2005-11-26 15:13:38.000000000 +0100
@@ -41,6 +41,7 @@ struct hpsb_host {
         /* this nodes state */
         unsigned in_bus_reset:1;
         unsigned is_shutdown:1;
+	unsigned resume_packet_broadcast:1;
 
         /* this nodes' duties on the bus */
         unsigned is_root:1;
diff -uprN -X linux-2.6.14.3/Documentation/dontdiff linux-2.6.14.3/drivers/ieee1394.orig/nodemgr.c linux-2.6.14.3/drivers/ieee1394/nodemgr.c
--- linux-2.6.14.3/drivers/ieee1394.orig/nodemgr.c	2005-11-24 23:10:21.000000000 +0100
+++ linux-2.6.14.3/drivers/ieee1394/nodemgr.c	2005-11-26 15:32:17.000000000 +0100
@@ -1432,6 +1432,30 @@ static int nodemgr_do_irm_duties(struct 
 		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
 		   &bc, sizeof(quadlet_t));
 
+	/* Some devices suspend their ports while being connected to an inactive
+	 * host adapter, i.e. if connected before the low-level driver is
+	 * loaded.  They become visible either when physically unplugged and
+	 * replugged, or when receiving a resume packet.
+	 * XXX What about a suspended device behind a suspended device? */
+	if (!host->resume_packet_broadcast) {
+		int err = 1;
+		struct hpsb_packet *packet = hpsb_make_phypacket(host,
+			0x003c0000 | NODEID_TO_NODE(host->node_id) << 24);
+
+		if (packet) {
+			packet->generation = get_hpsb_generation(host);
+			err = hpsb_send_packet(packet);
+		}
+		if (err)
+			HPSB_ERR("fw-host%d: Failed to broadcast resume packet",
+				 host->id);
+		else {
+			host->resume_packet_broadcast = 1;
+			HPSB_INFO("fw-host%d: Broadcast resume packet",
+				  host->id);
+		}
+	}
+
 	/* If there is no bus manager then we should set the root node's
 	 * force_root bit to promote bus stability per the 1394
 	 * spec. (8.4.2.6) */





