From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 1/3] firewire: core: Refactor BUS_MANAGER_ID txn result
	handling
Date: Tue, 18 Feb 2014 08:19:44 -0500
Message-Id: <1392729586-5021-2-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
References: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

In bm_work(), refactor the result handling of the BUS_MANAGER_ID
LOCK_COMPARE_SWAP transaction; switch by rcode. Functionally
equivalent.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-card.c | 72 +++++++++++++++++++++++---------------------
 1 file changed, 37 insertions(+), 35 deletions(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index 57ea7f4..c8c942c 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -381,50 +381,51 @@ static void bm_work(struct work_struct *work)
 				CSR_REGISTER_BASE + CSR_BUS_MANAGER_ID,
 				transaction_data, 8);
 
-		if (rcode == RCODE_GENERATION)
-			/* Another bus reset, BM work has been rescheduled. */
-			goto out;
-
-		bm_id = be32_to_cpu(transaction_data[0]);
-
-		spin_lock_irq(&card->lock);
-		if (rcode == RCODE_COMPLETE && generation == card->generation)
-			card->bm_node_id =
-			    bm_id == 0x3f ? local_id : 0xffc0 | bm_id;
-		spin_unlock_irq(&card->lock);
-
-		if (rcode == RCODE_COMPLETE && bm_id != 0x3f) {
-			/* Somebody else is BM.  Only act as IRM. */
-			if (local_id == irm_id)
-				allocate_broadcast_channel(card, generation);
-
-			goto out;
-		}
-
-		if (rcode == RCODE_SEND_ERROR) {
+		switch (rcode) {
+		case RCODE_COMPLETE:
+			bm_id = be32_to_cpu(transaction_data[0]);
+
+			spin_lock_irq(&card->lock);
+			if (generation == card->generation)
+				card->bm_node_id =
+					bm_id == 0x3f ? local_id : 0xffc0 | bm_id;
+
+			if (bm_id != 0x3f) {
+				/* Somebody else is BM.  Only act as IRM. */
+				spin_unlock_irq(&card->lock);
+				goto irm_only;
+			}
+			break;
+
+		case RCODE_SEND_ERROR:
 			/*
 			 * We have been unable to send the lock request due to
 			 * some local problem.  Let's try again later and hope
 			 * that the problem has gone away by then.
 			 */
 			fw_schedule_bm_work(card, DIV_ROUND_UP(HZ, 8));
-			goto out;
-		}
+			/* fall-through */
 
-		spin_lock_irq(&card->lock);
+		case RCODE_GENERATION:
+			/* Another bus reset, BM work has been rescheduled. */
+			goto out;
 
-		if (rcode != RCODE_COMPLETE && !keep_this_irm) {
-			/*
-			 * The lock request failed, maybe the IRM
-			 * isn't really IRM capable after all. Let's
-			 * do a bus reset and pick the local node as
-			 * root, and thus, IRM.
-			 */
-			new_root_id = local_id;
-			fw_notice(card, "BM lock failed (%s), making local node (%02x) root\n",
-				  fw_rcode_string(rcode), new_root_id);
-			goto pick_me;
+		default:
+			spin_lock_irq(&card->lock);
+			if (!keep_this_irm) {
+				/*
+				 * The lock request failed, maybe the IRM
+				 * isn't really IRM capable after all. Let's
+				 * do a bus reset and pick the local node as
+				 * root, and thus, IRM.
+				 */
+				new_root_id = local_id;
+				fw_notice(card, "BM lock failed (%s), making local node (%02x) root\n",
+					  fw_rcode_string(rcode), new_root_id);
+				goto pick_me;
+			}
 		}
+
 	} else if (card->bm_generation != generation) {
 		/*
 		 * We weren't BM in the last generation, and the last
@@ -515,6 +516,7 @@ static void bm_work(struct work_struct *work)
 			goto out;
 	}
 
+ irm_only:
 	if (local_id == irm_id)
 		allocate_broadcast_channel(card, generation);
 
-- 
1.8.1.2




