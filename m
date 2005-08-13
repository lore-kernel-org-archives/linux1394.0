Message-Id: <200508131025.j7DAPKPq006514@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] [UPDATE 4] ieee1394/sbp2: fix for hot-unplug
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 13 03:26:25 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

4th update: some more paranoia in sbp2scsi_queuecommand

-------------------------------- 8< --------------------------------

When a FireWire CD-ROM or RBC harddisk was detached, the ieee1394
subsystem and probably the scsi subsystem was locked up because
scsi_remove_device() is prone to hang after scsi_block_requests().
sbp2 now no longer blocks requests after a node was detached but
rather completes them with DID_NO_CONNECT.

The same is done if the FireWire host is shutting down. This fixes
"modprobe -r ohci1394" hanging if sbp2 was still connected to
CD-ROMs or RBC disks.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 1317)
+++ sbp2.c	(working copy)
@@ -637,8 +637,12 @@
 	scsi_id = ud->device.driver_data;
 
 	/* Trigger shutdown functions in scsi's highlevel. */
-	if (scsi_id && scsi_id->sdev)
-		scsi_remove_device(scsi_id->sdev);
+	if (scsi_id) {
+		if (scsi_id->scsi_host)
+			scsi_unblock_requests(scsi_id->scsi_host);
+		if (scsi_id->sdev)
+			scsi_remove_device(scsi_id->sdev);
+	}
 
 	sbp2_logout_device(scsi_id);
 	sbp2_remove_device(scsi_id);
@@ -2310,37 +2314,31 @@
 	struct scsi_id_instance_data *scsi_id =
 		(struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
 	struct sbp2scsi_host_info *hi;
+	int result = DID_NO_CONNECT << 16;
 
 	SBP2_DEBUG("sbp2scsi_queuecommand");
 
 	/*
-	 * If scsi_id is null, it means there is no device in this slot,
-	 * so we should return selection timeout.
+	 * There is no device in this slot, node was detached,
+	 * or 1394 host adapter is being removed.
 	 */
-	if (!scsi_id) {
-		SCpnt->result = DID_NO_CONNECT << 16;
-		done (SCpnt);
-		return 0;
-	}
+	if (!scsi_id || !scsi_id->ne || scsi_id->ne->in_limbo ||
+	    !scsi_id->ne->host || scsi_id->ne->host->is_shutdown)
+		goto done;
 
 	hi = scsi_id->hi;
 
 	if (!hi) {
 		SBP2_ERR("sbp2scsi_host_info is NULL - this is bad!");
-		SCpnt->result = DID_NO_CONNECT << 16;
-		done (SCpnt);
-		return(0);
+		goto done;
 	}
 
 	/*
 	 * Until we handle multiple luns, just return selection time-out
 	 * to any IO directed at non-zero LUNs
 	 */
-	if (SCpnt->device->lun) {
-		SCpnt->result = DID_NO_CONNECT << 16;
-		done (SCpnt);
-		return(0);
-	}
+	if (SCpnt->device->lun)
+		goto done;
 
 	/*
 	 * Check for request sense command, and handle it here
@@ -2351,7 +2349,7 @@
 		memcpy(SCpnt->request_buffer, SCpnt->sense_buffer, SCpnt->request_bufflen);
 		memset(SCpnt->sense_buffer, 0, sizeof(SCpnt->sense_buffer));
 		sbp2scsi_complete_command(scsi_id, SBP2_SCSI_STATUS_GOOD, SCpnt, done);
-		return(0);
+		return 0;
 	}
 
 	/*
@@ -2359,9 +2357,8 @@
 	 */
 	if (!hpsb_node_entry_valid(scsi_id->ne)) {
 		SBP2_ERR("Bus reset in progress - rejecting command");
-		SCpnt->result = DID_BUS_BUSY << 16;
-		done (SCpnt);
-		return(0);
+		result = DID_BUS_BUSY << 16;
+		goto done;
 	}
 
 	/*
@@ -2372,8 +2369,12 @@
 		sbp2scsi_complete_command(scsi_id, SBP2_SCSI_STATUS_SELECTION_TIMEOUT,
 					  SCpnt, done);
 	}
+	return 0;
 
-	return(0);
+done:
+	SCpnt->result = result;
+	done(SCpnt);
+	return 0;
 }
 
 /*





