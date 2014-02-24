From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 3/5] firewire: core: Hold card->lock for entire topology change
Date: Mon, 24 Feb 2014 16:41:53 -0500
Message-Id: <1393278115-4269-4-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

If bus generation(s) have been skipped, the topology is
torn down then rebuilt. The card->lock is needlessly dropped
and reacquired after the teardown.

Refactor fw_destroy_nodes() into __fw_destroy_nodes() for
callers already holding card->lock. Claim card->lock only
once in fw_core_handle_bus_reset().

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-topology.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 7571d36..31e838d 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -416,15 +416,21 @@ static void report_found_node(struct fw_card *card,
 	card->bm_retries = 0;
 }
 
-void fw_destroy_nodes(struct fw_card *card)
+/* caller must hold card->lock */
+void __fw_destroy_nodes(struct fw_card *card)
 {
-	unsigned long flags;
-
-	spin_lock_irqsave(&card->lock, flags);
 	card->color++;
 	if (card->local_node != NULL)
 		for_each_fw_node(card, card->local_node, report_lost_node);
 	card->local_node = NULL;
+}
+
+void fw_destroy_nodes(struct fw_card *card)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&card->lock, flags);
+	__fw_destroy_nodes(card);
 	spin_unlock_irqrestore(&card->lock, flags);
 }
 
@@ -565,6 +571,8 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
 	struct fw_node *local_node;
 	unsigned long flags;
 
+	spin_lock_irqsave(&card->lock, flags);
+
 	/*
 	 * If the selfID buffer is not the immediate successor of the
 	 * previously processed one, we cannot reliably compare the
@@ -572,12 +580,10 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
 	 */
 	if (!is_next_generation(generation, card->generation) &&
 	    card->local_node != NULL) {
-		fw_destroy_nodes(card);
+		__fw_destroy_nodes(card);
 		card->bm_retries = 0;
 	}
 
-	spin_lock_irqsave(&card->lock, flags);
-
 	card->broadcast_channel_allocated = card->broadcast_channel_auto_allocated;
 	card->node_id = node_id;
 	/*
-- 
1.8.1.2




