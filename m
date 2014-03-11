From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH] firewire: Fix unsafe 64-bit timestamp
Date: Mon, 10 Mar 2014 20:29:24 -0400
Message-Id: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

On 32-bit archs, the 64-bit timestamp, fw_card.reset_jiffies, cannot
be loaded or stored atomically without locks.

Add fw_card_reset_jiffies() accessor which on 32-bit archs uses a
seqlock to prevent split reads. Add fw_card_timestamp_bus_reset()
to use the seqlock for updates on 32-bit archs. Add
fw_card_after_bus_reset() helper to simplify elapsed time comparisons
since last bus reset.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-card.c   | 34 ++++++++++++++++++++++++++++++----
 drivers/firewire/core-cdev.c   |  3 +--
 drivers/firewire/core-device.c |  5 ++---
 drivers/firewire/core.h        |  9 +++++++++
 include/linux/firewire.h       | 29 ++++++++++++++++++++++++++++-
 sound/firewire/iso-resources.c |  2 +-
 6 files changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index 4e365d0..a76ef29 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -229,6 +229,34 @@ void fw_core_remove_descriptor(struct fw_descriptor *desc)
 }
 EXPORT_SYMBOL(fw_core_remove_descriptor);
 
+
+#if (BITS_PER_LONG < 64)
+/* on 32-bit arches we must read & write fw_card.reset_jiffies atomically */
+static DEFINE_SEQLOCK(reset_jiffies_lock);
+
+u64 fw_card_reset_jiffies(struct fw_card *card)
+{
+	unsigned long seq;
+	u64 val;
+
+	do {
+		seq = read_seqbegin(&reset_jiffies_lock);
+		val = card->reset_jiffies;
+	} while (read_seqretry(&reset_jiffies_lock, seq));
+
+	return val;
+}
+EXPORT_SYMBOL_GPL(fw_card_reset_jiffies);
+
+void fw_card_timestamp_bus_reset(struct fw_card *card)
+{
+	write_seqlock(&reset_jiffies_lock);
+	card->reset_jiffies = get_jiffies_64();
+	write_sequnlock(&reset_jiffies_lock);
+}
+
+#endif
+
 static int reset_bus(struct fw_card *card, bool short_reset)
 {
 	int reg = short_reset ? 5 : 1;
@@ -255,8 +283,7 @@ static void br_work(struct work_struct *work)
 	struct fw_card *card = container_of(work, struct fw_card, br_work.work);
 
 	/* Delay for 2s after last reset per IEEE 1394 clause 8.2.1. */
-	if (card->reset_jiffies != 0 &&
-	    time_before64(get_jiffies_64(), card->reset_jiffies + 2 * HZ)) {
+	if (!fw_card_after_bus_reset(card, 2 * HZ)) {
 		if (!queue_delayed_work(fw_workqueue, &card->br_work, 2 * HZ))
 			fw_card_put(card);
 		return;
@@ -342,8 +369,7 @@ static void bm_work(struct work_struct *work)
 	irm_id   = card->irm_node->node_id;
 	local_id = card->local_node->node_id;
 
-	grace = time_after64(get_jiffies_64(),
-			     card->reset_jiffies + DIV_ROUND_UP(HZ, 8));
+	grace = !fw_card_after_bus_reset(card, DIV_ROUND_UP(HZ, 8));
 
 	if ((is_next_generation(generation, card->bm_generation) &&
 	     !card->bm_abdicate) ||
diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index d7d5c8a..92b3186 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1258,8 +1258,7 @@ static void iso_resource_work(struct work_struct *work)
 	todo = r->todo;
 	/* Allow 1000ms grace period for other reallocations. */
 	if (todo == ISO_RES_ALLOC &&
-	    time_before64(get_jiffies_64(),
-			  client->device->card->reset_jiffies + HZ)) {
+	    !fw_card_after_bus_reset(client->device->card, HZ)) {
 		schedule_iso_resource(r, DIV_ROUND_UP(HZ, 3));
 		skip = true;
 	} else {
diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
index 2c6d5e1..c707a43 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -802,9 +802,8 @@ static void fw_device_shutdown(struct work_struct *work)
 		container_of(work, struct fw_device, work.work);
 	int minor = MINOR(device->device.devt);
 
-	if (time_before64(get_jiffies_64(),
-			  device->card->reset_jiffies + SHUTDOWN_DELAY)
-	    && !list_empty(&device->card->link)) {
+	if (!fw_card_after_bus_reset(device->card, SHUTDOWN_DELAY) &&
+	    !list_empty(&device->card->link)) {
 		fw_schedule_device_work(device, SHUTDOWN_DELAY);
 		return;
 	}
diff --git a/drivers/firewire/core.h b/drivers/firewire/core.h
index c98764a..4374e82 100644
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -121,6 +121,15 @@ int fw_compute_block_crc(__be32 *block);
 void fw_schedule_bus_reset(struct fw_card *card, bool delayed, bool short_reset);
 void fw_schedule_bm_work(struct fw_card *card, unsigned long delay);
 
+#if (BITS_PER_LONG < 64)
+void fw_card_timestamp_bus_reset(struct fw_card *card);
+#else
+static inline void fw_card_timestamp_bus_reset(struct fw_card *card)
+{
+	card->reset_jiffies = get_jiffies_64();
+}
+#endif
+
 /* -cdev */
 
 extern const struct file_operations fw_device_ops;
diff --git a/include/linux/firewire.h b/include/linux/firewire.h
index d73ae2f..409c833 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -90,7 +90,7 @@ struct fw_card {
 	int current_tlabel;
 	u64 tlabel_mask;
 	struct list_head transaction_list;
-	u64 reset_jiffies;
+	u64 reset_jiffies; /* not atomic - use fw_card_reset_jiffies() */
 
 	u32 split_timeout_hi;
 	u32 split_timeout_lo;
@@ -150,6 +150,33 @@ static inline void fw_card_put(struct fw_card *card)
 	kref_put(&card->kref, fw_card_release);
 }
 
+#if (BITS_PER_LONG < 64)
+u64 fw_card_reset_jiffies(struct fw_card *card);
+#else
+static inline u64 fw_card_reset_jiffies(struct fw_card *card)
+{
+	return card->reset_jiffies;
+}
+#endif
+
+/* returns true if 'after' > # of jiffies since last bus reset */
+static inline bool fw_card_after_bus_reset(struct fw_card *card, u64 after)
+{
+	u64 then = fw_card_reset_jiffies(card);
+	u64 now = get_jiffies_64();
+
+	return then == 0 || time_after64(then + after, now);
+}
+
+/* returns # of jiffies since last bus reset */
+static inline s64 fw_card_since_last_reset(struct fw_card *card)
+{
+	u64 then = fw_card_reset_jiffies(card);
+	u64 now = get_jiffies_64();
+
+	return now - then;
+}
+
 struct fw_attribute_group {
 	struct attribute_group *groups[2];
 	struct attribute_group group;
diff --git a/sound/firewire/iso-resources.c b/sound/firewire/iso-resources.c
index 5f17b77..6e534d1 100644
--- a/sound/firewire/iso-resources.c
+++ b/sound/firewire/iso-resources.c
@@ -80,7 +80,7 @@ static int current_bandwidth_overhead(struct fw_card *card)
 static int wait_isoch_resource_delay_after_bus_reset(struct fw_card *card)
 {
 	for (;;) {
-		s64 delay = (card->reset_jiffies + HZ) - get_jiffies_64();
+		s64 delay = (s64)HZ - fw_card_since_last_reset(card);
 		if (delay <= 0)
 			return 0;
 		if (schedule_timeout_interruptible(delay) > 0)
-- 
1.8.1.2




