Message-Id: <200508132107.j7DL77Ww031951@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: support for slow links or slow 1394b phys
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 13 14:08:12 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

The patch below adds a trial-and-error probe for devices which are
slower than their initial speed map entry suggests.

Previous discussion:
http://marc.theaimsgroup.com/?t=107781458700006
http://marc.theaimsgroup.com/?t=112126523600002

I decided not to read the link speed from the bus info block or
respectively, to read PHY port speeds from the 1394b PHY port register
map. The rationale is to keep additional code for this less widely used
hardware to a minimum.

Care has been taken to affect previously working hardware only
minimally or not at all. Although I don't have hardware which requires
the patch, I verified it with an S400 device on a S800 adapter with
"if (speedcap[n] == 0x3)" temporarily replaced by "if (1)".

Drawbacks of the chosen approach:
 - The fix is ineffective before nodemgr began to read the ROM of
   affected hardware.
 - The fix is ineffective if ieee1394 is loaded with disable_nodemgr=1.

This patch contains my previously sent patch "skip unnecessary
msleep_interruptible".

-------------------------------- 8< --------------------------------

The core-internal speed map contains too high values for nodes that
have a link speed < PHY speed, or for 1394b PHYs that are less than
S800 capable. The fix adds a probing function to nodemgr's config ROM
fetching routine which tries different speeds if an access problem was
encountered and adjusts the speed map to the maximum working speed.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: trunk/ieee1394_core.c
===================================================================
--- trunk/ieee1394_core.c	(revision 1317)
+++ trunk/ieee1394_core.c	(working copy)
@@ -317,6 +317,11 @@
                         if (sid->port2 == 0x3) cldcnt[n]++;
 
                         speedcap[n] = sid->speed;
+
+                        /* assume IEEE1394_SPEED_MAX for 1394b PHYs,
+                         * nodemgr will correct it for slower PHYs later */
+                        if (speedcap[n] == 0x3)
+                        	speedcap[n] = IEEE1394_SPEED_MAX;
                         n--;
                 }
         }
Index: trunk/nodemgr.c
===================================================================
--- trunk/nodemgr.c	(revision 1317)
+++ trunk/nodemgr.c	(working copy)
@@ -38,6 +38,7 @@
 	struct hpsb_host *host;
 	nodeid_t nodeid;
 	unsigned int generation;
+	u8 verify_speed:1;
 };
 
 
@@ -58,22 +59,71 @@
 }
 
 
+/* Probe and correct the speed map entry for nodes with link speed < PHY speed
+ * and for 1394b nodes with PHY speed < IEEE1394_SPEED_MAX  */
+static int nodemgr_check_speed(int ret, struct nodemgr_csr_info *ci, u64 addr,
+			       quadlet_t *buffer)
+{
+	quadlet_t q;
+	u8 i, *speed, old_speed, good_speed;
+
+	speed = ci->host->speed_map + NODEID_TO_NODE(ci->host->node_id) * 64
+        			    + NODEID_TO_NODE(ci->nodeid);
+	old_speed = *speed;
+	if (old_speed == IEEE1394_SPEED_100) {
+		ci->verify_speed = 0;
+		return ret;
+	}
+	good_speed = IEEE1394_SPEED_MAX + 1;
+
+	/* Try every speed from S100 to old_speed. Otherwise a too low speed
+	 * could be caught if the retry succeeded for some other reason, e.g.
+	 * because the link just finished its initialization.  */
+	for (i = IEEE1394_SPEED_100; i <= old_speed; i++) {
+		*speed = i;
+		ret = hpsb_read(ci->host, ci->nodeid, ci->generation, addr,
+				&q, sizeof(quadlet_t));
+		if (ret)
+			break;
+		*buffer = q;
+		good_speed = i;
+	}
+	if (good_speed <= IEEE1394_SPEED_MAX) {
+		HPSB_DEBUG("Slowing node " NODE_BUS_FMT " down to %s",
+			   NODE_BUS_ARGS(ci->host, ci->nodeid),
+			   hpsb_speedto_str[good_speed]);
+		*speed = good_speed;
+		ci->verify_speed = 0;
+		return 0;
+	}
+	*speed = old_speed;
+	return ret;
+}
+
+
 static int nodemgr_bus_read(struct csr1212_csr *csr, u64 addr, u16 length,
                             void *buffer, void *__ci)
 {
 	struct nodemgr_csr_info *ci = (struct nodemgr_csr_info*)__ci;
-	int i, ret = 0;
+	int i, ret;
 
-	for (i = 0; i < 3; i++) {
+	for (i = 2;; i--) {
 		ret = hpsb_read(ci->host, ci->nodeid, ci->generation, addr,
 				buffer, length);
-		if (!ret)
+		if (!ret) {
+			ci->verify_speed = 0;
 			break;
-
+		}
+		if (!i)
+			break;
+		if (ci->verify_speed && length == sizeof(quadlet_t)) {
+			ret = nodemgr_check_speed(ret, ci, addr, buffer);
+			if (!ret)
+				break;
+		}
 		if (msleep_interruptible(334))
 			return -EINTR;
 	}
-
 	return ret;
 }
 
@@ -1199,6 +1249,7 @@
 	ci->host = host;
 	ci->nodeid = nodeid;
 	ci->generation = generation;
+	ci->verify_speed = 1;
 
 	/* We need to detect when the ConfigROM's generation has changed,
 	 * so we only update the node's info when it needs to be.  */





