From: Jim Radford <radford@indigita.com>
Subject: [PATCH] sbp2 re-plug support
Message-ID: <20030318093228.GA29593@control2.indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 18 01:33:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Goodwin <jamesg@filanet.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi James,

This patch attempts to support sbp2's notion that logins persist
across unplugs and replugs within a device specified short time (the
reconect_hold).

With this patch I can unplug and replug an sbp2 device many times and
we re-connect gracefully while keeping the scsi state.

After the timeout we drop the scsi state, so when the device is
replugged we re-login.  At which point we should add a new scsi device
but I get the impression that the scsi subsystem doesn't yet allow hot
adds (that don't come through the /proc/scsi/scsi).

Questions/Things to look into:

  o I changed the order of "install the dummy device"
    and "remove the host" that highlevel does on a host removal
    to get rapid removal of ohci1394 to work since sbp2_remove_host
    would like to logout gracefully if possible which it can't do with the 
	dummy driver.  Is this change ok?

  o Currently any scsi command received during disconnect get
    I/O errors, where I'm guessing we should return DID_BUS_BUSY
    so that they just keep getting retried until we are re-plugged or 
    timeout. I'm not sure how to do this.  Suggestions?

Thanks,
-Jim

This patch is for the linux-2.4 branch.

Index: sbp2.h
===================================================================
--- sbp2.h	(revision 845)
+++ sbp2.h	(working copy)
@@ -417,6 +417,18 @@
 };
 
 /*
+ * Information keep per scsi id for pending reconnects
+ */
+struct disconnected_scsi_device {
+    struct list_head list;
+    struct timer_list timer;
+    u64 guid;
+    int generation;
+    struct sbp2scsi_host_info *hi;
+    struct scsi_id_instance_data *scsi_id;
+};
+
+/*
  * Sbp2 host data structure (one per sbp2 host)
  */
 struct sbp2scsi_host_info {
@@ -503,6 +515,15 @@
 static void sbp2_remove_device(struct sbp2scsi_host_info *hi, 
 			       struct scsi_id_instance_data *scsi_id);
 
+/*
+ * extended reconnect support functions
+ */
+static void sbp2_expire(struct disconnected_scsi_device *dd);
+static struct scsi_id_instance_data *sbp2_find_device_pending_reconnect(struct unit_directory *ud);
+static void sbp2_disconnect_devices_pending_reconnect(struct sbp2scsi_host_info *hi);
+static int sbp2_setup_pending_reconnect(struct unit_directory *ud);
+static void sbp2_host_reset(struct hpsb_host *host);
+
 #ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
 static int sbp2_handle_physdma_write(struct hpsb_host *host, int nodeid, int destid, quadlet_t *data,
                                      u64 addr, unsigned int length, u16 flags);
Index: sbp2.c
===================================================================
--- sbp2.c	(revision 845)
+++ sbp2.c	(working copy)
@@ -300,6 +300,7 @@
  *	06/09/02 - Don't force 36-bute SCSI inquiry, but leave in a define for badly behaved devices. (JSG)   
  *	02/04/03 - Fixed a SMP deadlock (don't hold sbp2_command_lock while calling sbp2scsi_complete_command).
  *		   Also save/restore irq flags in sbp2scsi_complete_command  - Sancho Dauskardt <sda@bdit.de>
+ *	03/16/03 - Added support for devices to persist across disconnects - Jim Radford <radford@indigita.com>.
  *
  */
 
@@ -520,18 +521,21 @@
  */
 
 static spinlock_t sbp2_host_info_lock = SPIN_LOCK_UNLOCKED;
+static spinlock_t sbp2_disconnected_device_lock = SPIN_LOCK_UNLOCKED;
 
 static Scsi_Host_Template scsi_driver_template;
 
 static u8 sbp2_speedto_maxrec[] = { 0x7, 0x8, 0x9 };
 
 static LIST_HEAD(sbp2_host_info_list);
+static LIST_HEAD(reconnect_pending_list);
 
 static struct hpsb_highlevel *sbp2_hl_handle = NULL;
 
 static struct hpsb_highlevel_ops sbp2_hl_ops = {
 	.add_host =	sbp2_add_host,
 	.remove_host =	sbp2_remove_host,
+	.host_reset =  sbp2_host_reset,
 };
 
 static struct hpsb_address_ops sbp2_ops = {
@@ -1089,15 +1095,147 @@
 }
 
-static int sbp2_probe(struct unit_directory *ud)
+/*
+ * sbp2 logins can survive a disconnect.  Remove the device only after
+ * the device specified timeout has expired.
+ */
+static void sbp2_expire(struct disconnected_scsi_device *dd)
 {
-	struct sbp2scsi_host_info *hi;
+	SBP2_DEBUG("sbp2_expire");
 
-	SBP2_DEBUG("sbp2_probe");
-	hi = sbp2_find_host_info(ud->ne->host);
+	list_del(&dd->list);
+	sbp2_remove_device(dd->hi, dd->scsi_id);
+	kfree(dd);
+}
 
-	return sbp2_start_device(hi, ud);
+/*
+ * Try and match given new device with a previously disconnected but
+ * not timed out (from our perspective not the device's) device and
+ * return it.
+ */ 
+static struct scsi_id_instance_data *sbp2_find_device_pending_reconnect(struct unit_directory *ud)
+{
+	struct list_head *pos, *tmp;
+	SBP2_DEBUG("sbp2_find_device_pending_reconnect: looking for GUID[%016Lx] generation[%d]",ud->ne->guid,ud->ne->busopt.generation);
+	spin_lock_bh(&sbp2_disconnected_device_lock);
+	list_for_each_safe(pos, tmp, &reconnect_pending_list) {
+		struct disconnected_scsi_device *dd = list_entry(pos,struct disconnected_scsi_device, list);
+		/* This test could be made more robust, say a node had two ud's, which one would we get? */ 
+		SBP2_DEBUG("sbp2_find_device_pending_reconnect: considering GUID[%016Lx] generation[%d]",dd->guid,dd->generation);
+		if (dd->guid == ud->ne->guid && dd->generation == ud->ne->busopt.generation) {
+			if(del_timer(&dd->timer)) {
+				struct scsi_id_instance_data *scsi_id = dd->scsi_id;
+				list_del(&dd->list);
+				spin_unlock_bh(&sbp2_disconnected_device_lock);
+				ud->driver_data = scsi_id;
+				scsi_id->ne = ud->ne;
+				scsi_id->ud = ud;
+				kfree(dd);
+				SBP2_DEBUG("sbp2_find_device_pending_reconnect: found %p",scsi_id);
+				return scsi_id;
+			}
+		}
+	}
+	spin_unlock_bh(&sbp2_disconnected_device_lock);
+	return NULL;
 }
 
+/*
+ * When a host is removed we hasten the expiry process
+ */
+static void sbp2_disconnect_devices_pending_reconnect(struct sbp2scsi_host_info *hi)
+{
+	struct list_head *pos, *tmp;
+	SBP2_DEBUG("sbp2_disconnect_devices_pending_reconnect");
+
+	spin_lock_bh(&sbp2_disconnected_device_lock);
+	list_for_each_safe(pos, tmp, &reconnect_pending_list) {
+		struct disconnected_scsi_device *dd = list_entry(pos, struct disconnected_scsi_device, list);
+		if (dd->hi == hi) {
+			del_timer(&dd->timer);
+			sbp2_expire(dd);
+		}
+	}
+	spin_unlock_bh(&sbp2_disconnected_device_lock);
+}
+
+/*
+ * When we get a bus_reset we need to reset the reconnect_hold timeout
+ */
+void sbp2_reset_reconnect_timeout(struct sbp2scsi_host_info *hi)
+{
+	struct list_head *pos, *tmp;
+	SBP2_DEBUG("sbp2_reset_reconnect_timeout");
+
+	spin_lock_bh(&sbp2_disconnected_device_lock);
+	list_for_each_safe(pos, tmp, &reconnect_pending_list) {
+		struct disconnected_scsi_device *dd = list_entry(pos, struct disconnected_scsi_device, list);
+		if (dd->hi == hi)
+			mod_timer(&dd->timer, jiffies + (dd->scsi_id->login_response->reconnect_hold+1) * HZ + HZ);
+	}
+	spin_unlock_bh(&sbp2_disconnected_device_lock);
+}
+
+
+/*
+ * Since sbp2 devices can survive a disconnect, instead of immediately
+ * disconnecting we save all the scsi state and enough 1394 invariants
+ * to find our device again and postpone the disconnect until the
+ * device specified timeout expires.
+ *
+ * We need to lock the scsi device from trying to execute commands
+ * while we are disconnected, but I don't know how to do that yet.
+ * FIXME
+ */
+static int sbp2_setup_pending_reconnect(struct unit_directory *ud)
+{
+    
+	struct disconnected_scsi_device *dd = kmalloc(sizeof(struct disconnected_scsi_device),
+						      GFP_KERNEL);
+	SBP2_DEBUG("sbp2_setup_pending_reconnect");
+	if(dd == NULL)
+		return -ENOMEM;
+
+	dd->scsi_id = ud->driver_data;
+	dd->scsi_id->ne = NULL;
+	dd->generation = ud->ne->busopt.generation;
+	dd->guid = ud->ne->guid;
+	dd->hi = sbp2_find_host_info(ud->ne->host);
+
+	/* The spec allows the device an extra second to actually log us
+	 * out past the reconnect_hold+1 time and it's better for us to
+	 * reconnect to a logged out device (since we will retry with a
+	 * plain login) as opposed to a not yet logged out device (since
+	 * we just fail and then ignore the device), so we include the
+	 * extra second. */
+	init_timer(&dd->timer);
+	dd->timer.expires = jiffies + (dd->scsi_id->login_response->reconnect_hold+1) * HZ + HZ;
+	dd->timer.data = (unsigned long)dd;
+	dd->timer.function = (void *)sbp2_expire;
+     
+	spin_lock_bh(&sbp2_disconnected_device_lock);
+	add_timer(&dd->timer);
+	list_add(&dd->list,&reconnect_pending_list);
+	spin_unlock_bh(&sbp2_disconnected_device_lock);
+    
+	printk(KERN_ERR "Jim: sleeping for %d seconds (current jiffies %ld)\n",(dd->scsi_id->login_response->reconnect_hold+1),jiffies);
+
+	return 0;
+}
+
+static int sbp2_probe(struct unit_directory *ud)
+{
+	/* Is this is a device that we are already logged into
+	 * and just disappeared for less than the reconnect_hold time? */
+	struct scsi_id_instance_data *scsi_id;
+	SBP2_DEBUG("sbp2_probe");
+	scsi_id = sbp2_find_device_pending_reconnect(ud);
+	if (scsi_id) {
+		sbp2_update(ud);
+		return 0;
+	} else
+		return sbp2_start_device(sbp2_find_host_info(ud->ne->host), ud);
+}
+
 static void sbp2_disconnect(struct unit_directory *ud)
 {
 	struct sbp2scsi_host_info *hi;
@@ -1107,8 +1245,13 @@
 	hi = sbp2_find_host_info(ud->ne->host);
 
 	if (hi != NULL) {
-		sbp2_logout_device(hi, scsi_id);
- 		sbp2_remove_device(hi, scsi_id);
+		/* If logout succeeds then we are doing a clean shutdown. */
+		if(!sbp2_logout_device(hi, scsi_id))
+			sbp2_remove_device(hi, scsi_id);
+		/* If logout fails we were probably unplugged,
+		   so prepare for a possible reconnect. */ 
+		else if (sbp2_setup_pending_reconnect(ud))
+			sbp2_remove_device(hi, scsi_id);
 	}
 }
 
@@ -1241,6 +1384,11 @@
 	return NULL;
 }
 
+static void sbp2_host_reset(struct hpsb_host *host)
+{
+	sbp2_reset_reconnect_timeout(sbp2_find_host_info(host));
+}
+
 /*
  * This function is called when a host is removed.
  */
@@ -1255,13 +1403,13 @@
 
 	hi = sbp2_find_host_info(host);
 	if (hi != NULL) {
+		sbp2_disconnect_devices_pending_reconnect(hi);
 		sbp2util_remove_request_packet_pool(hi);
 		list_del(&hi->list);
 		kfree(hi);
 	}
 	else
 		SBP2_ERR("attempt to remove unknown host %p", host);
-
 	spin_unlock_irqrestore(&sbp2_host_info_lock, flags);
 }
 
@@ -1642,8 +1790,8 @@
 	if (STATUS_GET_RESP(scsi_id->status_block.ORB_offset_hi_misc) ||
 	    STATUS_GET_DEAD_BIT(scsi_id->status_block.ORB_offset_hi_misc) ||
 	    STATUS_GET_SBP_STATUS(scsi_id->status_block.ORB_offset_hi_misc)) {
-
-		SBP2_ERR("Error logging into SBP-2 device - login failed");
+		SBP2_ERR("Error logging into SBP-2 device - login failed (%d)",
+			 STATUS_GET_SBP_STATUS(scsi_id->status_block.ORB_offset_hi_misc));
 		return(-EIO);
 	}
 
@@ -1666,6 +1814,8 @@
 	scsi_id->sbp2_command_block_agent_addr |= ((u64)scsi_id->login_response->command_block_agent_lo);
 	scsi_id->sbp2_command_block_agent_addr &= 0x0000ffffffffffffULL;
 
+	SBP2_INFO("Login reeconnect_timeout %d secs.", scsi_id->login_response->reconnect_hold+1);
+    
 	SBP2_INFO("Logged into SBP-2 device");
 
 	return(0);
@@ -1679,6 +1829,7 @@
 static int sbp2_logout_device(struct sbp2scsi_host_info *hi, struct scsi_id_instance_data *scsi_id) 
 {
 	quadlet_t data[2];
+    int ret;
 
 	SBP2_DEBUG("sbp2_logout_device");
 
@@ -1719,15 +1868,43 @@
 
 	atomic_set(&scsi_id->sbp2_login_complete, 0);
 
-	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	SBP2_DEBUG("sbp2_logout_device: prepared to write");
+	if((ret = hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8))) {
+		printk("hpsb_node_write returned %d, maybe generation changed. Can't logout.\n",ret);
+		return ret;
+	}
+	SBP2_DEBUG("sbp2_logout_device: written");
 
-	/* Wait for device to logout...1 second. */
-	sbp2util_down_timeout(&scsi_id->sbp2_login_complete, HZ);
+	/*
+	 * Wait for device to logout...1 second.
+	 */
+	if (sbp2util_down_timeout(&scsi_id->sbp2_login_complete, HZ)) {
+		SBP2_ERR("Error logging out of SBP-2 device - login timed-out");
+		return(-EIO);
+	}
 
+	/*
+	 * Sanity. Make sure status returned matches logout orb.
+	 */
+	if (scsi_id->status_block.ORB_offset_lo != scsi_id->logout_orb_dma) {
+		SBP2_ERR("Error logging into SBP-2 device - logout timed-out");
+		return(-EIO);
+	}
+
+	/*
+	 * Check status
+	 */
+	if (STATUS_GET_RESP(scsi_id->status_block.ORB_offset_hi_misc) ||
+	    STATUS_GET_DEAD_BIT(scsi_id->status_block.ORB_offset_hi_misc) ||
+	    STATUS_GET_SBP_STATUS(scsi_id->status_block.ORB_offset_hi_misc)) {
+
+		SBP2_ERR("Error logging out of SBP-2 device - logout failed (%d)",STATUS_GET_SBP_STATUS(scsi_id->status_block.ORB_offset_hi_misc));
+		return(-EIO);
+	}
+
 	SBP2_INFO("Logged out of SBP-2 device");
 
 	return(0);
-
 }
 
 /*
Index: hosts.c
===================================================================
--- hosts.c	(revision 845)
+++ hosts.c	(working copy)
@@ -162,9 +162,9 @@
 {
         unsigned long flags;
 
+        highlevel_remove_host(host);
         host->is_shutdown = 1;
         host->driver = &dummy_driver;
-        highlevel_remove_host(host);
 
         spin_lock_irqsave(&hosts_lock, flags);
         list_del(&host->host_list);



