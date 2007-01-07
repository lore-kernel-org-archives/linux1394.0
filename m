Date: Sun, 7 Jan 2007 21:49:27 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: restore config rom when resuming
Message-ID: <tkrat.2c49f5e89f148477@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After PM suspend + resume, the local configuration ROM was not restored.
This prevented remote nodes to recognize the machine after it resumed.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

This fixes http://bugzilla.kernel.org/show_bug.cgi?id=7072 as far as I
could test:
  - gscanbus on a remote node is now able to fetch the config ROM of the
    resuming node.
  - sbp2 on the resuming node is now able to login back into a FireWire
    disk which stayed connected (and powered) during the suspend cycle.
    The SCSI device is the same as before suspend.
I did not test eth1394 or any other application yet.


 drivers/ieee1394/hosts.c         |   13 ++++++++-----
 drivers/ieee1394/hosts.h         |    3 ++-
 drivers/ieee1394/ieee1394_core.c |    1 +
 drivers/ieee1394/ohci1394.c      |    4 +---
 4 files changed, 12 insertions(+), 9 deletions(-)

Index: linux/drivers/ieee1394/hosts.c
===================================================================
--- linux.orig/drivers/ieee1394/hosts.c	2007-01-07 20:36:09.000000000 +0100
+++ linux/drivers/ieee1394/hosts.c	2007-01-07 21:06:30.000000000 +0100
@@ -190,14 +190,19 @@ int hpsb_add_host(struct hpsb_host *host
 {
 	if (hpsb_default_host_entry(host))
 		return -ENOMEM;
-
 	hpsb_add_extra_config_roms(host);
-
 	highlevel_add_host(host);
-
 	return 0;
 }
 
+void hpsb_resume_host(struct hpsb_host *host)
+{
+	if (host->driver->set_hw_config_rom)
+		host->driver->set_hw_config_rom(host,
+						host->csr.rom->bus_info_data);
+	host->driver->devctl(host, RESET_BUS, SHORT_RESET);
+}
+
 void hpsb_remove_host(struct hpsb_host *host)
 {
 	host->is_shutdown = 1;
@@ -206,9 +211,7 @@ void hpsb_remove_host(struct hpsb_host *
 	flush_scheduled_work();
 
 	host->driver = &dummy_driver;
-
 	highlevel_remove_host(host);
-
 	hpsb_remove_extra_config_roms(host);
 
 	class_device_unregister(&host->class_dev);
Index: linux/drivers/ieee1394/hosts.h
===================================================================
--- linux.orig/drivers/ieee1394/hosts.h	2007-01-07 20:36:09.000000000 +0100
+++ linux/drivers/ieee1394/hosts.h	2007-01-07 21:06:45.000000000 +0100
@@ -200,7 +200,8 @@ struct hpsb_host_driver {
 struct hpsb_host *hpsb_alloc_host(struct hpsb_host_driver *drv, size_t extra,
 				  struct device *dev);
 int hpsb_add_host(struct hpsb_host *host);
-void hpsb_remove_host(struct hpsb_host *h);
+void hpsb_resume_host(struct hpsb_host *host);
+void hpsb_remove_host(struct hpsb_host *host);
 
 /* Updates the configuration rom image of a host.  rom_version must be the
  * current version, otherwise it will fail with return value -1. If this
Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c	2007-01-07 20:36:09.000000000 +0100
+++ linux/drivers/ieee1394/ieee1394_core.c	2007-01-07 20:38:29.000000000 +0100
@@ -1178,6 +1178,7 @@ module_exit(ieee1394_cleanup);
 /** hosts.c **/
 EXPORT_SYMBOL(hpsb_alloc_host);
 EXPORT_SYMBOL(hpsb_add_host);
+EXPORT_SYMBOL(hpsb_resume_host);
 EXPORT_SYMBOL(hpsb_remove_host);
 EXPORT_SYMBOL(hpsb_update_config_rom_image);
 
Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c	2007-01-07 20:36:09.000000000 +0100
+++ linux/drivers/ieee1394/ohci1394.c	2007-01-07 21:07:00.000000000 +0100
@@ -3536,9 +3536,6 @@ static int ohci1394_pci_suspend(struct p
 	int err;
 	struct ti_ohci *ohci = pci_get_drvdata(pdev);
 
-	printk(KERN_INFO "%s does not fully support suspend and resume yet\n",
-	       OHCI1394_DRIVER_NAME);
-
 	if (!ohci) {
 		printk(KERN_ERR "%s: tried to suspend nonexisting host\n",
 		       OHCI1394_DRIVER_NAME);
@@ -3625,6 +3622,7 @@ static int ohci1394_pci_resume(struct pc
 	mdelay(50);
 	ohci_initialize(ohci);
 
+	hpsb_resume_host(ohci->host);
 	return 0;
 }
 #endif /* CONFIG_PM */

-- 
Stefan Richter
-=====-=-=== ---= --===
http://arcgraph.de/sr/




