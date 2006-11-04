Date: Sat, 4 Nov 2006 09:55:33 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 16/15] ieee1394: sbp2: wrap two functions into one
In-Reply-To: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
Message-ID: <tkrat.91fd5e3d20c815ad@s5r6.in-berlin.de>
References: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Move the body of a function into its only caller.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/sbp2.c |   30 +++++++-----------------------
 1 files changed, 7 insertions(+), 23 deletions(-)

Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-11-02 22:35:16.000000000 +0100
+++ linux/drivers/ieee1394/sbp2.c	2006-11-04 09:53:16.000000000 +0100
@@ -591,18 +591,14 @@ static struct sbp2_command_info *sbp2uti
 	return cmd;
 }
 
-static void sbp2util_free_command_dma(struct sbp2_command_info *cmd)
+/*
+ * Unmaps the DMAs of a command and moves the command to the completed ORB list.
+ * Must be called with lu->cmd_orb_lock held.
+ */
+static void sbp2util_mark_command_completed(struct sbp2_lu *lu,
+					    struct sbp2_command_info *cmd)
 {
-	struct sbp2_lu *lu = (struct sbp2_lu *)
-			cmd->Current_SCpnt->device->host->hostdata[0];
-	struct hpsb_host *host;
-
-	if (!lu) {
-		SBP2_ERR("%s: lu == NULL", __FUNCTION__);
-		return;
-	}
-
-	host = lu->ud->ne->host;
+	struct hpsb_host *host = lu->ud->ne->host;
 
 	if (cmd->cmd_dma) {
 		if (cmd->dma_type == CMD_DMA_SINGLE)
@@ -615,23 +611,11 @@ static void sbp2util_free_command_dma(st
 		cmd->dma_type = CMD_DMA_NONE;
 		cmd->cmd_dma = 0;
 	}
-
 	if (cmd->sge_buffer) {
 		pci_unmap_sg(host->pdev, cmd->sge_buffer,
 			     cmd->dma_size, cmd->dma_dir);
 		cmd->sge_buffer = NULL;
 	}
-}
-
-/*
- * This function moves a command to the completed orb list.
- * Must be called with lu->cmd_orb_lock held.
- */
-static void sbp2util_mark_command_completed(
-		struct sbp2_lu *lu,
-		struct sbp2_command_info *cmd)
-{
-	sbp2util_free_command_dma(cmd);
 	list_move_tail(&cmd->list, &lu->cmd_orb_completed);
 }
 





