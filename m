From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 2/5] firewire: core: Abandon bm_work() with generation change
Date: Mon, 24 Feb 2014 16:41:52 -0500
Message-Id: <1393278115-4269-3-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

If the BUS_MANAGER LOCK_COMPARE_SWAP transaction succeeded, but upon
re-acquiring the card->lock, the current generation has changed, exit
the current bm_work() as a new bm_work() has already been re-scheduled.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-card.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index e71d4a6..4e365d0 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -386,18 +386,20 @@ static void bm_work(struct work_struct *work)
 
 		switch (rcode) {
 		case RCODE_COMPLETE:
-			bm_id = be32_to_cpu(transaction_data[0]);
-
 			spin_lock_irq(&card->lock);
-			if (generation == card->generation)
-				card->bm_node_id =
-					bm_id == 0x3f ? local_id : 0xffc0 | bm_id;
+			if (generation != card->generation) {
+				spin_unlock_irq(&card->lock);
+				goto out;
+			}
 
+			bm_id = be32_to_cpu(transaction_data[0]);
 			if (bm_id != 0x3f) {
 				/* Somebody else is BM.  Only act as IRM. */
+				card->bm_node_id = 0xffc0 | bm_id;
 				spin_unlock_irq(&card->lock);
 				goto irm_only;
 			}
+			card->bm_node_id = local_id;
 			break;
 
 		case RCODE_SEND_ERROR:
-- 
1.8.1.2




