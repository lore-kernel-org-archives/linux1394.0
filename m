Date: Sun, 11 Mar 2007 22:43:36 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 01/11] ieee1394: ohci1394: remove useless casts and
	dereferences
In-Reply-To: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
Message-ID: <tkrat.0146a172e84c0ba6@s5r6.in-berlin.de>
References: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

 drivers/ieee1394/ohci1394.c |   48 ++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 24 deletions(-)


Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c
+++ linux/drivers/ieee1394/ohci1394.c
@@ -365,7 +365,7 @@ static void ohci_soft_reset(struct ti_oh
 /* Generate the dma receive prgs and start the context */
 static void initialize_dma_rcv_ctx(struct dma_rcv_ctx *d, int generate_irq)
 {
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = d->ohci;
 	int i;
 
 	ohci1394_stop_context(ohci, d->ctrlClear, NULL);
@@ -425,7 +425,7 @@ static void initialize_dma_rcv_ctx(struc
 /* Initialize the dma transmit context */
 static void initialize_dma_trm_ctx(struct dma_trm_ctx *d)
 {
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = d->ohci;
 
 	/* Stop the context */
 	ohci1394_stop_context(ohci, d->ctrlClear, NULL);
@@ -1299,7 +1299,7 @@ static int ohci_iso_recv_init(struct hps
 	/* size of DMA program = one descriptor per block */
 	if (dma_prog_region_alloc(&recv->prog,
 				 sizeof(struct dma_cmd) * recv->nblocks,
-				 recv->ohci->dev))
+				 ohci->dev))
 		goto err;
 
 	recv->block = (struct dma_cmd*) recv->prog.kvirt;
@@ -1309,7 +1309,7 @@ static int ohci_iso_recv_init(struct hps
 				                       OHCI_ISO_RECEIVE,
 				  ohci_iso_recv_task, (unsigned long) iso);
 
-	if (ohci1394_register_iso_tasklet(recv->ohci, &recv->task) < 0) {
+	if (ohci1394_register_iso_tasklet(ohci, &recv->task) < 0) {
 		ret = -EBUSY;
 		goto err;
 	}
@@ -1325,8 +1325,8 @@ static int ohci_iso_recv_init(struct hps
 
 	if (iso->channel == -1) {
 		/* clear multi-channel selection mask */
-		reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiClear, 0xFFFFFFFF);
-		reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoClear, 0xFFFFFFFF);
+		reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, 0xFFFFFFFF);
+		reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, 0xFFFFFFFF);
 	}
 
 	/* write the DMA program */
@@ -1469,7 +1469,7 @@ static int ohci_iso_recv_start(struct hp
 	struct ti_ohci *ohci = recv->ohci;
 	u32 command, contextMatch;
 
-	reg_write(recv->ohci, recv->ContextControlClear, 0xFFFFFFFF);
+	reg_write(ohci, recv->ContextControlClear, 0xFFFFFFFF);
 
 	/* always keep ISO headers */
 	command = (1 << 30);
@@ -1477,14 +1477,14 @@ static int ohci_iso_recv_start(struct hp
 	if (recv->dma_mode == BUFFER_FILL_MODE)
 		command |= (1 << 31);
 
-	reg_write(recv->ohci, recv->ContextControlSet, command);
+	reg_write(ohci, recv->ContextControlSet, command);
 
 	/* match on specified tags */
 	contextMatch = tag_mask << 28;
 
 	if (iso->channel == -1) {
 		/* enable multichannel reception */
-		reg_write(recv->ohci, recv->ContextControlSet, (1 << 28));
+		reg_write(ohci, recv->ContextControlSet, (1 << 28));
 	} else {
 		/* listen on channel */
 		contextMatch |= iso->channel;
@@ -1494,14 +1494,14 @@ static int ohci_iso_recv_start(struct hp
 		u32 seconds;
 
 		/* enable cycleMatch */
-		reg_write(recv->ohci, recv->ContextControlSet, (1 << 29));
+		reg_write(ohci, recv->ContextControlSet, (1 << 29));
 
 		/* set starting cycle */
 		cycle &= 0x1FFF;
 
 		/* 'cycle' is only mod 8000, but we also need two 'seconds' bits -
 		   just snarf them from the current time */
-		seconds = reg_read(recv->ohci, OHCI1394_IsochronousCycleTimer) >> 25;
+		seconds = reg_read(ohci, OHCI1394_IsochronousCycleTimer) >> 25;
 
 		/* advance one second to give some extra time for DMA to start */
 		seconds += 1;
@@ -1520,25 +1520,25 @@ static int ohci_iso_recv_start(struct hp
 		contextMatch |= (sync&0xf)<<8;
 	}
 
-	reg_write(recv->ohci, recv->ContextMatch, contextMatch);
+	reg_write(ohci, recv->ContextMatch, contextMatch);
 
 	/* address of first descriptor block */
 	command = dma_prog_region_offset_to_bus(&recv->prog,
 						recv->block_dma * sizeof(struct dma_cmd));
 	command |= 1; /* Z=1 */
 
-	reg_write(recv->ohci, recv->CommandPtr, command);
+	reg_write(ohci, recv->CommandPtr, command);
 
 	/* enable interrupts */
-	reg_write(recv->ohci, OHCI1394_IsoRecvIntMaskSet, 1 << recv->task.context);
+	reg_write(ohci, OHCI1394_IsoRecvIntMaskSet, 1 << recv->task.context);
 
 	wmb();
 
 	/* run */
-	reg_write(recv->ohci, recv->ContextControlSet, 0x8000);
+	reg_write(ohci, recv->ContextControlSet, 0x8000);
 
 	/* check RUN */
-	if (!(reg_read(recv->ohci, recv->ContextControlSet) & 0x8000)) {
+	if (!(reg_read(ohci, recv->ContextControlSet) & 0x8000)) {
 		PRINT(KERN_ERR,
 		      "Error starting IR DMA (ContextControl 0x%08x)\n",
 		      reg_read(recv->ohci, recv->ContextControlSet));
@@ -1946,10 +1946,10 @@ static void ohci_iso_xmit_stop(struct hp
 	struct ti_ohci *ohci = xmit->ohci;
 
 	/* disable interrupts */
-	reg_write(xmit->ohci, OHCI1394_IsoXmitIntMaskClear, 1 << xmit->task.context);
+	reg_write(ohci, OHCI1394_IsoXmitIntMaskClear, 1 << xmit->task.context);
 
 	/* halt DMA */
-	if (ohci1394_stop_context(xmit->ohci, xmit->ContextControlClear, NULL)) {
+	if (ohci1394_stop_context(ohci, xmit->ContextControlClear, NULL)) {
 		/* XXX the DMA context will lock up if you try to send too much data! */
 		PRINT(KERN_ERR,
 		      "you probably exceeded the OHCI card's bandwidth limit - "
@@ -2149,7 +2149,7 @@ static int ohci_iso_xmit_start(struct hp
 	/* check the RUN bit */
 	if (!(reg_read(ohci, xmit->ContextControlSet) & 0x8000)) {
 		PRINT(KERN_ERR, "Error starting IT DMA (ContextControl 0x%08x)\n",
-		      reg_read(xmit->ohci, xmit->ContextControlSet));
+		      reg_read(ohci, xmit->ContextControlSet));
 		return -1;
 	}
 
@@ -2282,7 +2282,7 @@ static void ohci_schedule_iso_tasklets(s
 static irqreturn_t ohci_irq_handler(int irq, void *dev_id)
 {
 	quadlet_t event, node_id;
-	struct ti_ohci *ohci = (struct ti_ohci *)dev_id;
+	struct ti_ohci *ohci = dev_id;
 	struct hpsb_host *host = ohci->host;
 	int phyid = -1, isroot = 0;
 	unsigned long flags;
@@ -2414,7 +2414,7 @@ static irqreturn_t ohci_irq_handler(int 
 			DBGMSG("irq_handler: Bus reset requested");
 
 			/* Subsystem call */
-			hpsb_bus_reset(ohci->host);
+			hpsb_bus_reset(host);
 		}
 		event &= ~OHCI1394_busReset;
 	}
@@ -2541,7 +2541,7 @@ selfid_not_valid:
 /* Put the buffer back into the dma context */
 static void insert_dma_buffer(struct dma_rcv_ctx *d, int idx)
 {
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = d->ohci;
 	DBGMSG("Inserting dma buf ctx=%d idx=%d", d->ctx, idx);
 
 	d->prg_cpu[idx]->status = cpu_to_le32(d->buf_size);
@@ -2606,7 +2606,7 @@ static inline int packet_length(struct d
 static void dma_rcv_tasklet (unsigned long data)
 {
 	struct dma_rcv_ctx *d = (struct dma_rcv_ctx*)data;
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = d->ohci;
 	unsigned int split_left, idx, offset, rescount;
 	unsigned char tcode;
 	int length, bytes_left, ack;
@@ -2745,7 +2745,7 @@ static void dma_rcv_tasklet (unsigned lo
 static void dma_trm_tasklet (unsigned long data)
 {
 	struct dma_trm_ctx *d = (struct dma_trm_ctx*)data;
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = d->ohci;
 	struct hpsb_packet *packet, *ptmp;
 	unsigned long flags;
 	u32 status, ack;


-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/




