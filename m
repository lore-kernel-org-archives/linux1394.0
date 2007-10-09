From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH] firewire: don't let non-irm-capable nodes contend for
	bus-manager.
Date: Wed, 10 Oct 2007 01:13:48 +0200
Message-ID: <20071009230002.2151.20316.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

Also, report irm_node_id = 0xffff to userspace when there is no IRM, as
suggested by Stefan Richter.
---

This draft patch supercedes the former "hack to prevent attempts to use a NULL irm_node" patch,
along Stefan's suggestions, with the small improvement described in my earlier mail - does not
clea the irmc bit yet, however.
We may want to keep the fw-cdev.c change in a patch of its own, since it in fact fixes a
different issue (and in fact Stefan is the sole author of that other fix).
I have put the test inside fw_card_bm_work() instead of duplicating it around each call: that
may be slightly less efficient, but less error-prone.
I'm also not entirely comfortable with the is_irm_contender flag belonging to fw_card, 
fw_node is probably better - what do you think ?

 drivers/firewire/fw-card.c        |    3 +++
 drivers/firewire/fw-cdev.c        |    3 ++-
 drivers/firewire/fw-topology.c    |    5 ++++-
 drivers/firewire/fw-transaction.h |    2 ++
 4 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-card.c b/drivers/firewire/fw-card.c
index 3e97199..955ec4b 100644
--- a/drivers/firewire/fw-card.c
+++ b/drivers/firewire/fw-card.c
@@ -220,6 +220,9 @@ fw_card_bm_work(struct work_struct *work)
 	int root_id, new_root_id, irm_id, gap_count, generation, grace;
 	int do_reset = 0;
 
+	if (!card->is_irm_contender)
+		return;
+
 	spin_lock_irqsave(&card->lock, flags);
 
 	generation = card->generation;
diff --git a/drivers/firewire/fw-cdev.c b/drivers/firewire/fw-cdev.c
index 659d27d..95bc479 100644
--- a/drivers/firewire/fw-cdev.c
+++ b/drivers/firewire/fw-cdev.c
@@ -210,7 +210,8 @@ fill_bus_reset_event(struct fw_cdev_event_bus_reset *event,
 	event->node_id       = client->device->node_id;
 	event->local_node_id = card->local_node->node_id;
 	event->bm_node_id    = 0; /* FIXME: We don't track the BM. */
-	event->irm_node_id   = card->irm_node->node_id;
+        event->irm_node_id = card->irm_node ?
+		card->irm_node->node_id : LOCAL_BUS | 63;
 	event->root_node_id  = card->root_node->node_id;
 	event->generation    = card->generation;
 }
diff --git a/drivers/firewire/fw-topology.c b/drivers/firewire/fw-topology.c
index 54b93cb..fad11d5 100644
--- a/drivers/firewire/fw-topology.c
+++ b/drivers/firewire/fw-topology.c
@@ -223,8 +223,11 @@ static struct fw_node *build_tree(struct fw_card *card,
 			return NULL;
 		}
 
-		if (phy_id == (card->node_id & 0x3f))
+		if (phy_id == (card->node_id & 0x3f)) {
 			local_node = node;
+			if (SELF_ID_CONTENDER(q))
+				card->is_irm_contender = 1;
+		}
 
 		if (SELF_ID_CONTENDER(q))
 			irm_node = node;
diff --git a/drivers/firewire/fw-transaction.h b/drivers/firewire/fw-transaction.h
index fa7967b..67d2838 100644
--- a/drivers/firewire/fw-transaction.h
+++ b/drivers/firewire/fw-transaction.h
@@ -259,6 +259,8 @@ struct fw_card {
 	struct delayed_work work;
 	int bm_retries;
 	int bm_generation;
+
+	u8 is_irm_contender : 1;
 };
 
 struct fw_card *fw_card_get(struct fw_card *card);


