Date: Thu, 25 Jan 2007 01:51:54 -0500
From: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@redhat.com>
Subject: [PATCH 12/13] Make sure we always set the root hold-off but when we
	issue a bus reset.
Message-ID: <20070125065154.GL2840@dinky.bitplanet.net>
Mime-Version: 1.0
Sender: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@dinky.bitplanet.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Signed-off-by: Kristian Høgsberg <krh@redhat.com>
---
 drivers/firewire/fw-card.c |    9 +++++----
 1 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/fw-card.c b/drivers/firewire/fw-card.c
index e41d0fc..f9c36ab 100644
--- a/drivers/firewire/fw-card.c
+++ b/drivers/firewire/fw-card.c
@@ -220,7 +220,7 @@ fw_card_bm_work(struct work_struct *work)
 	struct fw_device *root;
 	struct bm_data bmd;
 	unsigned long flags;
-	int new_root_id, irm_id, gap_count, generation, grace;
+	int root_node_id, new_root_id, irm_id, gap_count, generation, grace;
 
 	spin_lock_irqsave(&card->lock, flags);
 
@@ -295,6 +295,7 @@ fw_card_bm_work(struct work_struct *work)
 	 * optimization. */
 	card->bm_generation = generation;
 	root = card->root_node->data;
+	root_node_id = card->root_node->node_id;
 
 	if (root == NULL)
 		/* Either link_on is false, or we failed to read the
@@ -311,7 +312,7 @@ fw_card_bm_work(struct work_struct *work)
 		 * STATE_CLEAR register of this node, as described in
 		 * 1394-1995, 8.4.2.6.  Also, send out a force root
 		 * packet for this node. */
-		new_root_id = -1;
+		new_root_id = root_node_id;
 	else
 		/* Current root has an active link layer and we
 		 * successfully read the config rom, but it's not
@@ -328,11 +329,11 @@ fw_card_bm_work(struct work_struct *work)
 		gap_count = -1;
 
 	if (card->bm_retries++ > 5)
-		new_root_id = -1;
+		new_root_id = root_node_id;
 
 	spin_unlock_irqrestore(&card->lock, flags);
 
-	if (new_root_id > 0 || gap_count > 0) {
+	if (new_root_id != root_node_id || gap_count > 0) {
 		fw_notify("phy config: card %d, new root=%d, gap_count=%d\n",
 			  card->index, new_root_id, gap_count);
 		fw_send_phy_config(card, new_root_id, generation, gap_count);
-- 
1.4.4.2




