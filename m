From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 4/5] firewire: core: Fix spinlock flavor in
	fw_core_handle_bus_reset()
Date: Mon, 24 Feb 2014 16:41:54 -0500
Message-Id: <1393278115-4269-5-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

The lone caller of fw_core_handle_bus_reset(), bus_reset_work(),
calls from workqueue worker context; thus the interrupt state is
known to be on, and the interrupt state need not be saved and restored.

Use spin_lock_irq()/spin_unlock_irq().

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-topology.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 31e838d..391acda 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -569,9 +569,8 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
 			      int self_id_count, u32 *self_ids, bool bm_abdicate)
 {
 	struct fw_node *local_node;
-	unsigned long flags;
 
-	spin_lock_irqsave(&card->lock, flags);
+	spin_lock_irq(&card->lock);
 
 	/*
 	 * If the selfID buffer is not the immediate successor of the
@@ -614,6 +613,6 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
 		update_tree(card, local_node);
 	}
 
-	spin_unlock_irqrestore(&card->lock, flags);
+	spin_unlock_irq(&card->lock);
 }
 EXPORT_SYMBOL(fw_core_handle_bus_reset);
-- 
1.8.1.2




