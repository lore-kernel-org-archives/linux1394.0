From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH resend] sbp2: prevent unloading of 1394 low-level driver
Message-ID: <tkrat.8254cf02dc44df5e@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 29 09:10:04 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

sbp2: prevent unloading of 1394 low-level driver

When a new SBP-2 unit is added, sbp2 now takes a reference on the 1394
low-level driver (ohci1394 or pcilynx).  This prevents the 1394 host driver
module from being unloaded, e.g. by an administrative routine cleanup of
unused kernel modules or when another 1394 driver which depends on ohci1394
is unloaded.

The reference is dropped when the SBP-2 unit was disconnected, when sbp2 is
unloaded or detached from the unit, or when addition of the SBP-2 unit failed.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
(first posted on December 11)

Index: linux-2.6.16-rc1/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.16-rc1.orig/drivers/ieee1394/sbp2.c	2006-01-17 08:44:47.000000000 +0100
+++ linux-2.6.16-rc1/drivers/ieee1394/sbp2.c	2006-01-27 18:54:35.000000000 +0100
@@ -755,6 +755,12 @@ static struct scsi_id_instance_data *sbp
 #endif
 	}
 
+	/* Prevent unloading of the 1394 host */
+	if (!try_module_get(hi->host->driver->owner)) {
+		SBP2_ERR("failed to get a reference on 1394 host driver");
+		goto failed_alloc;
+	}
+
 	scsi_id->hi = hi;
 
 	list_add_tail(&scsi_id->scsi_list, &hi->scsi_ids);
@@ -999,6 +1005,9 @@ static void sbp2_remove_device(struct sc
 
 	scsi_id->ud->device.driver_data = NULL;
 
+	if (hi)
+		module_put(hi->host->driver->owner);
+
 	SBP2_DEBUG("SBP-2 device removed, SCSI ID = %d", scsi_id->ud->id);
 
 	kfree(scsi_id);





