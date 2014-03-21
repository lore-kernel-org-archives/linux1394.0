From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH] firewire: ohci: Rename bus_reset_work to self_id_work
Date: Thu, 20 Mar 2014 22:52:33 -0400
Message-Id: <1395370353-6196-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

bus_reset_work() handles the Self ID interrupt; rename to
self_id_work().

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 53d46ed..6b8515e 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -250,7 +250,7 @@ struct fw_ohci {
 
 	__le32    *self_id;
 	dma_addr_t self_id_bus;
-	struct work_struct bus_reset_work;
+	struct work_struct self_id_work;
 
 	u32 self_id_buffer[512];
 };
@@ -913,7 +913,7 @@ static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
 	 *
 	 * Alas some chips sometimes emit bus reset packets with a
 	 * wrong generation.  We set the correct generation for these
-	 * at a slightly incorrect time (in bus_reset_work).
+	 * at a slightly incorrect time (in self_id_work).
 	 */
 	if (evt == OHCI1394_evt_bus_reset) {
 		if (!(ohci->quirks & QUIRK_RESET_PACKET))
@@ -1903,10 +1903,9 @@ static int find_and_insert_self_id(struct fw_ohci *ohci, int self_id_count)
 	return self_id_count;
 }
 
-static void bus_reset_work(struct work_struct *work)
+static void self_id_work(struct work_struct *work)
 {
-	struct fw_ohci *ohci =
-		container_of(work, struct fw_ohci, bus_reset_work);
+	struct fw_ohci *ohci = container_of(work, struct fw_ohci, self_id_work);
 	int self_id_count, generation, new_generation, i, j;
 	u32 reg;
 	void *free_rom = NULL;
@@ -2110,7 +2109,7 @@ static irqreturn_t irq_handler(int irq, void *data)
 	log_irqs(ohci, event);
 
 	if (event & OHCI1394_selfIDComplete)
-		queue_work(selfid_workqueue, &ohci->bus_reset_work);
+		queue_work(selfid_workqueue, &ohci->self_id_work);
 
 	if (event & OHCI1394_RQPkt)
 		tasklet_schedule(&ohci->ar_request_ctx.tasklet);
@@ -2216,7 +2215,7 @@ static void copy_config_rom(__be32 *dest, const __be32 *src, size_t length)
 	size_t size = length * 4;
 
 	/* Always initialize the next ROM header to 0 - the config ROM switch
-	 * depends on forcing config ROM unavailable until bus_reset_work can
+	 * depends on forcing config ROM unavailable until self_id_work can
 	 * manually update the ConfigROMHeader and BusOptions registers
 	 */
 	dest[0] = 0;
@@ -2523,7 +2522,7 @@ static int ohci_set_config_rom(struct fw_card *card,
 	 * then set up the real values for the two registers.
 	 *
 	 * We use ohci->lock to avoid racing with the code that sets
-	 * ohci->next_config_rom to NULL (see bus_reset_work).
+	 * ohci->next_config_rom to NULL (see self_id_work).
 	 */
 
 	next_config_rom =
@@ -3634,7 +3633,7 @@ static int pci_probe(struct pci_dev *dev,
 	spin_lock_init(&ohci->lock);
 	mutex_init(&ohci->phy_reg_mutex);
 
-	INIT_WORK(&ohci->bus_reset_work, bus_reset_work);
+	INIT_WORK(&ohci->self_id_work, self_id_work);
 
 	if (!(pci_resource_flags(dev, 0) & IORESOURCE_MEM) ||
 	    pci_resource_len(dev, 0) < OHCI1394_REGISTER_SIZE) {
@@ -3802,7 +3801,7 @@ static void pci_remove(struct pci_dev *dev)
 		reg_write(ohci, OHCI1394_IntMaskClear, ~0);
 		flush_writes(ohci);
 	}
-	cancel_work_sync(&ohci->bus_reset_work);
+	cancel_work_sync(&ohci->self_id_work);
 	fw_core_remove_card(&ohci->card);
 
 	/*
-- 
1.8.1.2




