Message-ID: <4DA2B406.4080305@ladisch.de>
Date: Mon, 11 Apr 2011 09:55:50 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 1/3] firewire: sbp2: use target-specific CDB size
References: <4DA2B3DC.7010104@ladisch.de>
In-Reply-To: <4DA2B3DC.7010104@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The SBP-2 driver would support a CDB size of 16, but this cannot be
blindly declared as the actual supported CDB size because many targets
have a lower limit.

Instead, read the actual maximum CDB size from the unit directory.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/sbp2.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -1030,8 +1030,10 @@ static int sbp2_scan_logical_unit_dir(st
 static int sbp2_scan_unit_dir(struct sbp2_target *tgt, const u32 *directory,
 			      u32 *model, u32 *firmware_revision)
 {
+	struct Scsi_Host *shost =
+		container_of((void *)tgt, struct Scsi_Host, hostdata[0]);
 	struct fw_csr_iterator ci;
-	int key, value;
+	int key, value, orb_size;
 
 	fw_csr_iterator_init(&ci, directory);
 	while (fw_csr_iterator_next(&ci, &key, &value)) {
@@ -1057,6 +1059,10 @@ static int sbp2_scan_unit_dir(struct sbp
 		case SBP2_CSR_UNIT_CHARACTERISTICS:
 			/* the timeout value is stored in 500ms units */
 			tgt->mgt_orb_timeout = (value >> 8 & 0xff) * 500;
+			/* the ORB size is stored in quadlets */
+			orb_size = max((value & 0xff) * 4, 20 + 12);
+			shost->max_cmd_len = min(orb_size - 20,
+						 SBP2_MAX_CDB_SIZE);
 			break;
 
 		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
@@ -1155,8 +1161,6 @@ static int sbp2_probe(struct device *dev
 	if (fw_device_enable_phys_dma(device) < 0)
 		goto fail_shost_put;
 
-	shost->max_cmd_len = SBP2_MAX_CDB_SIZE;
-
 	if (scsi_add_host(shost, &unit->device) < 0)
 		goto fail_shost_put;
 



