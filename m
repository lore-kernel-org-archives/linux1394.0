From: Peter Hurley <peter@hurleysoftware.com>
Subject: [RFC] firewire: ohci: Separate bus reset from self id
Date: Thu, 20 Mar 2014 23:42:33 -0400
Message-Id: <1395373353-6345-2-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1395373353-6345-1-git-send-email-peter@hurleysoftware.com>
References: <1395373353-6345-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Not all bus resets result in a self id phase. For example, if a
cable error occurs and is remedied, the PHY may remain in the bus reset
state indefinitely (at the very least, the link will not be able to
initiate a new bus reset).

Furthermore, several important requirements necessary after bus reset
can be handled either immediately at interrupt time and later in
a tasklet, namely:
1) the AT contexts are stopped immediately. This allows for more
   time to elapse before testing if they have idled.
2) the config ROM fixups are handled in irq. This further minimizes
   the window that a given config ROM can be read as invalid.
3) the phys DMA filter registers are immediately reset.
4) bus reset is cleared in a tasklet, after the AT contexts are idled.
   This allows for bus reset to be cleared without requiring a
   self id phase.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 199 +++++++++++++++++++++++++++++++-----------------
 drivers/firewire/ohci.h |   1 +
 2 files changed, 129 insertions(+), 71 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 6b8515e..efce440 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -247,6 +247,11 @@ struct fw_ohci {
 	__be32    *next_config_rom;
 	dma_addr_t next_config_rom_bus;
 	__be32     next_header;
+	__be32	  *free_rom;
+	dma_addr_t free_rom_bus;
+
+	bool in_bus_reset;
+	struct tasklet_struct bus_reset_tasklet;
 
 	__le32    *self_id;
 	dma_addr_t self_id_bus;
@@ -392,8 +397,9 @@ static void log_irqs(struct fw_ohci *ohci, u32 evt)
 	    !(evt & OHCI1394_busReset))
 		return;
 
-	ohci_log(ohci, "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
+	ohci_log(ohci, "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
 	    evt & OHCI1394_selfIDComplete	? " selfID"		: "",
+	    evt & OHCI1394_selfIDComplete2	? " selfID2"		: "",
 	    evt & OHCI1394_RQPkt		? " AR_req"		: "",
 	    evt & OHCI1394_RSPkt		? " AR_resp"		: "",
 	    evt & OHCI1394_reqTxComplete	? " AT_req"		: "",
@@ -401,19 +407,23 @@ static void log_irqs(struct fw_ohci *ohci, u32 evt)
 	    evt & OHCI1394_isochRx		? " IR"			: "",
 	    evt & OHCI1394_isochTx		? " IT"			: "",
 	    evt & OHCI1394_postedWriteErr	? " postedWriteErr"	: "",
+	    evt & OHCI1394_cycleLost		? " cycleLost"		: "",
 	    evt & OHCI1394_cycleTooLong		? " cycleTooLong"	: "",
 	    evt & OHCI1394_cycle64Seconds	? " cycle64Seconds"	: "",
 	    evt & OHCI1394_cycleInconsistent	? " cycleInconsistent"	: "",
 	    evt & OHCI1394_regAccessFail	? " regAccessFail"	: "",
 	    evt & OHCI1394_unrecoverableError	? " unrecoverableError"	: "",
 	    evt & OHCI1394_busReset		? " busReset"		: "",
+	    evt & OHCI1394_phyRegRcvd		? " phyRegRcvd"		: "",
 	    evt & ~(OHCI1394_selfIDComplete | OHCI1394_RQPkt |
 		    OHCI1394_RSPkt | OHCI1394_reqTxComplete |
 		    OHCI1394_respTxComplete | OHCI1394_isochRx |
 		    OHCI1394_isochTx | OHCI1394_postedWriteErr |
 		    OHCI1394_cycleTooLong | OHCI1394_cycle64Seconds |
 		    OHCI1394_cycleInconsistent |
-		    OHCI1394_regAccessFail | OHCI1394_busReset)
+		    OHCI1394_regAccessFail | OHCI1394_busReset |
+		    OHCI1394_selfIDComplete2 | OHCI1394_cycleLost |
+		    OHCI1394_phyRegRcvd)
 						? " ?"			: "");
 }
 
@@ -1284,15 +1294,12 @@ static void context_append(struct context *ctx,
 	ctx->prev_z = z;
 }
 
-static void context_stop(struct context *ctx)
+static void context_wait(struct context *ctx)
 {
 	struct fw_ohci *ohci = ctx->ohci;
 	u32 reg;
 	int i;
 
-	reg_write(ohci, CONTROL_CLEAR(ctx->regs), CONTEXT_RUN);
-	ctx->running = false;
-
 	for (i = 0; i < 1000; i++) {
 		reg = reg_read(ohci, CONTROL_SET(ctx->regs));
 		if ((reg & CONTEXT_ACTIVE) == 0)
@@ -1304,6 +1311,15 @@ static void context_stop(struct context *ctx)
 	ohci_err(ohci, "DMA context still active (0x%08x)\n", reg);
 }
 
+static void context_stop(struct context *ctx)
+{
+	struct fw_ohci *ohci = ctx->ohci;
+
+	reg_write(ohci, CONTROL_CLEAR(ctx->regs), CONTEXT_RUN);
+	ctx->running = false;
+	context_wait(ctx);
+}
+
 struct driver_data {
 	u8 inline_data[8];
 	struct fw_packet *packet;
@@ -1903,13 +1919,103 @@ static int find_and_insert_self_id(struct fw_ohci *ohci, int self_id_count)
 	return self_id_count;
 }
 
+/* caller flushes writes */
+static void bus_reset_handler(struct fw_ohci *ohci)
+{
+	/* FIXME: Document how the locking works. */
+	spin_lock(&ohci->lock);
+	if (ohci->in_bus_reset ||
+	    (~reg_read(ohci, OHCI1394_IntEventClear) & OHCI1394_busReset)) {
+		spin_unlock(&ohci->lock);
+		return;
+	}
+	ohci->in_bus_reset = true;
+
+	ohci->generation = -1; /* prevent AT packet queueing until self id */
+
+	/* halt AT request and AT response contexts */
+	reg_write(ohci, CONTROL_CLEAR(ohci->at_request_ctx.regs), CONTEXT_RUN);
+	reg_write(ohci, CONTROL_CLEAR(ohci->at_response_ctx.regs), CONTEXT_RUN);
+	ohci->at_request_ctx.running = false;
+	ohci->at_response_ctx.running = false;
+
+	/*
+	 * This next bit is unrelated to the AT context stuff but we
+	 * have to do it under the spinlock also.  If a new config rom
+	 * was set up before this reset, the old one is now no longer
+	 * in use and we can free it. Update the config rom pointers
+	 * to point to the current config rom and clear the
+	 * next_config_rom pointer so a new update can take place.
+	 */
+
+	if (ohci->next_config_rom != NULL &&
+	    (ohci->config_rom == ohci->next_config_rom ||
+	     ohci->next_config_rom_bus == reg_read(ohci, OHCI1394_ConfigROMmap))) {
+		if (ohci->next_config_rom != ohci->config_rom) {
+			ohci->free_rom      = ohci->config_rom;
+			ohci->free_rom_bus  = ohci->config_rom_bus;
+			ohci->config_rom      = ohci->next_config_rom;
+			ohci->config_rom_bus  = ohci->next_config_rom_bus;
+		}
+		ohci->next_config_rom = NULL;
+
+		/*
+		 * Restore config_rom image and manually update
+		 * config_rom registers.  Writing the header quadlet
+		 * will indicate that the config rom is ready, so we
+		 * do that last.
+		 */
+		reg_write(ohci, OHCI1394_BusOptions,
+			  be32_to_cpu(ohci->config_rom[2]));
+		ohci->config_rom[0] = ohci->next_header;
+		reg_write(ohci, OHCI1394_ConfigROMhdr,
+			  be32_to_cpu(ohci->next_header));
+	}
+
+	if (param_remote_dma) {
+		reg_write(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
+		reg_write(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
+	}
+
+	spin_unlock(&ohci->lock);
+
+	tasklet_schedule(&ohci->bus_reset_tasklet);
+}
+
+static void bus_reset_tasklet(unsigned long data)
+{
+	struct fw_ohci *ohci = (struct fw_ohci *)data;
+
+	if (ohci->free_rom) {
+		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+				  ohci->free_rom, ohci->free_rom_bus);
+		ohci->free_rom = NULL;
+	}
+
+	/* wait for AT request and response contexts to idle */
+	context_wait(&ohci->at_request_ctx);
+	context_wait(&ohci->at_response_ctx);
+
+	/*
+	 * Per OHCI 1.2 draft, clause 7.2.3.3, hardware may leave unsent
+	 * packets in the AT queues and software needs to drain them.
+	 * Some OHCI 1.1 controllers (JMicron) apparently require this too.
+	 */
+	at_context_flush(&ohci->at_request_ctx);
+	at_context_flush(&ohci->at_response_ctx);
+
+	spin_lock_irq(&ohci->lock);
+	ohci->in_bus_reset = false;
+	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
+	flush_writes(ohci);
+	spin_unlock_irq(&ohci->lock);
+}
+
 static void self_id_work(struct work_struct *work)
 {
 	struct fw_ohci *ohci = container_of(work, struct fw_ohci, self_id_work);
 	int self_id_count, generation, new_generation, i, j;
 	u32 reg;
-	void *free_rom = NULL;
-	dma_addr_t free_rom_bus = 0;
 	bool is_new_root;
 
 	reg = reg_read(ohci, OHCI1394_NodeID);
@@ -2012,75 +2118,12 @@ static void self_id_work(struct work_struct *work)
 		return;
 	}
 
-	/* FIXME: Document how the locking works. */
 	spin_lock_irq(&ohci->lock);
-
-	ohci->generation = -1; /* prevent AT packet queueing */
-	context_stop(&ohci->at_request_ctx);
-	context_stop(&ohci->at_response_ctx);
-
-	spin_unlock_irq(&ohci->lock);
-
-	/*
-	 * Per OHCI 1.2 draft, clause 7.2.3.3, hardware may leave unsent
-	 * packets in the AT queues and software needs to drain them.
-	 * Some OHCI 1.1 controllers (JMicron) apparently require this too.
-	 */
-	at_context_flush(&ohci->at_request_ctx);
-	at_context_flush(&ohci->at_response_ctx);
-
-	spin_lock_irq(&ohci->lock);
-
 	ohci->generation = generation;
-	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
-
 	if (ohci->quirks & QUIRK_RESET_PACKET)
 		ohci->request_generation = generation;
-
-	/*
-	 * This next bit is unrelated to the AT context stuff but we
-	 * have to do it under the spinlock also.  If a new config rom
-	 * was set up before this reset, the old one is now no longer
-	 * in use and we can free it. Update the config rom pointers
-	 * to point to the current config rom and clear the
-	 * next_config_rom pointer so a new update can take place.
-	 */
-
-	if (ohci->next_config_rom != NULL &&
-	    (ohci->config_rom == ohci->next_config_rom ||
-	     ohci->next_config_rom_bus == reg_read(ohci, OHCI1394_ConfigROMmap))) {
-		if (ohci->next_config_rom != ohci->config_rom) {
-			free_rom      = ohci->config_rom;
-			free_rom_bus  = ohci->config_rom_bus;
-			ohci->config_rom      = ohci->next_config_rom;
-			ohci->config_rom_bus  = ohci->next_config_rom_bus;
-		}
-		ohci->next_config_rom = NULL;
-
-		/*
-		 * Restore config_rom image and manually update
-		 * config_rom registers.  Writing the header quadlet
-		 * will indicate that the config rom is ready, so we
-		 * do that last.
-		 */
-		reg_write(ohci, OHCI1394_BusOptions,
-			  be32_to_cpu(ohci->config_rom[2]));
-		ohci->config_rom[0] = ohci->next_header;
-		reg_write(ohci, OHCI1394_ConfigROMhdr,
-			  be32_to_cpu(ohci->next_header));
-	}
-
-	if (param_remote_dma) {
-		reg_write(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
-		reg_write(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
-	}
-
 	spin_unlock_irq(&ohci->lock);
 
-	if (free_rom)
-		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
-				  free_rom, free_rom_bus);
-
 	log_selfids(ohci, generation, self_id_count);
 
 	fw_core_handle_bus_reset(&ohci->card, ohci->node_id, generation,
@@ -2108,6 +2151,9 @@ static irqreturn_t irq_handler(int irq, void *data)
 		  event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
 	log_irqs(ohci, event);
 
+	if (event & OHCI1394_busReset)
+		bus_reset_handler(ohci);
+
 	if (event & OHCI1394_selfIDComplete)
 		queue_work(selfid_workqueue, &ohci->self_id_work);
 
@@ -2456,6 +2502,7 @@ static int ohci_enable(struct fw_card *card,
 
 	reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
 
+#if 0
 	irqs =	OHCI1394_reqTxComplete | OHCI1394_respTxComplete |
 		OHCI1394_RQPkt | OHCI1394_RSPkt |
 		OHCI1394_isochTx | OHCI1394_isochRx |
@@ -2468,6 +2515,11 @@ static int ohci_enable(struct fw_card *card,
 		OHCI1394_masterIntEnable;
 	if (param_debug & OHCI_PARAM_DEBUG_BUSRESETS)
 		irqs |= OHCI1394_busReset;
+#else
+	irqs = ~(OHCI1394_cycleSynch |
+		 OHCI1394_cycleLost |
+		 OHCI1394_phyRegRcvd);
+#endif
 	reg_write(ohci, OHCI1394_IntMaskSet, irqs);
 
 	reg_write(ohci, OHCI1394_HCControlSet,
@@ -3633,6 +3685,8 @@ static int pci_probe(struct pci_dev *dev,
 	spin_lock_init(&ohci->lock);
 	mutex_init(&ohci->phy_reg_mutex);
 
+	tasklet_init(&ohci->bus_reset_tasklet, bus_reset_tasklet,
+		     (unsigned long) ohci);
 	INIT_WORK(&ohci->self_id_work, self_id_work);
 
 	if (!(pci_resource_flags(dev, 0) & IORESOURCE_MEM) ||
@@ -3812,6 +3866,9 @@ static void pci_remove(struct pci_dev *dev)
 	software_reset(ohci);
 	free_irq(dev->irq, ohci);
 
+	/* FIXME: context tasklets need killing too */
+	tasklet_kill(&ohci->bus_reset_tasklet);
+
 	if (ohci->next_config_rom && ohci->next_config_rom != ohci->config_rom)
 		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
 				  ohci->next_config_rom, ohci->next_config_rom_bus);
diff --git a/drivers/firewire/ohci.h b/drivers/firewire/ohci.h
index ef5e733..e0d8e8e 100644
--- a/drivers/firewire/ohci.h
+++ b/drivers/firewire/ohci.h
@@ -124,6 +124,7 @@
 #define OHCI1394_isochRx		0x00000080
 #define OHCI1394_postedWriteErr		0x00000100
 #define OHCI1394_lockRespErr		0x00000200
+#define OHCI1394_selfIDComplete2	0x00008000
 #define OHCI1394_selfIDComplete		0x00010000
 #define OHCI1394_busReset		0x00020000
 #define OHCI1394_regAccessFail		0x00040000
-- 
1.8.1.2




