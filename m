From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 2/3] firewire: core: Fix BUS_MANAGER_ID txn failure
Date: Tue, 18 Feb 2014 08:19:45 -0500
Message-Id: <1392729586-5021-3-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
References: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

The most likely cause of the BUS_MANAGER_ID LOCK_COMPARE_SWAP
transaction failure is concurrent bus reset.

If the dest node has already ack'ed the packet, but not responsed,
it's physical response unit will discard the packet on bus reset [1].
The split transaction timeout will occur and the transaction will
close with RCODE_CANCELLED.

If the packet was transmitted, and the bus reset occurred before
an ack was received, the host controller returns evt_missing_ack [2],
and the transaction will close with RCODE_NO_ACK.

If the packet was queued but not transmitted before the bus reset
occurred, the host controller may return evt_flushed [2], and the
transaction will close with RCODE_GENERATION. This condition is
already handled; another bm_work is guaranteed from the new
bus reset.

For RCODE_CANCELLED and RCODE_NO_ACK, re-schedule bm_work for
125ms later. If bm_work is already scheduled (ie., by
fw_core_handle_bus_reset() for the concurrent bus reset),
then no extra work is performed.

[1] OHCI spec 1.1, Section 12.6, Bus Reset.
[2] OHCI spec 1.1, Section 7.2.3, Bus Reset.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-card.c     | 13 +++++++++++++
 drivers/firewire/core-topology.c |  1 +
 include/linux/firewire.h         |  1 +
 3 files changed, 15 insertions(+)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index c8c942c..9347d40 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -410,6 +410,19 @@ static void bm_work(struct work_struct *work)
 			/* Another bus reset, BM work has been rescheduled. */
 			goto out;
 
+		case RCODE_CANCELLED:
+		case RCODE_NO_ACK:
+			/* The most likely reason for LOCK_COMPARE_SWAP failure
+			 * is a concurrent bus reset -- probably gap count
+			 * optimization! Try again later (but only up to 4x per
+			 * bus reset)
+			 */
+			if (atomic_inc_return(&card->bm_cas_retries) < 4) {
+				fw_schedule_bm_work(card, DIV_ROUND_UP(HZ, 8));
+				goto out;
+			}
+			/* fall-through */
+
 		default:
 			spin_lock_irq(&card->lock);
 			if (!keep_this_irm) {
diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 0de8350..34a17a1 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -546,6 +546,7 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
 	card->reset_jiffies = get_jiffies_64();
 	card->bm_node_id  = 0xffff;
 	card->bm_abdicate = bm_abdicate;
+	atomic_set(&card->bm_cas_retries, 0);
 	fw_schedule_bm_work(card, 0);
 
 	local_node = build_tree(card, self_ids, self_id_count);
diff --git a/include/linux/firewire.h b/include/linux/firewire.h
index 5d7782e..69d052d 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -124,6 +124,7 @@ struct fw_card {
 	int bm_generation;
 	int bm_node_id;
 	bool bm_abdicate;
+	atomic_t bm_cas_retries;
 
 	bool priority_budget_implemented;	/* controller feature */
 	bool broadcast_channel_auto_allocated;	/* controller feature */
-- 
1.8.1.2




