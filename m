Date: Mon, 20 Oct 2008 18:21:31 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [Patch v2] firewire: improve refcounting of fw_card
Message-ID: <20081020222131.GB12720@redhat.com>
References: <20081020191213.GA12720@redhat.com>
	<48FCEE83.7070506@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <48FCEE83.7070506@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Here's a smaller version of the patch.

 fw-card.c        |   18 +++++++++++++++---
 fw-device.c      |    6 +++---
 fw-topology.c    |    2 +-
 fw-transaction.h |    1 +
 5 files changed, 20 insertions(+), 7 deletions(-)

---

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr for-next/fw-card.c card-refcount/fw-card.c
--- for-next/fw-card.c	2008-10-07 11:26:15.000000000 -0400
+++ card-refcount/fw-card.c	2008-10-20 18:17:33.000000000 -0400
@@ -190,6 +190,17 @@ static const char gap_count_table[] = {
 	63, 5, 7, 8, 10, 13, 16, 18, 21, 24, 26, 29, 32, 35, 37, 40
 };
 
+void
+fw_schedule_bm_work(struct fw_card *card, bool delay)
+{
+	int scheduled;
+
+	fw_card_get(card);
+	scheduled = schedule_delayed_work(&card->work, delay ? DIV_ROUND_UP(HZ, 10) : 0 );
+	if (!scheduled)
+		fw_card_put(card);
+}
+
 static void
 fw_card_bm_work(struct work_struct *work)
 {
@@ -207,7 +218,7 @@ fw_card_bm_work(struct work_struct *work
 
 	if (local_node == NULL) {
 		spin_unlock_irqrestore(&card->lock, flags);
-		return;
+		goto out_put_card;
 	}
 	fw_node_get(local_node);
 	fw_node_get(root_node);
@@ -281,7 +292,7 @@ fw_card_bm_work(struct work_struct *work
 		 * this task 100ms from now.
 		 */
 		spin_unlock_irqrestore(&card->lock, flags);
-		schedule_delayed_work(&card->work, DIV_ROUND_UP(HZ, 10));
+		fw_schedule_bm_work(card, true);
 		goto out;
 	}
 
@@ -356,6 +367,8 @@ fw_card_bm_work(struct work_struct *work
 		fw_device_put(root_device);
 	fw_node_put(root_node);
 	fw_node_put(local_node);
+ out_put_card:
+	fw_card_put(card);
 }
 
 static void
@@ -512,7 +525,6 @@ fw_core_remove_card(struct fw_card *card
 	WARN(wait_for_completion_timeout(&card->done, 40 * HZ) == 0,
 	     KBUILD_MODNAME ": forced card shutdown with references held\n");
 
-	cancel_delayed_work_sync(&card->work);
 	WARN_ON(!list_empty(&card->transaction_list));
 	del_timer_sync(&card->flush_timer);
 }
diff -upr for-next/fw-device.c card-refcount/fw-device.c
--- for-next/fw-device.c	2008-10-16 11:38:29.000000000 -0400
+++ card-refcount/fw-device.c	2008-10-20 17:43:47.000000000 -0400
@@ -692,7 +692,7 @@ static void fw_device_init(struct work_s
 			fw_notify("giving up on config rom for node id %x\n",
 				  device->node_id);
 			if (device->node == device->card->root_node)
-				schedule_delayed_work(&device->card->work, 0);
+				fw_schedule_bm_work(device->card, false);
 			fw_device_release(&device->device);
 		}
 		return;
@@ -762,7 +762,7 @@ static void fw_device_init(struct work_s
 	 * pretty harmless.
 	 */
 	if (device->node == device->card->root_node)
-		schedule_delayed_work(&device->card->work, 0);
+		fw_schedule_bm_work(device->card, false);
 
 	return;
 
@@ -896,7 +896,7 @@ static void fw_device_refresh(struct wor
 	fw_device_shutdown(work);
  out:
 	if (node_id == card->root_node->node_id)
-		schedule_delayed_work(&card->work, 0);
+		fw_schedule_bm_work(card, false);
 }
 
 void fw_node_event(struct fw_card *card, struct fw_node *node, int event)
diff -upr for-next/fw-topology.c card-refcount/fw-topology.c
--- for-next/fw-topology.c	2008-10-07 13:43:46.000000000 -0400
+++ card-refcount/fw-topology.c	2008-10-20 17:43:47.000000000 -0400
@@ -552,7 +554,7 @@ fw_core_handle_bus_reset(struct fw_card 
 	smp_wmb();
 	card->generation = generation;
 	card->reset_jiffies = jiffies;
-	schedule_delayed_work(&card->work, 0);
+	fw_schedule_bm_work(card, false);
 
 	local_node = build_tree(card, self_ids, self_id_count);
 
diff -upr for-next/fw-transaction.h card-refcount/fw-transaction.h
--- for-next/fw-transaction.h	2008-10-07 13:43:46.000000000 -0400
+++ card-refcount/fw-transaction.h	2008-10-20 17:49:13.000000000 -0400
@@ -214,6 +214,7 @@ void fw_fill_response(struct fw_packet *
 		      int rcode, void *payload, size_t length);
 void fw_send_response(struct fw_card *card,
 		      struct fw_request *request, int rcode);
+extern void fw_schedule_bm_work(struct fw_card *card, bool delay);
 
 extern struct bus_type fw_bus_type;
 



