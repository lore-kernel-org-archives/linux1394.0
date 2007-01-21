Date: Sun, 21 Jan 2007 20:48:51 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 4/7] firewire: consistent usage of node_id
In-Reply-To: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
Message-ID: <tkrat.a2f81a4065d7bfa0@s5r6.in-berlin.de>
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Definitions as per IEEE 1212 and IEEE 1394:

     Node ID: Concatenation of bus ID and local ID. 16 bits long.
      Bus ID: Identifies a particular bus within a group of buses
              interconnected by bus bridges.
    Local ID: Identifies a particular node on a bus.
      PHY ID: Local ID of IEEE 1394 nodes. 6 bits long.

Never ever use a variable called node_id for anything else than a node ID.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Update: minus ohci_enable_phys_dma fix

 drivers/firewire/fw-card.c        |    2 +-
 drivers/firewire/fw-device-cdev.c |    2 +-
 drivers/firewire/fw-device.c      |    4 ++--
 drivers/firewire/fw-ohci.c        |   17 +++++++++--------
 drivers/firewire/fw-sbp2.c        |    8 ++++----
 drivers/firewire/fw-topology.c    |    2 +-
 drivers/firewire/fw-transaction.c |    6 +++---
 7 files changed, 21 insertions(+), 20 deletions(-)

Index: linux/drivers/firewire/fw-card.c
===================================================================
--- linux.orig/drivers/firewire/fw-card.c	2007-01-21 20:08:11.000000000 +0100
+++ linux/drivers/firewire/fw-card.c	2007-01-21 20:08:26.000000000 +0100
@@ -232,7 +232,7 @@ fw_card_irm_work(struct work_struct *wor
 
 	spin_unlock_irqrestore(&card->lock, flags);
 
-	if (new_irm_id > 0) {
+	if (new_irm_id > (0 | LOCAL_BUS)) {
 		fw_notify("Trying to become root (card %d)\n", card->index);
 		fw_send_force_root(card, new_irm_id, generation);
 		fw_core_initiate_bus_reset(card, 1);
Index: linux/drivers/firewire/fw-device-cdev.c
===================================================================
--- linux.orig/drivers/firewire/fw-device-cdev.c	2007-01-21 20:08:11.000000000 +0100
+++ linux/drivers/firewire/fw-device-cdev.c	2007-01-21 20:08:27.000000000 +0100
@@ -238,7 +238,7 @@ static ssize_t ioctl_send_request(struct
 
 	fw_send_request(device->card, &response->transaction,
 			request.tcode,
-			device->node->node_id | LOCAL_BUS,
+			device->node->node_id,
 			device->card->generation,
 			device->node->max_speed,
 			request.offset,
Index: linux/drivers/firewire/fw-device.c
===================================================================
--- linux.orig/drivers/firewire/fw-device.c	2007-01-21 20:08:11.000000000 +0100
+++ linux/drivers/firewire/fw-device.c	2007-01-21 20:08:27.000000000 +0100
@@ -257,7 +257,7 @@ static int read_rom(struct fw_device *de
 
 	offset = 0xfffff0000400ULL + index * 4;
 	fw_send_request(device->card, &t, TCODE_READ_QUADLET_REQUEST,
-			device->node_id | LOCAL_BUS,
+			device->node_id,
 			device->generation, SCODE_100,
 			offset, NULL, 4, complete_transaction, &callback_data);
 
@@ -447,7 +447,7 @@ static void fw_device_init(struct work_s
 			device->config_rom_retries++;
 			schedule_delayed_work(&device->work, RETRY_DELAY);
 		} else {
-			fw_notify("giving up on config rom for node id %d\n",
+			fw_notify("giving up on config rom for node id %x\n",
 				  device->node_id);
 			fw_device_release(&device->device);
 		}
Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c	2007-01-21 20:08:23.000000000 +0100
+++ linux/drivers/firewire/fw-ohci.c	2007-01-21 20:08:27.000000000 +0100
@@ -832,9 +832,10 @@ ohci_enable_phys_dma(struct fw_card *car
 	struct fw_ohci *ohci = fw_ohci(card);
 	unsigned long flags;
 	int retval = 0;
+	int id;
 
-	/* FIXME: make sure this bitmask is cleared when we clear the
-	 * busReset interrupt bit. */
+	/* FIXME:  Make sure this bitmask is cleared when we clear the busReset
+	 * interrupt bit.  Clear physReqResourceAllBuses on bus reset. */
 
 	spin_lock_irqsave(&ohci->lock, flags);
 
@@ -843,12 +844,12 @@ ohci_enable_phys_dma(struct fw_card *car
 		goto out;
 	}
 
-	if (node_id < 32) {
-		reg_write(ohci, OHCI1394_PhyReqFilterLoSet, 1 << node_id);
-	} else {
-		reg_write(ohci, OHCI1394_PhyReqFilterHiSet,
-			  1 << (node_id - 32));
-	}
+	id = (node_id & 0xffc0) == LOCAL_BUS ? node_id & 0x3f : 63;
+	if (id < 32)
+		reg_write(ohci, OHCI1394_PhyReqFilterLoSet, 1 << id);
+	else
+		reg_write(ohci, OHCI1394_PhyReqFilterHiSet, 1 << (id - 32));
+
 	flush_writes(ohci);
  out:
 	spin_unlock_irqrestore(&ohci->lock, flags);
Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c	2007-01-21 20:08:11.000000000 +0100
+++ linux/drivers/firewire/fw-sbp2.c	2007-01-21 20:08:27.000000000 +0100
@@ -329,7 +329,7 @@ sbp2_send_orb(struct sbp2_orb *orb, stru
 	spin_unlock_irqrestore(&device->card->lock, flags);
 
 	fw_send_request(device->card, &orb->t, TCODE_WRITE_BLOCK_REQUEST,
-			node_id | LOCAL_BUS, generation,
+			node_id, generation,
 			device->node->max_speed, offset,
 			&orb->pointer, sizeof orb->pointer,
 			complete_transaction, orb);
@@ -486,7 +486,7 @@ static int sbp2_agent_reset(struct fw_un
 		return -ENOMEM;
 
 	fw_send_request(device->card, t, TCODE_WRITE_QUADLET_REQUEST,
-			sd->node_id | LOCAL_BUS, sd->generation, SCODE_400,
+			sd->node_id, sd->generation, SCODE_400,
 			sd->command_block_agent_address + SBP2_AGENT_RESET,
 			&zero, sizeof zero, complete_agent_reset_write, t);
 
@@ -587,7 +587,7 @@ static int sbp2_probe(struct device *dev
 
 	sd->generation   = generation;
 	sd->node_id      = node_id;
-	sd->address_high = (LOCAL_BUS | local_node_id) << 16;
+	sd->address_high = local_node_id << 16;
 
 	/* Get command block agent offset and login id. */
 	sd->command_block_agent_address =
@@ -664,7 +664,7 @@ static void sbp2_reconnect(struct work_s
 
 	sd->generation   = generation;
 	sd->node_id      = node_id;
-	sd->address_high = (LOCAL_BUS | local_node_id) << 16;
+	sd->address_high = local_node_id << 16;
 }
 
 static void sbp2_update(struct fw_unit *unit)
Index: linux/drivers/firewire/fw-topology.c
===================================================================
--- linux.orig/drivers/firewire/fw-topology.c	2007-01-21 20:04:36.000000000 +0100
+++ linux/drivers/firewire/fw-topology.c	2007-01-21 20:08:27.000000000 +0100
@@ -102,7 +102,7 @@ struct fw_node *fw_node_create(u32 sid, 
 		return NULL;
 
 	node->color = color;
-	node->node_id = self_id_phy_id(sid);
+	node->node_id = LOCAL_BUS | self_id_phy_id(sid);
 	node->link_on = self_id_link_on(sid);
 	node->phy_speed = self_id_phy_speed(sid);
 	node->port_count = port_count;
Index: linux/drivers/firewire/fw-transaction.c
===================================================================
--- linux.orig/drivers/firewire/fw-transaction.c	2007-01-21 20:08:11.000000000 +0100
+++ linux/drivers/firewire/fw-transaction.c	2007-01-21 20:08:27.000000000 +0100
@@ -56,7 +56,7 @@
 #define header_get_extended_tcode(q)	(((q) >> 0) & 0xffff)
 
 #define phy_config_gap_count(gap_count)	(((gap_count) << 16) | (1 << 22))
-#define phy_config_root_id(node_id)	(((node_id) << 24) | (1 << 23))
+#define phy_config_root_id(node_id)	((((node_id) & 0x3f) << 24) | (1 << 23))
 #define phy_identifier(id)		((id) << 30)
 
 static void
@@ -123,7 +123,7 @@ fw_fill_packet(struct fw_packet *packet,
 		header_retry(RETRY_X) |
 		header_tlabel(tlabel) |
 		header_tcode(tcode) |
-		header_destination(node_id | LOCAL_BUS);
+		header_destination(node_id);
 	packet->header[1] =
 		header_offset_high(offset >> 32) | header_source(0);
 	packet->header[2] =
@@ -190,7 +190,7 @@ fw_fill_packet(struct fw_packet *packet,
  * @param tcode the tcode for this transaction.  Do not use
  *   TCODE_LOCK_REQUEST directly, insted use TCODE_LOCK_MASK_SWAP
  *   etc. to specify tcode and ext_tcode.
- * @param node_id the node_id of the destination node
+ * @param node_id the destination node ID (bus ID and PHY ID concatenated)
  * @param generation the generation for which node_id is valid
  * @param speed the speed to use for sending the request
  * @param offset the 48 bit offset on the destination node


-- 
Stefan Richter
-=====-=-=== ---= =-=-=
http://arcgraph.de/sr/




