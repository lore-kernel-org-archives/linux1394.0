From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [rfc PATCH] sbp2: prevent unloading of 1394 low-level driver
Message-ID: <tkrat.a99f9acccc81b8ad@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 11 14:45:01 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

sbp2: prevent unloading of 1394 low-level driver

When a new SBP-2 unit is added, sbp2 now takes a reference on the 1394
low-level driver (ohci1394 or pcilynx).  This prevents the 1394 host driver
module from being unloaded, e.g. by an administrative routine cleanup of
unused kernel modules or when another 1394 driver which depends on ohci1394
is unloaded.

The reference is dropped when the SBP-2 unit was disconnected, when sbp2 is
unloaded or detached from the unit, or when addition of the SBP-2 unit failed.

Patch depends on patch "sbp2: remove duplicate code from sbp2_start_device()"
because all error paths in sbp2_alloc_device() and sbp2_start_device() must
now call sbp2_remove_device() to drop the host driver reference.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

--- linux/drivers/ieee1394-18/sbp2.c	2005-12-11 21:44:35.000000000 +0100
+++ linux/drivers/ieee1394/sbp2.c	2005-12-11 23:34:48.000000000 +0100
@@ -759,6 +759,12 @@ static struct scsi_id_instance_data *sbp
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
@@ -1003,6 +1009,9 @@ static void sbp2_remove_device(struct sc
 
 	scsi_id->ud->device.driver_data = NULL;
 
+	if (hi)
+		module_put(hi->host->driver->owner);
+
 	SBP2_DEBUG("SBP-2 device removed, SCSI ID = %d", scsi_id->ud->id);
 
 	kfree(scsi_id);





