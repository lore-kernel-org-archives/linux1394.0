Date: Mon, 20 Oct 2008 15:12:13 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [Patch] firewire: improve refcounting of fw_card
Message-ID: <20081020191213.GA12720@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


 fw-card.c     |   14 +++++++++++---
 fw-device.c   |   30 ++++++++++++++++++++++++------
 fw-topology.c |    6 +++++-
 3 files changed, 40 insertions(+), 10 deletions(-)

--

This patch makes the firewire driver take a reference to the card
whenever fw_card_bm_work() is scheduled on that card, and releases it
when the work is done.  This allows us to remove the
cancel_delayed_work_sync() in fw_core_remove_card().

We may want to avoid rescheduling the work if the card is being shut
down, but that's an additional patch.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr linux-for-next/drivers/firewire/fw-card.c linux/drivers/firewire/fw-card.c
--- linux-for-next/drivers/firewire/fw-card.c	2008-10-07 11:26:15.000000000 -0400
+++ linux/drivers/firewire/fw-card.c	2008-10-20 11:44:21.000000000 -0400
@@ -207,6 +207,7 @@ fw_card_bm_work(struct work_struct *work
 
 	if (local_node == NULL) {
 		spin_unlock_irqrestore(&card->lock, flags);
+		fw_card_put(card);
 		return;
 	}
 	fw_node_get(local_node);
@@ -275,14 +276,21 @@ fw_card_bm_work(struct work_struct *work
 			goto pick_me;
 		}
 	} else if (card->bm_generation != generation) {
+		int scheduled;
 		/*
 		 * OK, we weren't BM in the last generation, and it's
 		 * less than 100ms since last bus reset. Reschedule
 		 * this task 100ms from now.
 		 */
 		spin_unlock_irqrestore(&card->lock, flags);
-		schedule_delayed_work(&card->work, DIV_ROUND_UP(HZ, 10));
-		goto out;
+		scheduled = schedule_delayed_work(&card->work, DIV_ROUND_UP(HZ, 10));
+		if (root_device)
+			fw_device_put(root_device);
+		fw_node_put(root_node);
+		fw_node_put(local_node);
+		if (!scheduled)
+			fw_card_put(card); /* FIXME: more error recovery? */
+		return;
 	}
 
 	/*
@@ -356,6 +364,7 @@ fw_card_bm_work(struct work_struct *work
 		fw_device_put(root_device);
 	fw_node_put(root_node);
 	fw_node_put(local_node);
+	fw_card_put(card);
 }
 
 static void
@@ -512,7 +521,6 @@ fw_core_remove_card(struct fw_card *card
 	WARN(wait_for_completion_timeout(&card->done, 40 * HZ) == 0,
 	     KBUILD_MODNAME ": forced card shutdown with references held\n");
 
-	cancel_delayed_work_sync(&card->work);
 	WARN_ON(!list_empty(&card->transaction_list));
 	del_timer_sync(&card->flush_timer);
 }
diff -upr linux-for-next/drivers/firewire/fw-device.c linux/drivers/firewire/fw-device.c
--- linux-for-next/drivers/firewire/fw-device.c	2008-10-16 11:38:29.000000000 -0400
+++ linux/drivers/firewire/fw-device.c	2008-10-17 17:04:24.000000000 -0400
@@ -691,8 +691,14 @@ static void fw_device_init(struct work_s
 		} else {
 			fw_notify("giving up on config rom for node id %x\n",
 				  device->node_id);
-			if (device->node == device->card->root_node)
-				schedule_delayed_work(&device->card->work, 0);
+			if (device->node == device->card->root_node) {
+				int scheduled;
+
+				fw_card_get(device->card);
+				scheduled = schedule_delayed_work(&device->card->work, 0);
+				if (!scheduled)
+					fw_card_put(device->card); /* FIXME: more? */
+			}
 			fw_device_release(&device->device);
 		}
 		return;
@@ -761,8 +767,14 @@ static void fw_device_init(struct work_s
 	 * just end up running the IRM work a couple of extra times -
 	 * pretty harmless.
 	 */
-	if (device->node == device->card->root_node)
-		schedule_delayed_work(&device->card->work, 0);
+	if (device->node == device->card->root_node) {
+		int scheduled;
+
+		fw_card_get(device->card);
+		scheduled = schedule_delayed_work(&device->card->work, 0);
+		if (!scheduled)
+			fw_card_put(device->card);
+	}
 
 	return;
 
@@ -895,8 +907,14 @@ static void fw_device_refresh(struct wor
 	atomic_set(&device->state, FW_DEVICE_SHUTDOWN);
 	fw_device_shutdown(work);
  out:
-	if (node_id == card->root_node->node_id)
-		schedule_delayed_work(&card->work, 0);
+	if (node_id == card->root_node->node_id) {
+		int scheduled;
+
+		fw_card_get(card);
+		scheduled = schedule_delayed_work(&card->work, 0);
+		if (!scheduled)
+			fw_card_put(card); /* FIXME: more? */
+	}
 }
 
 void fw_node_event(struct fw_card *card, struct fw_node *node, int event)
diff -upr linux-for-next/drivers/firewire/fw-topology.c linux/drivers/firewire/fw-topology.c
--- linux-for-next/drivers/firewire/fw-topology.c	2008-10-07 13:43:46.000000000 -0400
+++ linux/drivers/firewire/fw-topology.c	2008-10-20 11:44:42.000000000 -0400
@@ -509,6 +511,7 @@ fw_core_handle_bus_reset(struct fw_card 
 {
 	struct fw_node *local_node;
 	unsigned long flags;
+	int scheduled;
 
 	/*
 	 * If the selfID buffer is not the immediate successor of the
@@ -552,7 +555,10 @@ fw_core_handle_bus_reset(struct fw_card 
 	smp_wmb();
 	card->generation = generation;
 	card->reset_jiffies = jiffies;
-	schedule_delayed_work(&card->work, 0);
+	fw_card_get(card);
+	scheduled = schedule_delayed_work(&card->work, 0);
+	if (!scheduled)
+		fw_card_put(card); /* FIXME: more cleanup on error? */
 
 	local_node = build_tree(card, self_ids, self_id_count);
 



