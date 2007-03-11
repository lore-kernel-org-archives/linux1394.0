Date: Sun, 11 Mar 2007 22:46:07 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 04/11] ieee1394: ohci1394: adjust whitespace
In-Reply-To: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
Message-ID: <tkrat.6fb81f78c0bb7656@s5r6.in-berlin.de>
References: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This partially adjusts to coding style.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

 drivers/ieee1394/ohci1394.c |   85 +++++++++++++++++-------------------
 1 file changed, 42 insertions(+), 43 deletions(-)


Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c
+++ linux/drivers/ieee1394/ohci1394.c
@@ -221,7 +221,7 @@ static u8 get_phy_reg(struct ti_ohci *oh
 	unsigned long flags;
 	quadlet_t r;
 
-	spin_lock_irqsave (&ohci->phy_reg_lock, flags);
+	spin_lock_irqsave(&ohci->phy_reg_lock, flags);
 
 	reg_write(ohci, OHCI1394_PhyControl, (addr << 8) | 0x00008000);
 
@@ -235,10 +235,10 @@ static u8 get_phy_reg(struct ti_ohci *oh
 	r = reg_read(ohci, OHCI1394_PhyControl);
 
 	if (i >= OHCI_LOOP_COUNT)
-		PRINT (KERN_ERR, "Get PHY Reg timeout [0x%08x/0x%08x/%d]",
-		       r, r & 0x80000000, i);
+		PRINT(KERN_ERR, "Get PHY Reg timeout [0x%08x/0x%08x/%d]",
+		      r, r & 0x80000000, i);
 
-	spin_unlock_irqrestore (&ohci->phy_reg_lock, flags);
+	spin_unlock_irqrestore(&ohci->phy_reg_lock, flags);
 
 	return (r & 0x00ff0000) >> 16;
 }
@@ -249,7 +249,7 @@ static void set_phy_reg(struct ti_ohci *
 	unsigned long flags;
 	u32 r = 0;
 
-	spin_lock_irqsave (&ohci->phy_reg_lock, flags);
+	spin_lock_irqsave(&ohci->phy_reg_lock, flags);
 
 	reg_write(ohci, OHCI1394_PhyControl, (addr << 8) | data | 0x00004000);
 
@@ -262,10 +262,10 @@ static void set_phy_reg(struct ti_ohci *
 	}
 
 	if (i == OHCI_LOOP_COUNT)
-		PRINT (KERN_ERR, "Set PHY Reg timeout [0x%08x/0x%08x/%d]",
-		       r, r & 0x00004000, i);
+		PRINT(KERN_ERR, "Set PHY Reg timeout [0x%08x/0x%08x/%d]",
+		      r, r & 0x00004000, i);
 
-	spin_unlock_irqrestore (&ohci->phy_reg_lock, flags);
+	spin_unlock_irqrestore(&ohci->phy_reg_lock, flags);
 
 	return;
 }
@@ -305,7 +305,7 @@ static void handle_selfid(struct ti_ohci
 
 		/* Tip by James Goodwin <jamesg@Filanet.com>:
 		 * We had an error, generate another bus reset in response.  */
-		if (ohci->self_id_errors<OHCI1394_MAX_SELF_ID_ERRORS) {
+		if (ohci->self_id_errors < OHCI1394_MAX_SELF_ID_ERRORS) {
 			set_phy_reg_mask (ohci, 1, 0x40);
 			ohci->self_id_errors++;
 		} else {
@@ -331,10 +331,10 @@ static void handle_selfid(struct ti_ohci
 		}
 
 		if (q0 == ~q1) {
-			DBGMSG ("SelfID packet 0x%x received", q0);
+			DBGMSG("SelfID packet 0x%x received", q0);
 			hpsb_selfid_received(host, cpu_to_be32(q0));
 			if (((q0 & 0x3f000000) >> 24) == phyid)
-				DBGMSG ("SelfID for this node is 0x%08x", q0);
+				DBGMSG("SelfID for this node is 0x%08x", q0);
 		} else {
 			PRINT(KERN_ERR,
 			      "SelfID is inconsistent [0x%08x/0x%08x]", q0, q1);
@@ -348,7 +348,8 @@ static void handle_selfid(struct ti_ohci
 	return;
 }
 
-static void ohci_soft_reset(struct ti_ohci *ohci) {
+static void ohci_soft_reset(struct ti_ohci *ohci)
+{
 	int i;
 
 	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_softReset);
@@ -358,7 +359,7 @@ static void ohci_soft_reset(struct ti_oh
 			break;
 		mdelay(1);
 	}
-	DBGMSG ("Soft reset finished");
+	DBGMSG("Soft reset finished");
 }
 
 
@@ -370,7 +371,7 @@ static void initialize_dma_rcv_ctx(struc
 
 	ohci1394_stop_context(ohci, d->ctrlClear, NULL);
 
-	for (i=0; i<d->num_desc; i++) {
+	for (i = 0; i < d->num_desc; i++) {
 		u32 c;
 
 		c = DMA_CTL_INPUT_MORE | DMA_CTL_UPDATE | DMA_CTL_BRANCH;
@@ -448,17 +449,13 @@ static void initialize_dma_trm_ctx(struc
 /* Count the number of available iso contexts */
 static int get_nb_iso_ctx(struct ti_ohci *ohci, int reg)
 {
-	int i,ctx=0;
+	int i, ctx = 0;
 	u32 tmp;
 
 	reg_write(ohci, reg, 0xffffffff);
 	tmp = reg_read(ohci, reg);
-
-	DBGMSG("Iso contexts reg: %08x implemented: %08x", reg, tmp);
-
-	/* Count the number of contexts */
-	for (i=0; i<32; i++) {
-	    	if (tmp & 1) ctx++;
+	for (i = 0; i < 32; i++) {
+		ctx += tmp & 1;
 		tmp >>= 1;
 	}
 	return ctx;
@@ -516,8 +513,8 @@ static void ohci_initialize(struct ti_oh
 
 	/* Now get our max packet size */
 	ohci->max_packet_size =
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
-		
+		1 << (((reg_read(ohci, OHCI1394_BusOptions) >> 12) & 0xf) + 1);
+
 	/* Don't accept phy packets into AR request context */
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
 
@@ -536,7 +533,7 @@ static void ohci_initialize(struct ti_oh
 	/* Initialize AT dma */
 	initialize_dma_trm_ctx(&ohci->at_req_context);
 	initialize_dma_trm_ctx(&ohci->at_resp_context);
-	
+
 	/* Initialize IR Legacy DMA channel mask */
 	ohci->ir_legacy_channels = 0;
 
@@ -668,12 +665,12 @@ static void insert_packet(struct ti_ohci
 		 */
 		cycleTimer = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
 		d->prg_cpu[idx]->begin.status = cpu_to_le32(
-			(((((cycleTimer>>25)&0x7)+1)&0x7)<<13) |
-			((cycleTimer&0x01fff000)>>12));
+			(((((cycleTimer >> 25) & 0x7) + 1) & 0x7) << 13) |
+			((cycleTimer & 0x01fff000) >> 12));
 
 		DBGMSG("cycleTimer: %08x timeStamp: %08x",
 		       cycleTimer, d->prg_cpu[idx]->begin.status);
-	} else 
+	} else
 		d->prg_cpu[idx]->begin.status = 0;
 
         if ( (packet->type == hpsb_async) || (packet->type == hpsb_raw) ) {
@@ -809,7 +806,7 @@ static void insert_packet(struct ti_ohci
                        d->prg_cpu[idx]->end.branchAddress,
                        d->prg_cpu[idx]->end.status);
                 if (d->branchAddrPtr)
-  		        *(d->branchAddrPtr) = cpu_to_le32(d->prg_bus[idx] | 0x3);
+			*(d->branchAddrPtr) = cpu_to_le32(d->prg_bus[idx] | 0x3);
                 d->branchAddrPtr = &(d->prg_cpu[idx]->end.branchAddress);
         }
 	d->free_prgs--;
@@ -922,13 +919,13 @@ static int ohci_transmit(struct hpsb_hos
 	else
 		d = &ohci->at_req_context;
 
-	spin_lock_irqsave(&d->lock,flags);
+	spin_lock_irqsave(&d->lock, flags);
 
 	list_add_tail(&packet->driver_list, &d->pending_list);
 
 	dma_trm_flush(ohci, d);
 
-	spin_unlock_irqrestore(&d->lock,flags);
+	spin_unlock_irqrestore(&d->lock, flags);
 
 	return 0;
 }
@@ -1561,7 +1558,7 @@ static void ohci_iso_recv_release_block(
 
 	struct dma_cmd *next = &recv->block[next_i];
 	struct dma_cmd *prev = &recv->block[prev_i];
-	
+
 	/* ignore out-of-range requests */
 	if ((block < 0) || (block > recv->nblocks))
 		return;
@@ -2551,7 +2548,7 @@ static void insert_dma_buffer(struct dma
 	/* To avoid a race, ensure 1394 interface hardware sees the inserted
 	 * context program descriptors before it sees the wakeup bit set. */
 	wmb();
-	
+
 	/* wake up the dma context if necessary */
 	if (!(reg_read(ohci, d->ctrlSet) & 0x400)) {
 		PRINT(KERN_INFO,
@@ -2602,7 +2599,7 @@ static inline int packet_length(struct d
 }
 
 /* Tasklet that processes dma receive buffers */
-static void dma_rcv_tasklet (unsigned long data)
+static void dma_rcv_tasklet(unsigned long data)
 {
 	struct dma_rcv_ctx *d = (struct dma_rcv_ctx*)data;
 	struct ti_ohci *ohci = d->ohci;
@@ -2728,7 +2725,7 @@ static void dma_rcv_tasklet (unsigned lo
 			       d->ctx);
 #endif
 
-	       	rescount = le32_to_cpu(d->prg_cpu[idx]->status) & 0xffff;
+		rescount = le32_to_cpu(d->prg_cpu[idx]->status) & 0xffff;
 
 		bytes_left = d->buf_size - rescount - offset;
 
@@ -2741,7 +2738,7 @@ static void dma_rcv_tasklet (unsigned lo
 }
 
 /* Bottom half that processes sent packets */
-static void dma_trm_tasklet (unsigned long data)
+static void dma_trm_tasklet(unsigned long data)
 {
 	struct dma_trm_ctx *d = (struct dma_trm_ctx*)data;
 	struct ti_ohci *ohci = d->ohci;
@@ -2895,7 +2892,7 @@ static void free_dma_rcv_ctx(struct dma_
 	DBGMSG("Freeing dma_rcv_ctx %d", d->ctx);
 
 	if (d->buf_cpu) {
-		for (i=0; i<d->num_desc; i++)
+		for (i = 0; i < d->num_desc; i++)
 			if (d->buf_cpu[i] && d->buf_bus[i]) {
 				pci_free_consistent(
 					ohci->dev, d->buf_size,
@@ -2906,7 +2903,7 @@ static void free_dma_rcv_ctx(struct dma_
 		kfree(d->buf_bus);
 	}
 	if (d->prg_cpu) {
-		for (i=0; i<d->num_desc; i++)
+		for (i = 0; i < d->num_desc; i++)
 			if (d->prg_cpu[i] && d->prg_bus[i]) {
 				pci_pool_free(d->prg_pool, d->prg_cpu[i], d->prg_bus[i]);
 				OHCI_DMA_FREE("consistent dma_rcv prg[%d]", i);
@@ -2968,7 +2965,7 @@ alloc_dma_rcv_ctx(struct ti_ohci *ohci, 
 		free_dma_rcv_ctx(d);
 		return -ENOMEM;
 	}
-	
+
 	len = sprintf(pool_name, "ohci1394_rcv_prg");
 	sprintf(pool_name+len, "%d", num_allocs);
 	d->prg_pool = pci_pool_create(pool_name, ohci->dev,
@@ -3039,7 +3036,7 @@ static void free_dma_trm_ctx(struct dma_
 	DBGMSG("Freeing dma_trm_ctx %d", d->ctx);
 
 	if (d->prg_cpu) {
-		for (i=0; i<d->num_desc; i++)
+		for (i = 0; i < d->num_desc; i++)
 			if (d->prg_cpu[i] && d->prg_bus[i]) {
 				pci_pool_free(d->prg_pool, d->prg_cpu[i], d->prg_bus[i]);
 				OHCI_DMA_FREE("pool dma_trm prg[%d]", i);
@@ -3211,7 +3208,8 @@ static int __devinit ohci1394_pci_probe(
         pci_set_master(dev);
 
 	host = hpsb_alloc_host(&ohci1394_driver, sizeof(struct ti_ohci), &dev->dev);
-	if (!host) FAIL(-ENOMEM, "Failed to allocate host structure");
+	if (!host)
+		FAIL(-ENOMEM, "Failed to allocate host structure");
 
 	ohci = host->hostdata;
 	ohci->dev = dev;
@@ -3641,7 +3639,7 @@ static struct pci_driver ohci1394_pci_dr
 /* returns zero if successful, one if DMA context is locked up */
 int ohci1394_stop_context(struct ti_ohci *ohci, int reg, char *msg)
 {
-	int i=0;
+	int i = 0;
 
 	/* stop the channel program if it's still running */
 	reg_write(ohci, reg, 0x8000);
@@ -3649,14 +3647,15 @@ int ohci1394_stop_context(struct ti_ohci
 	/* Wait until it effectively stops */
 	while (reg_read(ohci, reg) & 0x400) {
 		i++;
-		if (i>5000) {
+		if (i > 5000) {
 			PRINT(KERN_ERR,
 			      "Runaway loop while stopping context: %s...", msg ? msg : "");
 			return 1;
 		}
 		udelay(10);
 	}
-	if (msg) PRINT(KERN_ERR, "%s: dma prg stopped", msg);
+	if (msg)
+		PRINT(KERN_ERR, "%s: dma prg stopped", msg);
 	return 0;
 }
 


-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/




