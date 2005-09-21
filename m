Message-ID: <4331BB7A.6060503@linuxfreak.ca>
From: Patrick McLean <chutzpah@linuxfreak.ca>
MIME-Version: 1.0
Subject: sbp2 fixes for 2.6.14
Content-Type: multipart/mixed;
 boundary="------------050401060806080206040509"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 12:59:33 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------050401060806080206040509
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi, I noticed that there was recently a discussion about 2.6.14 sbp2 
fixes, I picked up this on this mailing list a few weeks ago, and I am 
not sure if it made it into anybody's queue. It fixes some problems 
detecting certain drives (LaCie 1TB drives randomly stop working without 
  it).

--------------050401060806080206040509
Content-Type: text/x-patch;
 name="ieee1394-nodemgr-detect-fix.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="ieee1394-nodemgr-detect-fix.patch"

--- linux-2.6.13-rc6-git13-orig/drivers/ieee1394/nodemgr.c	2005-08-23 12:20:30.000000000 -0400
+++ linux-2.6.13-rc6-git13/drivers/ieee1394/nodemgr.c	2005-08-23 12:24:14.000000000 -0400
@@ -1134,6 +1134,25 @@
 }
 
 
+static int nodemgr_ne_has_pdrv(struct node_entry *ne)
+{
+       struct class_device *cdev;
+       struct unit_directory *ud;
+       int ret = 0;
+
+       down_read(&ne->device.bus->subsys.rwsem);
+       list_for_each_entry(cdev, &nodemgr_ud_class.children, node) {
+               ud = container_of(cdev, struct unit_directory, class_dev);
+               if (ud->ne == ne && ud->device.driver) {
+                       ret = 1;
+                       break;
+               }
+       }
+       up_read(&ne->device.bus->subsys.rwsem);
+       return ret;
+}
+
+
 /*
  * This function updates nodes that were present on the bus before the
  * reset and still are after the reset.  The nodeid and the config rom
@@ -1145,6 +1164,8 @@
 				struct host_info *hi, nodeid_t nodeid,
 				unsigned int generation)
 {
+	u8 businfo_gen = (be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf;
+	
 	if (ne->nodeid != nodeid) {
 		HPSB_DEBUG("Node changed: " NODE_BUS_FMT " -> " NODE_BUS_FMT,
 			   NODE_BUS_ARGS(ne->host, ne->nodeid),
@@ -1152,13 +1173,19 @@
 		ne->nodeid = nodeid;
 	}
 
-	if (ne->busopt.generation != ((be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf)) {
+       /* The node's config ROM generation has changed, or the ROM generation
+        * is zero and we assume that the ROM may have changed if we bound no
+        * protocol driver to the node yet.
+        * XXX: If !businfo_gen, we should better compare last and current csr
+        * before destroying everything here.  */
+       if (ne->busopt.generation != businfo_gen || !nodemgr_ne_has_pdrv(ne)) {
+               HPSB_DEBUG("Redo node " NODE_BUS_FMT,
+                          NODE_BUS_ARGS(ne->host, nodeid));
+
 		kfree(ne->csr->private);
 		csr1212_destroy_csr(ne->csr);
 		ne->csr = csr;
 
-		/* If the node's configrom generation has changed, we
-		 * unregister all the unit directories. */
 		nodemgr_remove_uds(ne);
 
 		nodemgr_update_bus_options(ne);
@@ -1430,9 +1457,12 @@
 	if (host->busmgr_id == 0xffff && host->node_count > 1)
 	{
 		u16 root_node = host->node_count - 1;
-		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
 
-		if (ne && ne->busopt.cmc)
+		if (host->is_cycmst ||
+		    (!hpsb_read(host, LOCAL_BUS | root_node, get_hpsb_generation(host),
+				(CSR_REGISTER_BASE + CSR_CONFIG_ROM + 2 * sizeof(quadlet_t)),
+				&bc, sizeof(quadlet_t)) &&
+		     be32_to_cpu(bc) & 1 << CSR_CMC_SHIFT))
 			hpsb_send_phy_config(host, root_node, -1);
 		else {
 			HPSB_DEBUG("The root node is not cycle master capable; "
@@ -1549,24 +1579,19 @@
 			}
 		}
 
-		if (!nodemgr_check_irm_capability(host, reset_cycles)) {
+		if (!nodemgr_check_irm_capability(host, reset_cycles) ||
+		    !nodemgr_do_irm_duties(host, reset_cycles)) {
 			reset_cycles++;
 			up(&nodemgr_serialize);
 			continue;
 		}
+		reset_cycles = 0;
 
 		/* Scan our nodes to get the bus options and create node
 		 * entries. This does not do the sysfs stuff, since that
 		 * would trigger hotplug callbacks and such, which is a
 		 * bad idea at this point. */
 		nodemgr_node_scan(hi, generation);
-		if (!nodemgr_do_irm_duties(host, reset_cycles)) {
-			reset_cycles++;
-			up(&nodemgr_serialize);
-			continue;
-		}
-
-		reset_cycles = 0;
 
 		/* This actually does the full probe, with sysfs
 		 * registration. */

--------------050401060806080206040509--



