Date: Thu, 2 Nov 2006 21:22:59 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 09/15] ieee1394: sbp2: some conditions in queue_command are
	unlikely
In-Reply-To: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
Message-ID: <tkrat.0d6121d8e92953e2@s5r6.in-berlin.de>
References: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/sbp2.c |   10 +++++-----
 1 files changed, 5 insertions(+), 5 deletions(-)

Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-11-01 23:30:27.000000000 +0100
+++ linux/drivers/ieee1394/sbp2.c	2006-11-01 23:30:52.000000000 +0100
@@ -1910,12 +1910,12 @@ static int sbp2scsi_queuecommand(struct 
 	struct sbp2scsi_host_info *hi;
 	int result = DID_NO_CONNECT << 16;
 
-	if (!sbp2util_node_is_available(scsi_id))
+	if (unlikely(!sbp2util_node_is_available(scsi_id)))
 		goto done;
 
 	hi = scsi_id->hi;
 
-	if (!hi) {
+	if (unlikely(!hi)) {
 		SBP2_ERR("sbp2scsi_host_info is NULL - this is bad!");
 		goto done;
 	}
@@ -1923,7 +1923,7 @@ static int sbp2scsi_queuecommand(struct 
 	/* Multiple units are currently represented to the SCSI core as separate
 	 * targets, not as one target with multiple LUs. Therefore return
 	 * selection time-out to any IO directed at non-zero LUNs. */
-	if (SCpnt->device->lun)
+	if (unlikely(SCpnt->device->lun))
 		goto done;
 
 	/* handle the request sense command here (auto-request sense) */
@@ -1934,7 +1934,7 @@ static int sbp2scsi_queuecommand(struct 
 		return 0;
 	}
 
-	if (!hpsb_node_entry_valid(scsi_id->ne)) {
+	if (unlikely(!hpsb_node_entry_valid(scsi_id->ne))) {
 		SBP2_ERR("Bus reset in progress - rejecting command");
 		result = DID_BUS_BUSY << 16;
 		goto done;
@@ -1942,7 +1942,7 @@ static int sbp2scsi_queuecommand(struct 
 
 	/* Bidirectional commands are not yet implemented,
 	 * and unknown transfer direction not handled. */
-	if (SCpnt->sc_data_direction == DMA_BIDIRECTIONAL) {
+	if (unlikely(SCpnt->sc_data_direction == DMA_BIDIRECTIONAL)) {
 		SBP2_ERR("Cannot handle DMA_BIDIRECTIONAL - rejecting command");
 		result = DID_ERROR << 16;
 		goto done;





