From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] sbp2: consolidate workarounds
Message-ID: <tkrat.3875542d0b42efd5@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 22 17:06:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Al Viro <viro@ftp.linux.org.uk>, Jody McIntyre <scjody@modernduck.com>

sbp2: consolidate workarounds

Grand unification of the three types of workarounds we have so far.
Sbp2's parameter force_inquiry_hack can be used to select between
the 36 bytes inquiry length enforcer and the skipping of mode page 8.
The latter workaround is now limited to devices which pretend to be
of TYPE_DISK. The mode page 8 workaround is now backed out again for
Initio bridges since this should be fixed in scsi_lib and sd.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
This patch relies on the presence of patch "sd: fix memory corruption
by sd_read_cache_type". Otherwise, SBP2_BREAKAGE_MODE_SENSE_8 had to
be defined for Initio bridges too to avoid kernel panics. The patch
"sd, scsi_lib: fix recognition of cache type of Initio SBP-2 bridges"
is also recommended to make best use of these bridges.

 drivers/ieee1394/sbp2.c |   94 +++++++++++++++++++++---------------------------
 drivers/ieee1394/sbp2.h |    7 ++-
 2 files changed, 47 insertions(+), 54 deletions(-)

Index: linux-2.6.16-rc4/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.16-rc4.orig/drivers/ieee1394/sbp2.c	2006-02-21 21:03:00.000000000 +0100
+++ linux-2.6.16-rc4/drivers/ieee1394/sbp2.c	2006-02-23 01:26:56.000000000 +0100
@@ -146,7 +146,8 @@ MODULE_PARM_DESC(exclusive_login, "Exclu
  */
 static int force_inquiry_hack;
 module_param(force_inquiry_hack, int, 0644);
-MODULE_PARM_DESC(force_inquiry_hack, "Force SCSI inquiry hack (default = 0)");
+MODULE_PARM_DESC(force_inquiry_hack, "Force SCSI inquiry hack (default = 0, "
+		 "36byte inquiry = 1, don't send mode page 8 = 2, both = 3)");
 
 /*
  * Export information about protocols/devices supported by this driver.
@@ -266,14 +267,16 @@ static struct hpsb_protocol_driver sbp2_
 };
 
 /*
- * List of device firmwares that require the inquiry hack.
+ * List of device firmwares which require workarounds.
  * Yields a few false positives but did not break other devices so far.
  */
-static u32 sbp2_broken_inquiry_list[] = {
-	0x00002800,	/* Stefan Richter <stefanr@s5r6.in-berlin.de> */
-			/* DViCO Momobay CX-1 */
-	0x00000200	/* Andreas Plesch <plesch@fas.harvard.edu> */
-			/* QPS Fire DVDBurner */
+const static u32 sbp2_breakage_list[] = {
+	/* TSB42AA9 */
+	0x00002800, SBP2_BREAKAGE_INQUIRY_36 | SBP2_BREAKAGE_MODE_SENSE_8,
+	/* some Initio bridges */
+	0x00000200, SBP2_BREAKAGE_INQUIRY_36,
+	/* Symbios bridge */
+	0x00a0b800, SBP2_BREAKAGE_128K_MAX_TRANSFER
 };
 
 /**************************************
@@ -1513,12 +1516,8 @@ static void sbp2_parse_unit_directory(st
 		case SBP2_FIRMWARE_REVISION_KEY:
 			/* Firmware revision */
 			firmware_revision = kv->value.immediate;
-			if (force_inquiry_hack)
-				SBP2_INFO("sbp2_firmware_revision = %x",
-					  (unsigned int)firmware_revision);
-			else
-				SBP2_DEBUG("sbp2_firmware_revision = %x",
-					   (unsigned int)firmware_revision);
+			SBP2_DEBUG("sbp2_firmware_revision = %x",
+				   (unsigned int)firmware_revision);
 			break;
 
 		default:
@@ -1526,41 +1525,30 @@ static void sbp2_parse_unit_directory(st
 		}
 	}
 
-	/* This is the start of our broken device checking. We try to hack
-	 * around oddities and known defects.  */
-	workarounds = 0x0;
-
-	/* If the vendor id is 0xa0b8 (Symbios vendor id), then we have a
-	 * bridge with 128KB max transfer size limitation. For sanity, we
-	 * only voice this when the current max_sectors setting
-	 * exceeds the 128k limit. By default, that is not the case.
-	 *
-	 * It would be really nice if we could detect this before the scsi
-	 * host gets initialized. That way we can down-force the
-	 * max_sectors to account for it. That is not currently
-	 * possible.  */
-	if ((firmware_revision & 0xffff00) ==
-			SBP2_128KB_BROKEN_FIRMWARE &&
-			(max_sectors * 512) > (128*1024)) {
-		SBP2_WARN("Node " NODE_BUS_FMT ": Bridge only supports 128KB max transfer size.",
-				NODE_BUS_ARGS(ud->ne->host, ud->ne->nodeid));
-		SBP2_WARN("WARNING: Current max_sectors setting is larger than 128KB (%d sectors)!",
-				max_sectors);
-		workarounds |= SBP2_BREAKAGE_128K_MAX_TRANSFER;
-	}
-
-	/* Check for a blacklisted set of devices that require us to force
-	 * a 36 byte host inquiry. This can be overriden as a module param
-	 * (to force all hosts).  */
-	for (i = 0; i < ARRAY_SIZE(sbp2_broken_inquiry_list); i++) {
-		if ((firmware_revision & 0xffff00) ==
-				sbp2_broken_inquiry_list[i]) {
-			SBP2_WARN("Node " NODE_BUS_FMT ": Using 36byte inquiry workaround",
-					NODE_BUS_ARGS(ud->ne->host, ud->ne->nodeid));
-			workarounds |= SBP2_BREAKAGE_INQUIRY_HACK;
-			break; /* No need to continue. */
+	workarounds  = force_inquiry_hack & 1 ? SBP2_BREAKAGE_INQUIRY_36 : 0;
+	workarounds |= force_inquiry_hack & 2 ? SBP2_BREAKAGE_MODE_SENSE_8 : 0;
+
+	for (i = 0; i < ARRAY_SIZE(sbp2_breakage_list) / 2; i += 2)
+		if ((firmware_revision & 0xffff00) == sbp2_breakage_list[i]) {
+			workarounds |= sbp2_breakage_list[i+1];
+			break;
 		}
-	}
+
+	if (workarounds)
+		SBP2_INFO("Workarounds enabled for node " NODE_BUS_FMT ": "
+			  "0x%x, firmware_revision = 0x%x",
+			  NODE_BUS_ARGS(ud->ne->host, ud->ne->nodeid),
+			  workarounds, firmware_revision);
+
+	/* XXX We would need one SCSI host template for each target to adjust
+	 * max_sectors on the fly. */
+	if (workarounds & SBP2_BREAKAGE_128K_MAX_TRANSFER &&
+	    (max_sectors * 512) > (128 * 1024))
+		SBP2_WARN("Node " NODE_BUS_FMT ": Bridge only supports 128KB "
+			  "max transfer size. WARNING: Current max_sectors "
+			  "setting is larger than 128KB (%d sectors)",
+			  NODE_BUS_ARGS(ud->ne->host, ud->ne->nodeid),
+			  max_sectors);
 
 	/* If this is a logical unit directory entry, process the parent
 	 * to get the values. */
@@ -2452,19 +2440,23 @@ static int sbp2scsi_slave_alloc(struct s
 
 	scsi_id->sdev = sdev;
 
-	if (force_inquiry_hack ||
-	    scsi_id->workarounds & SBP2_BREAKAGE_INQUIRY_HACK) {
+	if (scsi_id->workarounds & SBP2_BREAKAGE_INQUIRY_36)
 		sdev->inquiry_len = 36;
-		sdev->skip_ms_page_8 = 1;
-	}
 	return 0;
 }
 
 static int sbp2scsi_slave_configure(struct scsi_device *sdev)
 {
+	struct scsi_id_instance_data *scsi_id =
+		(struct scsi_id_instance_data *)sdev->host->hostdata[0];
+
 	blk_queue_dma_alignment(sdev->request_queue, (512 - 1));
 	sdev->use_10_for_rw = 1;
 	sdev->use_10_for_ms = 1;
+
+	if (sdev->type == TYPE_DISK &&
+	    scsi_id->workarounds & SBP2_BREAKAGE_MODE_SENSE_8)
+		sdev->skip_ms_page_8 = 1;
 	return 0;
 }
 
Index: linux-2.6.16-rc4/drivers/ieee1394/sbp2.h
===================================================================
--- linux-2.6.16-rc4.orig/drivers/ieee1394/sbp2.h	2006-02-21 21:03:00.000000000 +0100
+++ linux-2.6.16-rc4/drivers/ieee1394/sbp2.h	2006-02-23 01:26:56.000000000 +0100
@@ -268,9 +268,10 @@ struct sbp2_command_info {
 
 };
 
-/* A list of flags for detected oddities and brokeness. */
-#define SBP2_BREAKAGE_128K_MAX_TRANSFER		0x1
-#define SBP2_BREAKAGE_INQUIRY_HACK		0x2
+/* Flags for detected oddities and brokeness */
+#define SBP2_BREAKAGE_128K_MAX_TRANSFER	0x1
+#define SBP2_BREAKAGE_INQUIRY_36	0x2
+#define SBP2_BREAKAGE_MODE_SENSE_8	0x4
 
 struct sbp2scsi_host_info;
 





