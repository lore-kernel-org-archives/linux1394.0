Message-Id: <200507231535.j6NFZOgJ016339@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: [PATCH] sbp2_remove(): let scsi highlevel shut down before SBP-2
 logout
In-Reply-To: <42DAAD7A.50409@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 23 08:37:31 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Fixes a bug that can be triggered by
# echo 1 > /sys/bus/ieee1394/devices/$GUID-$UD/ignore_driver
and probably by "modprobe -r sbp2" too.

sbp2_remove() used to remove the scsi device and host after it logged
out of the SBP-2 unit. But the scsi highlevel may send a few more
commands from its shutdown functions. (Currently, only sd_mod provides
a shutdown function.) Of course these commands fail after SBP-2 logout.
Scsi aborts and resends them several times before giving up.

The patch reactivates the currently unused sdev member in
struct scsi_id_instance_data, points it to the scsi device obtained by
scsi_add_device(), and calls scsi_remove_device() before logout.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: sbp2.c
===================================================================
--- sbp2.c	(revision 1315)
+++ sbp2.c	(working copy)
@@ -636,6 +636,10 @@
 	ud = container_of(dev, struct unit_directory, device);
 	scsi_id = ud->device.driver_data;
 
+	/* Trigger shutdown functions in scsi's highlevel. */
+	if (scsi_id && scsi_id->sdev)
+		scsi_remove_device(scsi_id->sdev);
+
 	sbp2_logout_device(scsi_id);
 	sbp2_remove_device(scsi_id);
 
@@ -943,6 +947,7 @@
 		SBP2_ERR("scsi_add_device failed");
 		return PTR_ERR(sdev);
 	}
+	scsi_id->sdev = sdev;
 	scsi_device_put(sdev);
 
 	return 0;




