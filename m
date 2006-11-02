Date: Thu, 2 Nov 2006 21:24:58 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 12/15] ieee1394: sbp2: remove unused struct members
In-Reply-To: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
Message-ID: <tkrat.3569dab71e65f884@s5r6.in-berlin.de>
References: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/sbp2.c |   23 ++++-------------------
 drivers/ieee1394/sbp2.h |    6 ------
 2 files changed, 4 insertions(+), 25 deletions(-)

Index: linux/drivers/ieee1394/sbp2.h
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.h	2006-11-01 23:31:23.000000000 +0100
+++ linux/drivers/ieee1394/sbp2.h	2006-11-01 23:36:48.000000000 +0100
@@ -295,12 +295,6 @@ struct scsi_id_instance_data {
 	u64 command_block_agent_addr;
 	u32 speed_code;
 	u32 max_payload_size;
-
-	/* Pulled from the device's unit directory */
-	u32 command_set_spec_id;
-	u32 command_set;
-	u32 unit_characteristics;
-	u32 firmware_revision;
 	u16 lun;
 
 	/* Address for the unit to write status blocks to */
Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-11-01 23:36:30.000000000 +0100
+++ linux/drivers/ieee1394/sbp2.c	2006-11-01 23:36:48.000000000 +0100
@@ -1288,16 +1288,13 @@ static void sbp2_parse_unit_directory(st
 	struct csr1212_keyval *kv;
 	struct csr1212_dentry *dentry;
 	u64 management_agent_addr;
-	u32 command_set_spec_id, command_set, unit_characteristics,
-	    firmware_revision;
+	u32 unit_characteristics, firmware_revision;
 	unsigned workarounds;
 	int i;
 
-	management_agent_addr = 0x0;
-	command_set_spec_id = 0x0;
-	command_set = 0x0;
-	unit_characteristics = 0x0;
-	firmware_revision = 0x0;
+	management_agent_addr = 0;
+	unit_characteristics = 0;
+	firmware_revision = 0;
 
 	csr1212_for_each_dir_entry(ud->ne->csr, kv, ud->ud_kv, dentry) {
 		switch (kv->key.id) {
@@ -1312,14 +1309,6 @@ static void sbp2_parse_unit_directory(st
 				    ORB_SET_LUN(kv->value.immediate);
 			break;
 
-		case SBP2_COMMAND_SET_SPEC_ID_KEY:
-			command_set_spec_id = kv->value.immediate;
-			break;
-
-		case SBP2_COMMAND_SET_KEY:
-			command_set = kv->value.immediate;
-			break;
-
 		case SBP2_UNIT_CHARACTERISTICS_KEY:
 			/* FIXME: This is ignored so far.
 			 * See SBP-2 clause 7.4.8. */
@@ -1380,10 +1369,6 @@ static void sbp2_parse_unit_directory(st
 		sbp2_parse_unit_directory(scsi_id, parent_ud);
 	} else {
 		scsi_id->management_agent_addr = management_agent_addr;
-		scsi_id->command_set_spec_id = command_set_spec_id;
-		scsi_id->command_set = command_set;
-		scsi_id->unit_characteristics = unit_characteristics;
-		scsi_id->firmware_revision = firmware_revision;
 		scsi_id->workarounds = workarounds;
 		if (ud->flags & UNIT_DIRECTORY_HAS_LUN)
 			scsi_id->lun = ORB_SET_LUN(ud->lun);





