Date: Thu, 9 Oct 2008 10:10:12 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] prevent bus reset loops with 6-port hubs
Message-ID: <20081009141012.GA9241@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 fw-card.c        |   15 +++++++++++----
 fw-topology.c    |   10 ----------
 fw-transaction.h |    1 -
 3 files changed, 11 insertions(+), 15 deletions(-)

--

With certain hardware topologies (apparently mostly involving 6-port
hubs) juju can get into a bus-reset loop, where it attempts to set the
gap count on all devices, and succeeds for every device except its own
interface, causing it to attempt to set the gap count again.  This
repeats until the system crashes.

This patch changes the gap-count setting logic by
1: removing the unset self_id_count element from the fw_card
   structure.
2: correcting the bm_retries logic to survive apparent changes in bus
   topology from bus resets coming in faster than we can handle them.
   The six-port hub, in particular, appears to generate a bus reset
   immediately after we do.
3: Using a long bus reset for every bus reset after the first when
   attempting to set the gap count.  This is recommended in section
   8.4.6.2 of IEEE Std 1394a-2000.
4: Manually setting the gap count in the PHY register of our interface
   immediately after sending a PHY control packet to set the gap count
   of all other devices on the bus.
5: Adds more information to the phy config printk.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr linux-for-next/drivers/firewire/fw-card.c reset-loop/drivers/firewire/fw-card.c
--- liunx-for-next/drivers/firewire/fw-card.c	2008-10-07 11:26:15.000000000 -0400
+++ reset-loop/drivers/firewire/fw-card.c	2008-10-09 09:47:39.000000000 -0400
@@ -346,11 +346,17 @@ fw_card_bm_work(struct work_struct *work
 	spin_unlock_irqrestore(&card->lock, flags);
 
 	if (do_reset) {
-		fw_notify("phy config: card %d, new root=%x, gap_count=%d\n",
-			  card->index, new_root_id, gap_count);
+		int short_reset;
+
+		short_reset = card->bm_retries > 1 ? 0 : 1;
+		fw_notify("phy config: card %d, new root=%x, gap_count=%d, short=%d, retries=%d\n",
+			  card->index, new_root_id, gap_count, short_reset, card->bm_retries);
 		fw_send_phy_config(card, new_root_id, generation, gap_count);
-		fw_core_initiate_bus_reset(card, 1);
-	}
+		fw_core_initiate_bus_reset(card, short_reset);
+		if ( card->gap_count != gap_count)
+			card->driver->update_phy_reg(card, 1, 0x3F, gap_count);
+	} else
+		card->bm_retries = 0;
  out:
 	if (root_device)
 		fw_device_put(root_device);
@@ -378,6 +384,7 @@ fw_card_initialize(struct fw_card *card,
 	card->current_tlabel = 0;
 	card->tlabel_mask = 0;
 	card->color = 0;
+	card->bm_retries = 0;
 	card->broadcast_channel = BROADCAST_CHANNEL_INITIAL;
 
 	kref_init(&card->kref);
diff -upr linux-for-next/drivers/firewire/fw-topology.c reset-loop/drivers/firewire/fw-topology.c
--- linux-for-next/drivers/firewire/fw-topology.c	2008-10-07 13:43:46.000000000 -0400
+++ reset-loop/drivers/firewire/fw-topology.c	2008-10-08 17:21:17.000000000 -0400
@@ -519,7 +519,6 @@ fw_core_handle_bus_reset(struct fw_card 
 	    card->local_node != NULL) {
 		fw_notify("skipped bus generations, destroying all nodes\n");
 		fw_destroy_nodes(card);
-		card->bm_retries = 0;
 	}
 
 	/*
@@ -531,19 +530,10 @@ fw_core_handle_bus_reset(struct fw_card 
 	    card->local_node != NULL) {
 		fw_notify("skipped bus generations, destroying all nodes\n");
 		fw_destroy_nodes(card);
-		card->bm_retries = 0;
 	}
 
 	spin_lock_irqsave(&card->lock, flags);
 
-	/*
-	 * If the new topology has a different self_id_count the topology
-	 * changed, either nodes were added or removed. In that case we
-	 * reset the IRM reset counter.
-	 */
-	if (card->self_id_count != self_id_count)
-		card->bm_retries = 0;
-
 	card->node_id = node_id;
 	/*
 	 * Update node_id before generation to prevent anybody from using
diff -upr linux-for-next/drivers/firewire/fw-transaction.h reset-loop/drivers/firewire/fw-transaction.h
--- linux-for-next/drivers/firewire/fw-transaction.h	2008-10-07 13:43:46.000000000 -0400
+++ reset-loop/drivers/firewire/fw-transaction.h	2008-10-08 17:20:56.000000000 -0400
@@ -239,7 +239,6 @@ struct fw_card {
 	 * We need to store up to 4 self ID for a maximum of 63
 	 * devices plus 3 words for the topology map header.
 	 */
-	int self_id_count;
 	u32 topology_map[252 + 3];
 	u32 broadcast_channel;
 



