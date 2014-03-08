From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: [PATCH] Revive existing device even if its still running.
Date: Sat,  8 Mar 2014 10:43:44 +0100
Message-Id: <1394271824-8802-1-git-send-email-stephan.gatzka@gmail.com>
In-Reply-To: <49486ab38a74f595847c06001fa03256@gatzka.org>
References: <49486ab38a74f595847c06001fa03256@gatzka.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
---
 drivers/firewire/core-device.c | 52 ++++++++++++++++++++++--------------------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
index de4aa40..e2b5f10 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -897,32 +897,34 @@ static int lookup_existing_device(struct device *dev, void *data)
 	down_read(&fw_device_rwsem); /* serialize config_rom access */
 	spin_lock_irq(&card->lock);  /* serialize node access */
 
-	if (memcmp(old->config_rom, new->config_rom, 6 * 4) == 0 &&
-	    atomic_cmpxchg(&old->state,
-			   FW_DEVICE_GONE,
-			   FW_DEVICE_RUNNING) == FW_DEVICE_GONE) {
-		struct fw_node *current_node = new->node;
-		struct fw_node *obsolete_node = old->node;
-
-		new->node = obsolete_node;
-		new->node->data = new;
-		old->node = current_node;
-		old->node->data = old;
-
-		old->max_speed = new->max_speed;
-		old->node_id = current_node->node_id;
-		smp_wmb();  /* update node_id before generation */
-		old->generation = card->generation;
-		old->config_rom_retries = 0;
-		fw_notice(card, "rediscovered device %s\n", dev_name(dev));
-
-		PREPARE_DELAYED_WORK(&old->work, fw_device_update);
-		fw_schedule_device_work(old, 0);
-
-		if (current_node == card->root_node)
-			fw_schedule_bm_work(card, 0);
+	if (memcmp(old->config_rom, new->config_rom, 6 * 4) == 0) {
+	    int previous_state = atomic_cmpxchg(&old->state,
+		                                    FW_DEVICE_GONE,
+		                                    FW_DEVICE_RUNNING);
+		if (previous_state == FW_DEVICE_GONE || previous_state == FW_DEVICE_RUNNING) {
+			struct fw_node *current_node = new->node;
+			struct fw_node *obsolete_node = old->node;
+
+			new->node = obsolete_node;
+			new->node->data = new;
+			old->node = current_node;
+			old->node->data = old;
+
+			old->max_speed = new->max_speed;
+			old->node_id = current_node->node_id;
+			smp_wmb();  /* update node_id before generation */
+			old->generation = card->generation;
+			old->config_rom_retries = 0;
+			fw_notice(card, "rediscovered device %s\n", dev_name(dev));
+
+			PREPARE_DELAYED_WORK(&old->work, fw_device_update);
+			fw_schedule_device_work(old, 0);
+
+			if (current_node == card->root_node)
+				fw_schedule_bm_work(card, 0);
 
-		match = 1;
+			match = 1;
+		}
 	}
 
 	spin_unlock_irq(&card->lock);
-- 
1.9.0




