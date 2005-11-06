Message-Id: <200511061823.jA6INVoq018916@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] sbp2: check if fwhost is shutting down
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  6 10:24:08 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

sbp2: check if fwhost is shutting down

This avoids many repeated futile SCSI error recovery attempts after ohci1394
or pcilynx was unloaded.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 sbp2.c |    5 +++--
 1 files changed, 3 insertions(+), 2 deletions(-)

--- linux-2.6.14-git3/drivers/ieee1394+08/sbp2.c	2005-11-06 18:05:31.000000000 +0100
+++ linux-2.6.14-git3/drivers/ieee1394/sbp2.c	2005-11-06 18:59:14.000000000 +0100
@@ -598,11 +598,12 @@ static void sbp2util_mark_command_comple
 }
 
 /*
- * Is scsi_id valid? Is the 1394 node still present?
+ * Is scsi_id valid? Are the 1394 node and its host still present?
  */
 static inline int sbp2util_node_is_available(struct scsi_id_instance_data *scsi_id)
 {
-	return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo;
+	return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo &&
+	       scsi_id->ne->host && !scsi_id->ne->host->is_shutdown;
 }
 
 /*********************************************





