From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH] merge with 2.6.10-bk14
Message-ID: <20050111183234.GD17120@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 11 10:33:10 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Merge with 2.6.10-bk14, against r1241.

I will continue to produce these if useful.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

diff -X /usr/src/dontdiff -up trunk-1241/csr.c trunk-1241.test/csr.c
--- trunk-1241/csr.c	2004-06-01 14:57:51.000000000 -0400
+++ trunk-1241.test/csr.c	2005-01-11 13:17:01.000000000 -0500
@@ -201,7 +201,7 @@ static void add_host(struct hpsb_host *h
 				CSR_REGISTER_BASE + CSR_SPEED_MAP,
 				CSR_REGISTER_BASE + CSR_SPEED_MAP_END);
 
-        host->csr.lock = SPIN_LOCK_UNLOCKED;
+        spin_lock_init(&host->csr.lock);
 
         host->csr.state                 = 0;
         host->csr.node_ids              = 0;
diff -X /usr/src/dontdiff -up trunk-1241/eth1394.c trunk-1241.test/eth1394.c
--- trunk-1241/eth1394.c	2004-12-09 16:34:18.000000000 -0500
+++ trunk-1241.test/eth1394.c	2005-01-11 13:22:58.000000000 -0500
@@ -169,7 +169,7 @@ MODULE_LICENSE("GPL");
  * should probably change to a sysctl item or the like if possible.
  */
 static int max_partial_datagrams = 25;
-module_param(max_partial_datagrams, int, 0);
+module_param(max_partial_datagrams, int, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(max_partial_datagrams,
 		 "Maximum number of partially received fragmented datagrams "
 		 "(default = 25).");
diff -X /usr/src/dontdiff -up trunk-1241/pcilynx.c trunk-1241.test/pcilynx.c
--- trunk-1241/pcilynx.c	2004-12-09 16:34:27.000000000 -0500
+++ trunk-1241.test/pcilynx.c	2005-01-11 13:20:04.000000000 -0500
@@ -1546,8 +1546,8 @@ static int __devinit add_card(struct pci
         host->pdev = dev;
         pci_set_drvdata(dev, lynx);
 
-        lynx->lock = SPIN_LOCK_UNLOCKED;
-        lynx->phy_reg_lock = SPIN_LOCK_UNLOCKED;
+	spin_lock_init(&lynx->lock);
+	spin_lock_init(&lynx->phy_reg_lock);
 
 #ifndef CONFIG_IEEE1394_PCILYNX_LOCALRAM
         lynx->pcl_mem = pci_alloc_consistent(dev, LOCALRAM_SIZE,
@@ -1659,11 +1659,11 @@ static int __devinit add_card(struct pci
 	tasklet_init(&lynx->iso_rcv.tq, (void (*)(unsigned long))iso_rcv_bh,
 		     (unsigned long)lynx);
 
-        lynx->iso_rcv.lock = SPIN_LOCK_UNLOCKED;
+        spin_lock_init(&lynx->iso_rcv.lock);
 
-        lynx->async.queue_lock = SPIN_LOCK_UNLOCKED;
+        spin_lock_init(&lynx->async.queue_lock);
         lynx->async.channel = CHANNEL_ASYNC_SEND;
-        lynx->iso_send.queue_lock = SPIN_LOCK_UNLOCKED;
+        spin_lock_init(&lynx->iso_send.queue_lock);
         lynx->iso_send.channel = CHANNEL_ISO_SEND;
 
         PRINT(KERN_INFO, lynx->id, "remapped memory spaces reg 0x%p, rom 0x%p, "
diff -X /usr/src/dontdiff -up trunk-1241/sbp2.c trunk-1241.test/sbp2.c
--- trunk-1241/sbp2.c	2004-12-09 16:34:20.000000000 -0500
+++ trunk-1241.test/sbp2.c	2005-01-11 13:17:07.000000000 -0500
@@ -711,7 +711,7 @@ static struct scsi_id_instance_data *sbp
 	INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_inuse);
 	INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_completed);
 	INIT_LIST_HEAD(&scsi_id->scsi_list);
-	scsi_id->sbp2_command_orb_lock = SPIN_LOCK_UNLOCKED;
+	spin_lock_init(&scsi_id->sbp2_command_orb_lock);
 	scsi_id->sbp2_device_type_and_lun = SBP2_DEVICE_TYPE_LUN_UNINITIALIZED;
 
 	ud->device.driver_data = scsi_id;



