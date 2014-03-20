From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2] firewire: Fix unsafe 64-bit timestamp
Date: Thu, 20 Mar 2014 17:29:30 -0400
Message-Id: <1395350970-4204-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>
References: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>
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

v2: removed #include <linux/jiffies.h> from files no longer needing it
    added #include <linux/jiffies.h> to include/linux/firewire.h and
      drivers/firewire/core.h for the get_jiffies_64() usage in inline fns
    added the fw_card_timestamp_bus_reset() usage -- omitted in v1
    removed the unnecessary 'grace' local variable from bm_work
    fixed fw_card_after_bus_reset() to use time_after_eq64() so that
      equivalent timestamps return true -- existing usage may reschedule
      something for the same number of jiffies that need to elapse which
      means that the now-rescheduled function will need to be
      rescheduled one more time.

 drivers/firewire/core-card.c        | 39 ++++++++++++++++++++++++++++++-------
 drivers/firewire/core-cdev.c        |  4 +---
 drivers/firewire/core-device.c      |  6 ++----
 drivers/firewire/core-topology.c    |  3 +--
 drivers/firewire/core-transaction.c |  1 -
 drivers/firewire/core.h             | 10 ++++++++++
 include/linux/firewire.h            | 30 +++++++++++++++++++++++++++-
 sound/firewire/iso-resources.c      |  2 +-
 8 files changed, 76 insertions(+), 19 deletions(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index 4e365d0..3f15fd2 100644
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
@@ -306,7 +333,7 @@ static void bm_work(struct work_struct *work)
 	struct fw_device *root_device, *irm_device;
 	struct fw_node *root_node;
 	int root_id, new_root_id, irm_id, bm_id, local_id;
-	int gap_count, generation, grace, rcode;
+	int gap_count, generation, rcode;
 	bool do_reset = false;
 	bool root_device_is_running;
 	bool root_device_is_cmc;
@@ -342,12 +369,10 @@ static void bm_work(struct work_struct *work)
 	irm_id   = card->irm_node->node_id;
 	local_id = card->local_node->node_id;
 
-	grace = time_after64(get_jiffies_64(),
-			     card->reset_jiffies + DIV_ROUND_UP(HZ, 8));
-
 	if ((is_next_generation(generation, card->bm_generation) &&
 	     !card->bm_abdicate) ||
-	    (card->bm_generation != generation && grace)) {
+	    (card->bm_generation != generation &&
+	     fw_card_after_bus_reset(card, DIV_ROUND_UP(HZ, 8)))) {
 		/*
 		 * This first step is to figure out who is IRM and
 		 * then try to become bus manager.  If the IRM is not
diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index d7d5c8a..0cdfe62 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -28,7 +28,6 @@
 #include <linux/firewire-cdev.h>
 #include <linux/idr.h>
 #include <linux/irqflags.h>
-#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/kref.h>
 #include <linux/mm.h>
@@ -1258,8 +1257,7 @@ static void iso_resource_work(struct work_struct *work)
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
index 2c6d5e1..bd8c396 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -26,7 +26,6 @@
 #include <linux/firewire.h>
 #include <linux/firewire-constants.h>
 #include <linux/idr.h>
-#include <linux/jiffies.h>
 #include <linux/kobject.h>
 #include <linux/list.h>
 #include <linux/mod_devicetable.h>
@@ -802,9 +801,8 @@ static void fw_device_shutdown(struct work_struct *work)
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
diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 0b47d8e..d62cad9 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -22,7 +22,6 @@
 #include <linux/errno.h>
 #include <linux/firewire.h>
 #include <linux/firewire-constants.h>
-#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/module.h>
@@ -589,7 +588,7 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
 	 */
 	smp_wmb();
 	card->generation = generation;
-	card->reset_jiffies = get_jiffies_64();
+	fw_card_timestamp_bus_reset(card);
 	card->bm_node_id  = 0xffff;
 	card->bm_abdicate = bm_abdicate;
 	atomic_set(&card->bm_cas_retries, 0);
diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index eb6935c..5de435a 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -27,7 +27,6 @@
 #include <linux/fs.h>
 #include <linux/init.h>
 #include <linux/idr.h>
-#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/module.h>
diff --git a/drivers/firewire/core.h b/drivers/firewire/core.h
index c98764a..6f94c58 100644
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -11,6 +11,7 @@
 #include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/jiffies.h>
 
 #include <linux/atomic.h>
 
@@ -121,6 +122,15 @@ int fw_compute_block_crc(__be32 *block);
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
index d73ae2f..5d6c67e 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -13,6 +13,7 @@
 #include <linux/timer.h>
 #include <linux/types.h>
 #include <linux/workqueue.h>
+#include <linux/jiffies.h>
 
 #include <linux/atomic.h>
 #include <asm/byteorder.h>
@@ -90,7 +91,7 @@ struct fw_card {
 	int current_tlabel;
 	u64 tlabel_mask;
 	struct list_head transaction_list;
-	u64 reset_jiffies;
+	u64 reset_jiffies; /* not atomic - use fw_card_reset_jiffies() */
 
 	u32 split_timeout_hi;
 	u32 split_timeout_lo;
@@ -150,6 +151,33 @@ static inline void fw_card_put(struct fw_card *card)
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
+/* returns true if 'after' >= # of jiffies since last bus reset */
+static inline bool fw_card_after_bus_reset(struct fw_card *card, u64 after)
+{
+	u64 then = fw_card_reset_jiffies(card);
+	u64 now = get_jiffies_64();
+
+	return then == 0 || time_after_eq64(now, then + after);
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




