Message-Id: <200403281528.i2SFS1La020816@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] enable cycle master
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1080487863=:1860"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 28 07:29:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1080487863=:1860
Content-Type: TEXT/plain; charset=us-ascii

The attached patch is a partial bug fix. The IRM shall enable the
cycle master if no busmanager is present. See IEEE 1394 sections
8.3.2.2.1, 8.4.2.6, and 8.5.2 for more information.

The if (host->node_id != root_node) is purely cosmetic, if (1)
would work as well.

Still TODO: Detect the busmanager correctly. At present, the
Linux stack never becomes aware of a busmanager. (The function
that the attached patch adds is harmless if there is a busmgr
present who is also enabling the cycle master.)

Please review and apply. You may want to apply it also to the
linux-2.4 branch since it is a bug fix, if incomplete.
-- 
Stefan Richter
-=====-=-=-- --== ===--
http://arcgraph.de/sr/

---1463798016-1804289383-1080487863=:1860
Content-Type: TEXT/plain; name="enable_cycle_master.diff"
Content-Disposition: attachment; filename="enable_cycle_master.diff"

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 1193)
+++ nodemgr.c	(working copy)
@@ -1396,14 +1396,21 @@
 	/* If there is no bus manager then we should set the root node's
 	 * force_root bit to promote bus stability per the 1394
 	 * spec. (8.4.2.6) */
+	/* FIXME: This is not how a busmgr is detected! See section 8.5.2. */
 	if (host->busmgr_id == 0xffff && host->node_count > 1)
 	{
 		u16 root_node = host->node_count - 1;
 		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
 
-		if (ne && ne->busopt.cmc)
+		if (ne && ne->busopt.cmc) {
 			hpsb_send_phy_config(host, root_node, -1);
-		else {
+			if (host->node_id != root_node) {
+				/* set state.bus_depend.cmstr */
+				quadlet_t data = cpu_to_be32(0x0010);
+				hpsb_node_write(ne, CSR_REGISTER_BASE + CSR_STATE_SET,
+						&data, 4);
+			}
+		} else {
 			HPSB_DEBUG("The root node is not cycle master capable; "
 				   "selecting a new root node and resetting...");
 

---1463798016-1804289383-1080487863=:1860--



