Subject: Re: [PATCH] ohci1394: dma_pool_destroy while in_atomic() &&
	irqs_disabled()
From: Parag Warudkar <kernel-stuff@comcast.net>
In-Reply-To: <1108180477.30605.7.camel@localhost.localdomain>
References: <41FD498C.9000708@comcast.net>
	 <20050130131723.781991d3.akpm@osdl.org> <41FD6478.9040404@comcast.net>
	 <20050130150224.33299170.akpm@osdl.org> <41FD8796.2020509@comcast.net>
	 <1108136133.4149.3.camel@kino.dennedy.org>
	 <20050211184307.GQ16141@conscoop.ottawa.on.ca>
	 <1108180477.30605.7.camel@localhost.localdomain>
Content-Type: multipart/mixed; boundary="=-UbDyivqTaeKBZpr/THiW"
Message-Id: <1108180686.30605.11.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 13 17:35:15 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Dan Dennedy <dan@dennedy.org>, Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-UbDyivqTaeKBZpr/THiW
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Duh.. Forgot to attach patch. Here it goes.

Parag

On Fri, 2005-02-11 at 22:54 -0500, Parag Warudkar wrote:
> Jody,
> This happens every time you connect a device which ends up doing
> ISO_LISTEN_CHANNEL. We fixed the device disconnect case in -mm recently.
> 
> I had sent you and Andrew an alternative patch which fixes this
> dma_pool_create case as well as the dma_pool_destroy case, albeit with a
> disadvantage - The patch does pre-allocation of the IR Legacy DMA in
> _pci_probe and deallocates it in _pci_remove. However I am not truly
> happy with it since it possibly wastes 200K of memory for people who
> don't have devices which need it.
> 
> As I said earlier, I think the way to fix this is via schedule_work
> similar to the disconnect case, but it involves good amount of code
> change. I am working on it - any better ideas most welcome.
> 
> Dan - Can you try the attached patch - on top current -mm1? (It's pretty
> no brainer that it will fix both cases but two testing heads are better
> than one.. :)
> 
> Thanks
> 
> Parag
> 
> On Fri, 2005-02-11 at 13:43 -0500, Jody McIntyre wrote:
> > On Fri, Feb 11, 2005 at 10:35:33AM -0500, Dan Dennedy wrote:
> > 
> > > I am testing this patch in the same manner as you: exiting Kino capture.
> > > I am getting a similar error in a different location. Can you look into
> > > it, please?
> > > 
> > > Debug: sleeping function called from invalid context at mm/slab.c:2082
> > > in_atomic():1, irqs_disabled():1
> > >  [<c0119eb1>] __might_sleep+0xa1/0xc0
> > >  [<c0144914>] kmem_cache_alloc+0x64/0x80
> > >  [<c037f07b>] dma_pool_create+0x7b/0x190
> > >  [<e09ede32>] alloc_dma_rcv_ctx+0x1a2/0x400 [ohci1394]
> > >  [<e09eb239>] ohci_devctl+0x3d9/0x640 [ohci1394]
> > >  [<e0bc5d4e>] handle_iso_listen+0xee/0x160 [raw1394]
> > >  [<e0bc878e>] state_connected+0x2de/0x2f0 [raw1394]
> > >  [<e0bc884e>] raw1394_write+0xae/0xe0 [raw1394]
> > >  [<c015c80c>] vfs_write+0x14c/0x160
> > >  [<c015c8f1>] sys_write+0x51/0x80
> > >  [<c0102a39>] sysenter_past_esp+0x52/0x75
> > 
> > Does this happen on exit or on startup?  Looks like allocation problems,
> > which will be harder to fix, since you can't return to userland until
> > the allocation is complete.  AFAICT the correct fix is to use
> > finer-grained locks, hold them for less time, and not use _irq or
> > _irqsave unless necessary.  host_info_lock, in particular, is held for
> > far too long.
> > 
> > Jody
> > 
> > > 
> > > 
> > > 
> > > 
> > > -------------------------------------------------------
> > > SF email is sponsored by - The IT Product Guide
> > > Read honest & candid reviews on hundreds of IT Products from real users.
> > > Discover which products truly live up to the hype. Start reading now.
> > > http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> > > _______________________________________________
> > > mailing list linux1394-devel@lists.sourceforge.net
> > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > 

--=-UbDyivqTaeKBZpr/THiW
Content-Disposition: attachment; filename=ohci1394.c.patch
Content-Type: text/x-patch; name=ohci1394.c.patch; charset=utf-8
Content-Transfer-Encoding: 7bit

--- drivers/ieee1394/ohci1394.c.orig	2005-02-05 21:09:16.000000000 -0500
+++ drivers/ieee1394/ohci1394.c	2005-02-06 01:13:07.000000000 -0500
@@ -161,13 +161,9 @@
 /* print card specific information */
 #define PRINT(level, fmt, args...) \
 printk(level "%s: fw-host%d: " fmt "\n" , OHCI1394_DRIVER_NAME, ohci->host->id , ## args)
- 
-/* Instruct free_dma_rcv_ctx how to free dma pools */
-#define OHCI_FREE_DMA_CTX_DIRECT 0
-#define OHCI_FREE_DMA_CTX_DELAYED 1
 
 static char version[] __devinitdata =
-	"$Rev: 1223 $ Ben Collins <bcollins@debian.org>";
+    "$Rev: 1223 $ Ben Collins <bcollins@debian.org>";
 
 /* Module Parameters */
 static int phys_dma = 1;
@@ -179,10 +175,10 @@
 
 static int alloc_dma_rcv_ctx(struct ti_ohci *ohci, struct dma_rcv_ctx *d,
 			     enum context_type type, int ctx, int num_desc,
-			     int buf_size, int split_buf_size, int context_base);
+			     int buf_size, int split_buf_size,
+			     int context_base);
 static void stop_dma_rcv_ctx(struct dma_rcv_ctx *d);
-static void free_dma_rcv_ctx(struct dma_rcv_ctx *d , int method,
-                             struct work_struct* work);
+static void free_dma_rcv_ctx(struct dma_rcv_ctx *d);
 
 static int alloc_dma_trm_ctx(struct ti_ohci *ohci, struct dma_trm_ctx *d,
 			     enum context_type type, int ctx, int num_desc,
@@ -190,27 +186,24 @@
 
 static void ohci1394_pci_remove(struct pci_dev *pdev);
 
-static void ohci_free_irlc_pci_pool(void* data);
-
 #ifndef __LITTLE_ENDIAN
-static unsigned hdr_sizes[] =
-{
-	3,	/* TCODE_WRITEQ */
-	4,	/* TCODE_WRITEB */
-	3,	/* TCODE_WRITE_RESPONSE */
-	0,	/* ??? */
-	3,	/* TCODE_READQ */
-	4,	/* TCODE_READB */
-	3,	/* TCODE_READQ_RESPONSE */
-	4,	/* TCODE_READB_RESPONSE */
-	1,	/* TCODE_CYCLE_START (???) */
-	4,	/* TCODE_LOCK_REQUEST */
-	2,	/* TCODE_ISO_DATA */
-	4,	/* TCODE_LOCK_RESPONSE */
+static unsigned hdr_sizes[] = {
+	3,			/* TCODE_WRITEQ */
+	4,			/* TCODE_WRITEB */
+	3,			/* TCODE_WRITE_RESPONSE */
+	0,			/* ??? */
+	3,			/* TCODE_READQ */
+	4,			/* TCODE_READB */
+	3,			/* TCODE_READQ_RESPONSE */
+	4,			/* TCODE_READB_RESPONSE */
+	1,			/* TCODE_CYCLE_START (???) */
+	4,			/* TCODE_LOCK_REQUEST */
+	2,			/* TCODE_ISO_DATA */
+	4,			/* TCODE_LOCK_RESPONSE */
 };
 
 /* Swap headers */
-static inline void packet_swab(quadlet_t *data, int tcode)
+static inline void packet_swab(quadlet_t * data, int tcode)
 {
 	size_t size = hdr_sizes[tcode];
 
@@ -223,7 +216,7 @@
 #else
 /* Don't waste cycles on same sex byte swaps */
 #define packet_swab(w,x)
-#endif /* !LITTLE_ENDIAN */
+#endif				/* !LITTLE_ENDIAN */
 
 /***********************************
  * IEEE-1394 functionality section *
@@ -235,7 +228,7 @@
 	unsigned long flags;
 	quadlet_t r;
 
-	spin_lock_irqsave (&ohci->phy_reg_lock, flags);
+	spin_lock_irqsave(&ohci->phy_reg_lock, flags);
 
 	reg_write(ohci, OHCI1394_PhyControl, (addr << 8) | 0x00008000);
 
@@ -249,10 +242,10 @@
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
@@ -263,7 +256,7 @@
 	unsigned long flags;
 	u32 r = 0;
 
-	spin_lock_irqsave (&ohci->phy_reg_lock, flags);
+	spin_lock_irqsave(&ohci->phy_reg_lock, flags);
 
 	reg_write(ohci, OHCI1394_PhyControl, (addr << 8) | data | 0x00004000);
 
@@ -276,10 +269,10 @@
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
@@ -289,18 +282,18 @@
 {
 	u8 old;
 
-	old = get_phy_reg (ohci, addr);
+	old = get_phy_reg(ohci, addr);
 	old |= data;
-	set_phy_reg (ohci, addr, old);
+	set_phy_reg(ohci, addr, old);
 
 	return;
 }
 
 static void handle_selfid(struct ti_ohci *ohci, struct hpsb_host *host,
-				int phyid, int isroot)
+			  int phyid, int isroot)
 {
 	quadlet_t *q = ohci->selfid_buf_cpu;
-	quadlet_t self_id_count=reg_read(ohci, OHCI1394_SelfIDCount);
+	quadlet_t self_id_count = reg_read(ohci, OHCI1394_SelfIDCount);
 	size_t size;
 	quadlet_t q0, q1;
 
@@ -319,8 +312,8 @@
 
 		/* Tip by James Goodwin <jamesg@Filanet.com>:
 		 * We had an error, generate another bus reset in response.  */
-		if (ohci->self_id_errors<OHCI1394_MAX_SELF_ID_ERRORS) {
-			set_phy_reg_mask (ohci, 1, 0x40);
+		if (ohci->self_id_errors < OHCI1394_MAX_SELF_ID_ERRORS) {
+			set_phy_reg_mask(ohci, 1, 0x40);
 			ohci->self_id_errors++;
 		} else {
 			PRINT(KERN_ERR,
@@ -345,10 +338,10 @@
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
@@ -362,29 +355,31 @@
 	return;
 }
 
-static void ohci_soft_reset(struct ti_ohci *ohci) {
+static void ohci_soft_reset(struct ti_ohci *ohci)
+{
 	int i;
 
 	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_softReset);
 
 	for (i = 0; i < OHCI_LOOP_COUNT; i++) {
-		if (!(reg_read(ohci, OHCI1394_HCControlSet) & OHCI1394_HCControl_softReset))
+		if (!
+		    (reg_read(ohci, OHCI1394_HCControlSet) &
+		     OHCI1394_HCControl_softReset))
 			break;
 		mdelay(1);
 	}
-	DBGMSG ("Soft reset finished");
+	DBGMSG("Soft reset finished");
 }
 
-
 /* Generate the dma receive prgs and start the context */
 static void initialize_dma_rcv_ctx(struct dma_rcv_ctx *d, int generate_irq)
 {
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = (struct ti_ohci *)(d->ohci);
 	int i;
 
 	ohci1394_stop_context(ohci, d->ctrlClear, NULL);
 
-	for (i=0; i<d->num_desc; i++) {
+	for (i = 0; i < d->num_desc; i++) {
 		u32 c;
 
 		c = DMA_CTL_INPUT_MORE | DMA_CTL_UPDATE | DMA_CTL_BRANCH;
@@ -396,18 +391,18 @@
 		/* End of descriptor list? */
 		if (i + 1 < d->num_desc) {
 			d->prg_cpu[i]->branchAddress =
-				cpu_to_le32((d->prg_bus[i+1] & 0xfffffff0) | 0x1);
+			    cpu_to_le32((d->prg_bus[i + 1] & 0xfffffff0) | 0x1);
 		} else {
 			d->prg_cpu[i]->branchAddress =
-				cpu_to_le32((d->prg_bus[0] & 0xfffffff0));
+			    cpu_to_le32((d->prg_bus[0] & 0xfffffff0));
 		}
 
 		d->prg_cpu[i]->address = cpu_to_le32(d->buf_bus[i]);
 		d->prg_cpu[i]->status = cpu_to_le32(d->buf_size);
 	}
 
-        d->buf_ind = 0;
-        d->buf_offset = 0;
+	d->buf_ind = 0;
+	d->buf_offset = 0;
 
 	if (d->type == DMA_CTX_ISO) {
 		/* Clear contextControl */
@@ -439,15 +434,15 @@
 /* Initialize the dma transmit context */
 static void initialize_dma_trm_ctx(struct dma_trm_ctx *d)
 {
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = (struct ti_ohci *)(d->ohci);
 
 	/* Stop the context */
 	ohci1394_stop_context(ohci, d->ctrlClear, NULL);
 
-        d->prg_ind = 0;
+	d->prg_ind = 0;
 	d->sent_ind = 0;
 	d->free_prgs = d->num_desc;
-        d->branchAddrPtr = NULL;
+	d->branchAddrPtr = NULL;
 	INIT_LIST_HEAD(&d->fifo_list);
 	INIT_LIST_HEAD(&d->pending_list);
 
@@ -462,7 +457,7 @@
 /* Count the number of available iso contexts */
 static int get_nb_iso_ctx(struct ti_ohci *ohci, int reg)
 {
-	int i,ctx=0;
+	int i, ctx = 0;
 	u32 tmp;
 
 	reg_write(ohci, reg, 0xffffffff);
@@ -471,8 +466,9 @@
 	DBGMSG("Iso contexts reg: %08x implemented: %08x", reg, tmp);
 
 	/* Count the number of contexts */
-	for (i=0; i<32; i++) {
-	    	if (tmp & 1) ctx++;
+	for (i = 0; i < 32; i++) {
+		if (tmp & 1)
+			ctx++;
 		tmp >>= 1;
 	}
 	return ctx;
@@ -490,23 +486,25 @@
 
 	/* Put some defaults to these undefined bus options */
 	buf = reg_read(ohci, OHCI1394_BusOptions);
-	buf |=  0xE0000000; /* Enable IRMC, CMC and ISC */
-	buf &= ~0x00ff0000; /* XXX: Set cyc_clk_acc to zero for now */
-	buf &= ~0x18000000; /* Disable PMC and BMC */
+	buf |= 0xE0000000;	/* Enable IRMC, CMC and ISC */
+	buf &= ~0x00ff0000;	/* XXX: Set cyc_clk_acc to zero for now */
+	buf &= ~0x18000000;	/* Disable PMC and BMC */
 	reg_write(ohci, OHCI1394_BusOptions, buf);
 
 	/* Set the bus number */
 	reg_write(ohci, OHCI1394_NodeID, 0x0000ffc0);
 
 	/* Enable posted writes */
-	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_postedWriteEnable);
+	reg_write(ohci, OHCI1394_HCControlSet,
+		  OHCI1394_HCControl_postedWriteEnable);
 
 	/* Clear link control register */
 	reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);
 
 	/* Enable cycle timer and cycle master and set the IRM
 	 * contender bit in our self ID packets. */
-	reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_CycleTimerEnable |
+	reg_write(ohci, OHCI1394_LinkControlSet,
+		  OHCI1394_LinkControl_CycleTimerEnable |
 		  OHCI1394_LinkControl_CycleMaster);
 	set_phy_reg_mask(ohci, 4, 0xc0);
 
@@ -514,7 +512,8 @@
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->selfid_buf_bus);
 
 	/* enable self-id and phys */
-	reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_RcvSelfID |
+	reg_write(ohci, OHCI1394_LinkControlSet,
+		  OHCI1394_LinkControl_RcvSelfID |
 		  OHCI1394_LinkControl_RcvPhyPkt);
 
 	/* Set the Config ROM mapping register */
@@ -522,14 +521,15 @@
 
 	/* Now get our max packet size */
 	ohci->max_packet_size =
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+	    1 << (((reg_read(ohci, OHCI1394_BusOptions) >> 12) & 0xf) + 1);
 
 	if (ohci->max_packet_size < 512) {
-		HPSB_ERR("warning: Invalid max packet size of %d, setting to 512",
-			     ohci->max_packet_size);
+		HPSB_ERR
+		    ("warning: Invalid max packet size of %d, setting to 512",
+		     ohci->max_packet_size);
 		ohci->max_packet_size = 512;
 	}
-		
+
 	/* Don't accept phy packets into AR request context */
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
 
@@ -549,18 +549,23 @@
 	initialize_dma_trm_ctx(&ohci->at_req_context);
 	initialize_dma_trm_ctx(&ohci->at_resp_context);
 
+	/* Initialize IR Legacy DMA */
+	ohci->ir_legacy_channels = 0;
+	initialize_dma_rcv_ctx(&ohci->ir_legacy_context, 1);
+	DBGMSG("ISO receive legacy context activated");
+
 	/*
 	 * Accept AT requests from all nodes. This probably
 	 * will have to be controlled from the subsystem
 	 * on a per node basis.
 	 */
-	reg_write(ohci,OHCI1394_AsReqFilterHiSet, 0x80000000);
+	reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
 
 	/* Specify AT retries */
 	reg_write(ohci, OHCI1394_ATRetries,
 		  OHCI1394_MAX_AT_REQ_RETRIES |
-		  (OHCI1394_MAX_AT_RESP_RETRIES<<4) |
-		  (OHCI1394_MAX_PHYS_RESP_RETRIES<<8));
+		  (OHCI1394_MAX_AT_RESP_RETRIES << 4) |
+		  (OHCI1394_MAX_PHYS_RESP_RETRIES << 8));
 
 	/* We don't want hardware swapping */
 	reg_write(ohci, OHCI1394_HCControlClear, OHCI1394_HCControl_noByteSwap);
@@ -576,17 +581,16 @@
 		  OHCI1394_respTxComplete |
 		  OHCI1394_reqTxComplete |
 		  OHCI1394_isochRx |
-		  OHCI1394_isochTx |
-		  OHCI1394_cycleInconsistent);
+		  OHCI1394_isochTx | OHCI1394_cycleInconsistent);
 
 	/* Enable link */
 	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_linkEnable);
 
 	buf = reg_read(ohci, OHCI1394_Version);
 #ifndef __sparc__
-	sprintf (irq_buf, "%d", ohci->dev->irq);
+	sprintf(irq_buf, "%d", ohci->dev->irq);
 #else
-	sprintf (irq_buf, "%s", __irq_itoa(ohci->dev->irq));
+	sprintf(irq_buf, "%s", __irq_itoa(ohci->dev->irq));
 #endif
 	PRINT(KERN_INFO, "OHCI-1394 %d.%d (PCI): IRQ=[%s]  "
 	      "MMIO=[%lx-%lx]  Max Packet=[%d]",
@@ -609,9 +613,8 @@
 			set_phy_reg(ohci, 8, status & ~1);
 	}
 
-        /* Serial EEPROM Sanity check. */
-        if ((ohci->max_packet_size < 512) ||
-	    (ohci->max_packet_size > 4096)) {
+	/* Serial EEPROM Sanity check. */
+	if ((ohci->max_packet_size < 512) || (ohci->max_packet_size > 4096)) {
 		/* Serial EEPROM contents are suspect, set a sane max packet
 		 * size and print the raw contents for bug reports if verbose
 		 * debug is enabled. */
@@ -620,9 +623,10 @@
 #endif
 
 		PRINT(KERN_DEBUG, "Serial EEPROM has suspicious values, "
-                      "attempting to setting max_packet_size to 512 bytes");
+		      "attempting to setting max_packet_size to 512 bytes");
 		reg_write(ohci, OHCI1394_BusOptions,
-			  (reg_read(ohci, OHCI1394_BusOptions) & 0xf007) | 0x8002);
+			  (reg_read(ohci, OHCI1394_BusOptions) & 0xf007) |
+			  0x8002);
 		ohci->max_packet_size = 512;
 #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
 		PRINT(KERN_DEBUG, "    EEPROM Present: %d",
@@ -670,151 +674,158 @@
 		 * the 16 lower bits of the status... let's try 1 sec timeout
 		 */
 		cycleTimer = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
-		d->prg_cpu[idx]->begin.status = cpu_to_le32(
-			(((((cycleTimer>>25)&0x7)+1)&0x7)<<13) |
-			((cycleTimer&0x01fff000)>>12));
+		d->prg_cpu[idx]->begin.status = cpu_to_le32((((((cycleTimer >>
+								 25) & 0x7) +
+							       1) & 0x7) << 13)
+							    |
+							    ((cycleTimer &
+							      0x01fff000) >>
+							     12));
 
 		DBGMSG("cycleTimer: %08x timeStamp: %08x",
 		       cycleTimer, d->prg_cpu[idx]->begin.status);
-	} else 
+	} else
 		d->prg_cpu[idx]->begin.status = 0;
 
-        if ( (packet->type == hpsb_async) || (packet->type == hpsb_raw) ) {
+	if ((packet->type == hpsb_async) || (packet->type == hpsb_raw)) {
 
-                if (packet->type == hpsb_raw) {
-			d->prg_cpu[idx]->data[0] = cpu_to_le32(OHCI1394_TCODE_PHY<<4);
-                        d->prg_cpu[idx]->data[1] = cpu_to_le32(packet->header[0]);
-                        d->prg_cpu[idx]->data[2] = cpu_to_le32(packet->header[1]);
-                } else {
-                        d->prg_cpu[idx]->data[0] = packet->speed_code<<16 |
-                                (packet->header[0] & 0xFFFF);
+		if (packet->type == hpsb_raw) {
+			d->prg_cpu[idx]->data[0] =
+			    cpu_to_le32(OHCI1394_TCODE_PHY << 4);
+			d->prg_cpu[idx]->data[1] =
+			    cpu_to_le32(packet->header[0]);
+			d->prg_cpu[idx]->data[2] =
+			    cpu_to_le32(packet->header[1]);
+		} else {
+			d->prg_cpu[idx]->data[0] = packet->speed_code << 16 |
+			    (packet->header[0] & 0xFFFF);
 
 			if (packet->tcode == TCODE_ISO_DATA) {
 				/* Sending an async stream packet */
-				d->prg_cpu[idx]->data[1] = packet->header[0] & 0xFFFF0000;
+				d->prg_cpu[idx]->data[1] =
+				    packet->header[0] & 0xFFFF0000;
 			} else {
 				/* Sending a normal async request or response */
 				d->prg_cpu[idx]->data[1] =
-					(packet->header[1] & 0xFFFF) |
-					(packet->header[0] & 0xFFFF0000);
+				    (packet->header[1] & 0xFFFF) |
+				    (packet->header[0] & 0xFFFF0000);
 				d->prg_cpu[idx]->data[2] = packet->header[2];
 				d->prg_cpu[idx]->data[3] = packet->header[3];
 			}
 			packet_swab(d->prg_cpu[idx]->data, packet->tcode);
-                }
+		}
 
-                if (packet->data_size) { /* block transmit */
-			if (packet->tcode == TCODE_STREAM_DATA){
+		if (packet->data_size) {	/* block transmit */
+			if (packet->tcode == TCODE_STREAM_DATA) {
 				d->prg_cpu[idx]->begin.control =
-					cpu_to_le32(DMA_CTL_OUTPUT_MORE |
-						    DMA_CTL_IMMEDIATE | 0x8);
+				    cpu_to_le32(DMA_CTL_OUTPUT_MORE |
+						DMA_CTL_IMMEDIATE | 0x8);
 			} else {
 				d->prg_cpu[idx]->begin.control =
-					cpu_to_le32(DMA_CTL_OUTPUT_MORE |
-						    DMA_CTL_IMMEDIATE | 0x10);
+				    cpu_to_le32(DMA_CTL_OUTPUT_MORE |
+						DMA_CTL_IMMEDIATE | 0x10);
 			}
-                        d->prg_cpu[idx]->end.control =
-                                cpu_to_le32(DMA_CTL_OUTPUT_LAST |
-					    DMA_CTL_IRQ |
-					    DMA_CTL_BRANCH |
-					    packet->data_size);
-                        /*
-                         * Check that the packet data buffer
-                         * does not cross a page boundary.
+			d->prg_cpu[idx]->end.control =
+			    cpu_to_le32(DMA_CTL_OUTPUT_LAST |
+					DMA_CTL_IRQ |
+					DMA_CTL_BRANCH | packet->data_size);
+			/*
+			 * Check that the packet data buffer
+			 * does not cross a page boundary.
 			 *
 			 * XXX Fix this some day. eth1394 seems to trigger
 			 * it, but ignoring it doesn't seem to cause a
 			 * problem.
-                         */
+			 */
 #if 0
-                        if (cross_bound((unsigned long)packet->data,
-                                        packet->data_size)>0) {
-                                /* FIXME: do something about it */
-                                PRINT(KERN_ERR,
-                                      "%s: packet data addr: %p size %Zd bytes "
-                                      "cross page boundary", __FUNCTION__,
-                                      packet->data, packet->data_size);
-                        }
+			if (cross_bound((unsigned long)packet->data,
+					packet->data_size) > 0) {
+				/* FIXME: do something about it */
+				PRINT(KERN_ERR,
+				      "%s: packet data addr: %p size %Zd bytes "
+				      "cross page boundary", __FUNCTION__,
+				      packet->data, packet->data_size);
+			}
 #endif
-                        d->prg_cpu[idx]->end.address = cpu_to_le32(
-                                pci_map_single(ohci->dev, packet->data,
-                                               packet->data_size,
-                                               PCI_DMA_TODEVICE));
+			d->prg_cpu[idx]->end.address =
+			    cpu_to_le32(pci_map_single
+					(ohci->dev, packet->data,
+					 packet->data_size, PCI_DMA_TODEVICE));
 			OHCI_DMA_ALLOC("single, block transmit packet");
 
-                        d->prg_cpu[idx]->end.branchAddress = 0;
-                        d->prg_cpu[idx]->end.status = 0;
-                        if (d->branchAddrPtr)
-                                *(d->branchAddrPtr) =
-					cpu_to_le32(d->prg_bus[idx] | 0x3);
-                        d->branchAddrPtr =
-                                &(d->prg_cpu[idx]->end.branchAddress);
-                } else { /* quadlet transmit */
-                        if (packet->type == hpsb_raw)
-                                d->prg_cpu[idx]->begin.control =
-					cpu_to_le32(DMA_CTL_OUTPUT_LAST |
-						    DMA_CTL_IMMEDIATE |
-						    DMA_CTL_IRQ |
-						    DMA_CTL_BRANCH |
-						    (packet->header_size + 4));
-                        else
-                                d->prg_cpu[idx]->begin.control =
-					cpu_to_le32(DMA_CTL_OUTPUT_LAST |
-						    DMA_CTL_IMMEDIATE |
-						    DMA_CTL_IRQ |
-						    DMA_CTL_BRANCH |
-						    packet->header_size);
-
-                        if (d->branchAddrPtr)
-                                *(d->branchAddrPtr) =
-					cpu_to_le32(d->prg_bus[idx] | 0x2);
-                        d->branchAddrPtr =
-                                &(d->prg_cpu[idx]->begin.branchAddress);
-                }
-
-        } else { /* iso packet */
-                d->prg_cpu[idx]->data[0] = packet->speed_code<<16 |
-                        (packet->header[0] & 0xFFFF);
-                d->prg_cpu[idx]->data[1] = packet->header[0] & 0xFFFF0000;
+			d->prg_cpu[idx]->end.branchAddress = 0;
+			d->prg_cpu[idx]->end.status = 0;
+			if (d->branchAddrPtr)
+				*(d->branchAddrPtr) =
+				    cpu_to_le32(d->prg_bus[idx] | 0x3);
+			d->branchAddrPtr =
+			    &(d->prg_cpu[idx]->end.branchAddress);
+		} else {	/* quadlet transmit */
+			if (packet->type == hpsb_raw)
+				d->prg_cpu[idx]->begin.control =
+				    cpu_to_le32(DMA_CTL_OUTPUT_LAST |
+						DMA_CTL_IMMEDIATE |
+						DMA_CTL_IRQ |
+						DMA_CTL_BRANCH |
+						(packet->header_size + 4));
+			else
+				d->prg_cpu[idx]->begin.control =
+				    cpu_to_le32(DMA_CTL_OUTPUT_LAST |
+						DMA_CTL_IMMEDIATE |
+						DMA_CTL_IRQ |
+						DMA_CTL_BRANCH |
+						packet->header_size);
+
+			if (d->branchAddrPtr)
+				*(d->branchAddrPtr) =
+				    cpu_to_le32(d->prg_bus[idx] | 0x2);
+			d->branchAddrPtr =
+			    &(d->prg_cpu[idx]->begin.branchAddress);
+		}
+
+	} else {		/* iso packet */
+		d->prg_cpu[idx]->data[0] = packet->speed_code << 16 |
+		    (packet->header[0] & 0xFFFF);
+		d->prg_cpu[idx]->data[1] = packet->header[0] & 0xFFFF0000;
 		packet_swab(d->prg_cpu[idx]->data, packet->tcode);
 
-                d->prg_cpu[idx]->begin.control =
-			cpu_to_le32(DMA_CTL_OUTPUT_MORE |
-				    DMA_CTL_IMMEDIATE | 0x8);
-                d->prg_cpu[idx]->end.control =
-			cpu_to_le32(DMA_CTL_OUTPUT_LAST |
-				    DMA_CTL_UPDATE |
-				    DMA_CTL_IRQ |
-				    DMA_CTL_BRANCH |
-				    packet->data_size);
-                d->prg_cpu[idx]->end.address = cpu_to_le32(
-				pci_map_single(ohci->dev, packet->data,
-				packet->data_size, PCI_DMA_TODEVICE));
+		d->prg_cpu[idx]->begin.control =
+		    cpu_to_le32(DMA_CTL_OUTPUT_MORE | DMA_CTL_IMMEDIATE | 0x8);
+		d->prg_cpu[idx]->end.control =
+		    cpu_to_le32(DMA_CTL_OUTPUT_LAST |
+				DMA_CTL_UPDATE |
+				DMA_CTL_IRQ |
+				DMA_CTL_BRANCH | packet->data_size);
+		d->prg_cpu[idx]->end.address =
+		    cpu_to_le32(pci_map_single
+				(ohci->dev, packet->data, packet->data_size,
+				 PCI_DMA_TODEVICE));
 		OHCI_DMA_ALLOC("single, iso transmit packet");
 
-                d->prg_cpu[idx]->end.branchAddress = 0;
-                d->prg_cpu[idx]->end.status = 0;
-                DBGMSG("Iso xmit context info: header[%08x %08x]\n"
-                       "                       begin=%08x %08x %08x %08x\n"
-                       "                             %08x %08x %08x %08x\n"
-                       "                       end  =%08x %08x %08x %08x",
-                       d->prg_cpu[idx]->data[0], d->prg_cpu[idx]->data[1],
-                       d->prg_cpu[idx]->begin.control,
-                       d->prg_cpu[idx]->begin.address,
-                       d->prg_cpu[idx]->begin.branchAddress,
-                       d->prg_cpu[idx]->begin.status,
-                       d->prg_cpu[idx]->data[0],
-                       d->prg_cpu[idx]->data[1],
-                       d->prg_cpu[idx]->data[2],
-                       d->prg_cpu[idx]->data[3],
-                       d->prg_cpu[idx]->end.control,
-                       d->prg_cpu[idx]->end.address,
-                       d->prg_cpu[idx]->end.branchAddress,
-                       d->prg_cpu[idx]->end.status);
-                if (d->branchAddrPtr)
-  		        *(d->branchAddrPtr) = cpu_to_le32(d->prg_bus[idx] | 0x3);
-                d->branchAddrPtr = &(d->prg_cpu[idx]->end.branchAddress);
-        }
+		d->prg_cpu[idx]->end.branchAddress = 0;
+		d->prg_cpu[idx]->end.status = 0;
+		DBGMSG("Iso xmit context info: header[%08x %08x]\n"
+		       "                       begin=%08x %08x %08x %08x\n"
+		       "                             %08x %08x %08x %08x\n"
+		       "                       end  =%08x %08x %08x %08x",
+		       d->prg_cpu[idx]->data[0], d->prg_cpu[idx]->data[1],
+		       d->prg_cpu[idx]->begin.control,
+		       d->prg_cpu[idx]->begin.address,
+		       d->prg_cpu[idx]->begin.branchAddress,
+		       d->prg_cpu[idx]->begin.status,
+		       d->prg_cpu[idx]->data[0],
+		       d->prg_cpu[idx]->data[1],
+		       d->prg_cpu[idx]->data[2],
+		       d->prg_cpu[idx]->data[3],
+		       d->prg_cpu[idx]->end.control,
+		       d->prg_cpu[idx]->end.address,
+		       d->prg_cpu[idx]->end.branchAddress,
+		       d->prg_cpu[idx]->end.status);
+		if (d->branchAddrPtr)
+			*(d->branchAddrPtr) =
+			    cpu_to_le32(d->prg_bus[idx] | 0x3);
+		d->branchAddrPtr = &(d->prg_cpu[idx]->end.branchAddress);
+	}
 	d->free_prgs--;
 
 	/* queue the packet in the appropriate context queue */
@@ -857,18 +868,19 @@
 	if (!(reg_read(ohci, d->ctrlSet) & 0x8000)) {
 		u32 nodeId = reg_read(ohci, OHCI1394_NodeID);
 
-		DBGMSG("Starting transmit DMA ctx=%d",d->ctx);
+		DBGMSG("Starting transmit DMA ctx=%d", d->ctx);
 		reg_write(ohci, d->cmdPtr, d->prg_bus[idx] | z);
 
 		/* Check that the node id is valid, and not 63 */
 		if (!(nodeId & 0x80000000) || (nodeId & 0x3f) == 63)
-			PRINT(KERN_ERR, "Running dma failed because Node ID is not valid");
+			PRINT(KERN_ERR,
+			      "Running dma failed because Node ID is not valid");
 		else
 			reg_write(ohci, d->ctrlSet, 0x8000);
 	} else {
 		/* Wake up the dma context if necessary */
 		if (!(reg_read(ohci, d->ctrlSet) & 0x400))
-			DBGMSG("Waking transmit DMA ctx=%d",d->ctx);
+			DBGMSG("Waking transmit DMA ctx=%d", d->ctx);
 
 		/* do this always, to avoid race condition */
 		reg_write(ohci, d->ctrlSet, 0x1000);
@@ -886,15 +898,15 @@
 
 	if (packet->data_size > ohci->max_packet_size) {
 		PRINT(KERN_ERR,
-		      "Transmit packet size %Zd is too big",
-		      packet->data_size);
+		      "Transmit packet size %Zd is too big", packet->data_size);
 		return -EOVERFLOW;
 	}
 
 	/* Decide whether we have an iso, a request, or a response packet */
 	if (packet->type == hpsb_raw)
 		d = &ohci->at_req_context;
-	else if ((packet->tcode == TCODE_ISO_DATA) && (packet->type == hpsb_iso)) {
+	else if ((packet->tcode == TCODE_ISO_DATA)
+		 && (packet->type == hpsb_iso)) {
 		/* The legacy IT DMA context is initialized on first
 		 * use.  However, the alloc cannot be run from
 		 * interrupt context, so we bail out if that is the
@@ -910,7 +922,8 @@
 
 			if (alloc_dma_trm_ctx(ohci, &ohci->it_legacy_context,
 					      DMA_CTX_ISO, 0, IT_NUM_DESC,
-					      OHCI1394_IsoXmitContextBase) < 0) {
+					      OHCI1394_IsoXmitContextBase) <
+			    0) {
 				PRINT(KERN_ERR,
 				      "error initializing legacy IT context");
 				return -ENOMEM;
@@ -925,13 +938,13 @@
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
@@ -949,45 +962,45 @@
 		case SHORT_RESET:
 			phy_reg = get_phy_reg(ohci, 5);
 			phy_reg |= 0x40;
-			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
+			set_phy_reg(ohci, 5, phy_reg);	/* set ISBR */
 			break;
 		case LONG_RESET:
 			phy_reg = get_phy_reg(ohci, 1);
 			phy_reg |= 0x40;
-			set_phy_reg(ohci, 1, phy_reg); /* set IBR */
+			set_phy_reg(ohci, 1, phy_reg);	/* set IBR */
 			break;
 		case SHORT_RESET_NO_FORCE_ROOT:
 			phy_reg = get_phy_reg(ohci, 1);
 			if (phy_reg & 0x80) {
 				phy_reg &= ~0x80;
-				set_phy_reg(ohci, 1, phy_reg); /* clear RHB */
+				set_phy_reg(ohci, 1, phy_reg);	/* clear RHB */
 			}
 
 			phy_reg = get_phy_reg(ohci, 5);
 			phy_reg |= 0x40;
-			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
+			set_phy_reg(ohci, 5, phy_reg);	/* set ISBR */
 			break;
 		case LONG_RESET_NO_FORCE_ROOT:
 			phy_reg = get_phy_reg(ohci, 1);
 			phy_reg &= ~0x80;
 			phy_reg |= 0x40;
-			set_phy_reg(ohci, 1, phy_reg); /* clear RHB, set IBR */
+			set_phy_reg(ohci, 1, phy_reg);	/* clear RHB, set IBR */
 			break;
 		case SHORT_RESET_FORCE_ROOT:
 			phy_reg = get_phy_reg(ohci, 1);
 			if (!(phy_reg & 0x80)) {
 				phy_reg |= 0x80;
-				set_phy_reg(ohci, 1, phy_reg); /* set RHB */
+				set_phy_reg(ohci, 1, phy_reg);	/* set RHB */
 			}
 
 			phy_reg = get_phy_reg(ohci, 5);
 			phy_reg |= 0x40;
-			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
+			set_phy_reg(ohci, 5, phy_reg);	/* set ISBR */
 			break;
 		case LONG_RESET_FORCE_ROOT:
 			phy_reg = get_phy_reg(ohci, 1);
 			phy_reg |= 0xc0;
-			set_phy_reg(ohci, 1, phy_reg); /* set RHB and IBR */
+			set_phy_reg(ohci, 1, phy_reg);	/* set RHB and IBR */
 			break;
 		default:
 			retval = -1;
@@ -1010,14 +1023,14 @@
 		if (arg) {
 			/* check if we are root and other nodes are present */
 			u32 nodeId = reg_read(ohci, OHCI1394_NodeID);
-			if ((nodeId & (1<<30)) && (nodeId & 0x3f)) {
+			if ((nodeId & (1 << 30)) && (nodeId & 0x3f)) {
 				/*
 				 * enable cycleTimer, cycleMaster
 				 */
 				DBGMSG("Cycle master enabled");
 				reg_write(ohci, OHCI1394_LinkControlSet,
-					  OHCI1394_LinkControl_CycleTimerEnable |
-					  OHCI1394_LinkControl_CycleMaster);
+					  OHCI1394_LinkControl_CycleTimerEnable
+					  | OHCI1394_LinkControl_CycleMaster);
 			}
 		} else {
 			/* disable cycleTimer, cycleMaster, cycleSource */
@@ -1035,103 +1048,89 @@
 		break;
 
 	case ISO_LISTEN_CHANNEL:
-        {
-		u64 mask;
+		{
+			u64 mask;
 
-		if (arg<0 || arg>63) {
-			PRINT(KERN_ERR,
-			      "%s: IS0 listen channel %d is out of range",
-			      __FUNCTION__, arg);
-			return -EFAULT;
-		}
+			if (arg < 0 || arg > 63) {
+				PRINT(KERN_ERR,
+				      "%s: IS0 listen channel %d is out of range",
+				      __FUNCTION__, arg);
+				return -EFAULT;
+			}
 
-		/* activate the legacy IR context */
-		if (ohci->ir_legacy_context.ohci == NULL) {
-			if (alloc_dma_rcv_ctx(ohci, &ohci->ir_legacy_context,
-					      DMA_CTX_ISO, 0, IR_NUM_DESC,
-					      IR_BUF_SIZE, IR_SPLIT_BUF_SIZE,
-					      OHCI1394_IsoRcvContextBase) < 0) {
-				PRINT(KERN_ERR, "%s: failed to allocate an IR context",
+			/* activate the legacy IR context */
+			if (ohci->ir_legacy_context.ohci == NULL) {
+				PRINT(KERN_ERR, "%s: No IR context available",
 				      __FUNCTION__);
 				return -ENOMEM;
 			}
-			ohci->ir_legacy_channels = 0;
-			initialize_dma_rcv_ctx(&ohci->ir_legacy_context, 1);
 
-			DBGMSG("ISO receive legacy context activated");
-		}
+			mask = (u64) 0x1 << arg;
 
-		mask = (u64)0x1<<arg;
+			spin_lock_irqsave(&ohci->IR_channel_lock, flags);
 
-                spin_lock_irqsave(&ohci->IR_channel_lock, flags);
+			if (ohci->ISO_channel_usage & mask) {
+				PRINT(KERN_ERR,
+				      "%s: IS0 listen channel %d is already used",
+				      __FUNCTION__, arg);
+				spin_unlock_irqrestore(&ohci->IR_channel_lock,
+						       flags);
+				return -EFAULT;
+			}
+
+			ohci->ISO_channel_usage |= mask;
+			ohci->ir_legacy_channels |= mask;
+
+			if (arg > 31)
+				reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet,
+					  1 << (arg - 32));
+			else
+				reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet,
+					  1 << arg);
 
-		if (ohci->ISO_channel_usage & mask) {
-			PRINT(KERN_ERR,
-			      "%s: IS0 listen channel %d is already used",
-			      __FUNCTION__, arg);
 			spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
-			return -EFAULT;
+			DBGMSG("Listening enabled on channel %d", arg);
+			break;
 		}
-
-		ohci->ISO_channel_usage |= mask;
-		ohci->ir_legacy_channels |= mask;
-
-		if (arg>31)
-			reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet,
-				  1<<(arg-32));
-		else
-			reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet,
-				  1<<arg);
-
-                spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
-                DBGMSG("Listening enabled on channel %d", arg);
-                break;
-        }
 	case ISO_UNLISTEN_CHANNEL:
-        {
-		u64 mask;
-
-		if (arg<0 || arg>63) {
-			PRINT(KERN_ERR,
-			      "%s: IS0 unlisten channel %d is out of range",
-			      __FUNCTION__, arg);
-			return -EFAULT;
-		}
+		{
+			u64 mask;
 
-		mask = (u64)0x1<<arg;
+			if (arg < 0 || arg > 63) {
+				PRINT(KERN_ERR,
+				      "%s: IS0 unlisten channel %d is out of range",
+				      __FUNCTION__, arg);
+				return -EFAULT;
+			}
 
-                spin_lock_irqsave(&ohci->IR_channel_lock, flags);
+			mask = (u64) 0x1 << arg;
 
-		if (!(ohci->ISO_channel_usage & mask)) {
-			PRINT(KERN_ERR,
-			      "%s: IS0 unlisten channel %d is not used",
-			      __FUNCTION__, arg);
-			spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
-			return -EFAULT;
-		}
+			spin_lock_irqsave(&ohci->IR_channel_lock, flags);
 
-		ohci->ISO_channel_usage &= ~mask;
-		ohci->ir_legacy_channels &= ~mask;
+			if (!(ohci->ISO_channel_usage & mask)) {
+				PRINT(KERN_ERR,
+				      "%s: IS0 unlisten channel %d is not used",
+				      __FUNCTION__, arg);
+				spin_unlock_irqrestore(&ohci->IR_channel_lock,
+						       flags);
+				return -EFAULT;
+			}
 
-		if (arg>31)
-			reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear,
-				  1<<(arg-32));
-		else
-			reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear,
-				  1<<arg);
+			ohci->ISO_channel_usage &= ~mask;
+			ohci->ir_legacy_channels &= ~mask;
+
+			if (arg > 31)
+				reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear,
+					  1 << (arg - 32));
+			else
+				reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear,
+					  1 << arg);
 
-                spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
-                DBGMSG("Listening disabled on channel %d", arg);
+			spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
+			DBGMSG("Listening disabled on channel %d", arg);
 
-		if (ohci->ir_legacy_channels == 0) {
-			stop_dma_rcv_ctx(&ohci->ir_legacy_context);
-                        free_dma_rcv_ctx(&ohci->ir_legacy_context,
-                                         OHCI_FREE_DMA_CTX_DELAYED,
-                                         &ohci->irlc_free_dma);
-			DBGMSG("ISO receive legacy context deactivated");
+			break;
 		}
-                break;
-        }
 	default:
 		PRINT_G(KERN_ERR, "ohci_devctl cmd %d not implemented yet",
 			cmd);
@@ -1164,11 +1163,12 @@
 	int task_active;
 
 	enum { BUFFER_FILL_MODE = 0,
-	       PACKET_PER_BUFFER_MODE = 1 } dma_mode;
+		PACKET_PER_BUFFER_MODE = 1
+	} dma_mode;
 
 	/* memory and PCI mapping for the DMA descriptors */
 	struct dma_prog_region prog;
-	struct dma_cmd *block; /* = (struct dma_cmd*) prog.virt */
+	struct dma_cmd *block;	/* = (struct dma_cmd*) prog.virt */
 
 	/* how many DMA blocks fit in the buffer */
 	unsigned int nblocks;
@@ -1202,7 +1202,8 @@
 static void ohci_iso_recv_task(unsigned long data);
 static void ohci_iso_recv_stop(struct hpsb_iso *iso);
 static void ohci_iso_recv_shutdown(struct hpsb_iso *iso);
-static int  ohci_iso_recv_start(struct hpsb_iso *iso, int cycle, int tag_mask, int sync);
+static int ohci_iso_recv_start(struct hpsb_iso *iso, int cycle, int tag_mask,
+			       int sync);
 static void ohci_iso_recv_program(struct hpsb_iso *iso);
 
 static int ohci_iso_recv_init(struct hpsb_iso *iso)
@@ -1225,8 +1226,9 @@
 	/* use buffer-fill mode, unless irq_interval is 1
 	   (note: multichannel requires buffer-fill) */
 
-	if (((iso->irq_interval == 1 && iso->dma_mode == HPSB_ISO_DMA_OLD_ABI) ||
-	     iso->dma_mode == HPSB_ISO_DMA_PACKET_PER_BUFFER) && iso->channel != -1) {
+	if (((iso->irq_interval == 1 && iso->dma_mode == HPSB_ISO_DMA_OLD_ABI)
+	     || iso->dma_mode == HPSB_ISO_DMA_PACKET_PER_BUFFER)
+	    && iso->channel != -1) {
 		recv->dma_mode = PACKET_PER_BUFFER_MODE;
 	} else {
 		recv->dma_mode = BUFFER_FILL_MODE;
@@ -1238,7 +1240,7 @@
 		recv->buf_stride = PAGE_SIZE;
 
 		/* one block per page of data in the DMA buffer, minus the final guard page */
-		recv->nblocks = iso->buf_size/PAGE_SIZE - 1;
+		recv->nblocks = iso->buf_size / PAGE_SIZE - 1;
 		if (recv->nblocks < 3) {
 			DBGMSG("ohci_iso_recv_init: DMA buffer too small");
 			goto err;
@@ -1249,9 +1251,9 @@
 			recv->block_irq_interval = 1;
 		else
 			recv->block_irq_interval = iso->irq_interval *
-							((recv->nblocks+1)/iso->buf_packets);
-		if (recv->block_irq_interval*4 > recv->nblocks)
-			recv->block_irq_interval = recv->nblocks/4;
+			    ((recv->nblocks + 1) / iso->buf_packets);
+		if (recv->block_irq_interval * 4 > recv->nblocks)
+			recv->block_irq_interval = recv->nblocks / 4;
 		if (recv->block_irq_interval < 1)
 			recv->block_irq_interval = 1;
 
@@ -1263,7 +1265,7 @@
 		if (recv->block_irq_interval * 4 > iso->buf_packets)
 			recv->block_irq_interval = iso->buf_packets / 4;
 		if (recv->block_irq_interval < 1)
-		recv->block_irq_interval = 1;
+			recv->block_irq_interval = 1;
 
 		/* choose a buffer stride */
 		/* must be a power of 2, and <= PAGE_SIZE */
@@ -1271,12 +1273,13 @@
 		max_packet_size = iso->buf_size / iso->buf_packets;
 
 		for (recv->buf_stride = 8; recv->buf_stride < max_packet_size;
-		    recv->buf_stride *= 2);
+		     recv->buf_stride *= 2) ;
 
-		if (recv->buf_stride*iso->buf_packets > iso->buf_size ||
-		   recv->buf_stride > PAGE_SIZE) {
+		if (recv->buf_stride * iso->buf_packets > iso->buf_size ||
+		    recv->buf_stride > PAGE_SIZE) {
 			/* this shouldn't happen, but anyway... */
-			DBGMSG("ohci_iso_recv_init: problem choosing a buffer stride");
+			DBGMSG
+			    ("ohci_iso_recv_init: problem choosing a buffer stride");
 			goto err;
 		}
 	}
@@ -1288,16 +1291,17 @@
 
 	/* size of DMA program = one descriptor per block */
 	if (dma_prog_region_alloc(&recv->prog,
-				 sizeof(struct dma_cmd) * recv->nblocks,
-				 recv->ohci->dev))
+				  sizeof(struct dma_cmd) * recv->nblocks,
+				  recv->ohci->dev))
 		goto err;
 
-	recv->block = (struct dma_cmd*) recv->prog.kvirt;
+	recv->block = (struct dma_cmd *)recv->prog.kvirt;
 
 	ohci1394_init_iso_tasklet(&recv->task,
-				  iso->channel == -1 ? OHCI_ISO_MULTICHANNEL_RECEIVE :
-				                       OHCI_ISO_RECEIVE,
-				  ohci_iso_recv_task, (unsigned long) iso);
+				  iso->channel ==
+				  -1 ? OHCI_ISO_MULTICHANNEL_RECEIVE :
+				  OHCI_ISO_RECEIVE, ohci_iso_recv_task,
+				  (unsigned long)iso);
 
 	if (ohci1394_register_iso_tasklet(recv->ohci, &recv->task) < 0)
 		goto err;
@@ -1307,14 +1311,17 @@
 	/* recv context registers are spaced 32 bytes apart */
 	ctx = recv->task.context;
 	recv->ContextControlSet = OHCI1394_IsoRcvContextControlSet + 32 * ctx;
-	recv->ContextControlClear = OHCI1394_IsoRcvContextControlClear + 32 * ctx;
+	recv->ContextControlClear =
+	    OHCI1394_IsoRcvContextControlClear + 32 * ctx;
 	recv->CommandPtr = OHCI1394_IsoRcvCommandPtr + 32 * ctx;
 	recv->ContextMatch = OHCI1394_IsoRcvContextMatch + 32 * ctx;
 
 	if (iso->channel == -1) {
 		/* clear multi-channel selection mask */
-		reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiClear, 0xFFFFFFFF);
-		reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoClear, 0xFFFFFFFF);
+		reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiClear,
+			  0xFFFFFFFF);
+		reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoClear,
+			  0xFFFFFFFF);
 	}
 
 	/* write the DMA program */
@@ -1324,12 +1331,12 @@
 	       " (%u bytes), using %u blocks, buf_stride %u, block_irq_interval %d",
 	       recv->dma_mode == BUFFER_FILL_MODE ?
 	       "buffer-fill" : "packet-per-buffer",
-	       iso->buf_size/PAGE_SIZE, iso->buf_size,
+	       iso->buf_size / PAGE_SIZE, iso->buf_size,
 	       recv->nblocks, recv->buf_stride, recv->block_irq_interval);
 
 	return 0;
 
-err:
+      err:
 	ohci_iso_recv_shutdown(iso);
 	return ret;
 }
@@ -1339,7 +1346,8 @@
 	struct ohci_iso_recv *recv = iso->hostdata;
 
 	/* disable interrupts */
-	reg_write(recv->ohci, OHCI1394_IsoRecvIntMaskClear, 1 << recv->task.context);
+	reg_write(recv->ohci, OHCI1394_IsoRecvIntMaskClear,
+		  1 << recv->task.context);
 
 	/* halt DMA */
 	ohci1394_stop_context(recv->ohci, recv->ContextControlClear, NULL);
@@ -1382,29 +1390,34 @@
 		unsigned long buf_offset = blk * recv->buf_stride;
 
 		if (recv->dma_mode == BUFFER_FILL_MODE) {
-			control = 2 << 28; /* INPUT_MORE */
+			control = 2 << 28;	/* INPUT_MORE */
 		} else {
-			control = 3 << 28; /* INPUT_LAST */
+			control = 3 << 28;	/* INPUT_LAST */
 		}
 
-		control |= 8 << 24; /* s = 1, update xferStatus and resCount */
+		control |= 8 << 24;	/* s = 1, update xferStatus and resCount */
 
 		/* interrupt on last block, and at intervals */
-		if (blk == recv->nblocks-1 || (blk % recv->block_irq_interval) == 0) {
-			control |= 3 << 20; /* want interrupt */
+		if (blk == recv->nblocks - 1
+		    || (blk % recv->block_irq_interval) == 0) {
+			control |= 3 << 20;	/* want interrupt */
 		}
 
-		control |= 3 << 18; /* enable branch to address */
+		control |= 3 << 18;	/* enable branch to address */
 		control |= recv->buf_stride;
 
 		cmd->control = cpu_to_le32(control);
-		cmd->address = cpu_to_le32(dma_region_offset_to_bus(&iso->data_buf, buf_offset));
-		cmd->branchAddress = 0; /* filled in on next loop */
+		cmd->address =
+		    cpu_to_le32(dma_region_offset_to_bus
+				(&iso->data_buf, buf_offset));
+		cmd->branchAddress = 0;	/* filled in on next loop */
 		cmd->status = cpu_to_le32(recv->buf_stride);
 
 		/* link the previous descriptor to this one */
 		if (prev_branch) {
-			*prev_branch = cpu_to_le32(dma_prog_region_offset_to_bus(&recv->prog, prog_offset) | 1);
+			*prev_branch =
+			    cpu_to_le32(dma_prog_region_offset_to_bus
+					(&recv->prog, prog_offset) | 1);
 		}
 
 		prev_branch = &cmd->branchAddress;
@@ -1414,16 +1427,21 @@
 }
 
 /* listen or unlisten to a specific channel (multi-channel mode only) */
-static void ohci_iso_recv_change_channel(struct hpsb_iso *iso, unsigned char channel, int listen)
+static void ohci_iso_recv_change_channel(struct hpsb_iso *iso,
+					 unsigned char channel, int listen)
 {
 	struct ohci_iso_recv *recv = iso->hostdata;
 	int reg, i;
 
 	if (channel < 32) {
-		reg = listen ? OHCI1394_IRMultiChanMaskLoSet : OHCI1394_IRMultiChanMaskLoClear;
+		reg =
+		    listen ? OHCI1394_IRMultiChanMaskLoSet :
+		    OHCI1394_IRMultiChanMaskLoClear;
 		i = channel;
 	} else {
-		reg = listen ? OHCI1394_IRMultiChanMaskHiSet : OHCI1394_IRMultiChanMaskHiClear;
+		reg =
+		    listen ? OHCI1394_IRMultiChanMaskHiSet :
+		    OHCI1394_IRMultiChanMaskHiClear;
 		i = channel - 32;
 	}
 
@@ -1442,14 +1460,22 @@
 	for (i = 0; i < 64; i++) {
 		if (mask & (1ULL << i)) {
 			if (i < 32)
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoSet, (1 << i));
+				reg_write(recv->ohci,
+					  OHCI1394_IRMultiChanMaskLoSet,
+					  (1 << i));
 			else
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiSet, (1 << (i-32)));
+				reg_write(recv->ohci,
+					  OHCI1394_IRMultiChanMaskHiSet,
+					  (1 << (i - 32)));
 		} else {
 			if (i < 32)
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoClear, (1 << i));
+				reg_write(recv->ohci,
+					  OHCI1394_IRMultiChanMaskLoClear,
+					  (1 << i));
 			else
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiClear, (1 << (i-32)));
+				reg_write(recv->ohci,
+					  OHCI1394_IRMultiChanMaskHiClear,
+					  (1 << (i - 32)));
 		}
 	}
 
@@ -1458,7 +1484,8 @@
 	reg_read(recv->ohci, OHCI1394_IsochronousCycleTimer);
 }
 
-static int ohci_iso_recv_start(struct hpsb_iso *iso, int cycle, int tag_mask, int sync)
+static int ohci_iso_recv_start(struct hpsb_iso *iso, int cycle, int tag_mask,
+			       int sync)
 {
 	struct ohci_iso_recv *recv = iso->hostdata;
 	struct ti_ohci *ohci = recv->ohci;
@@ -1497,7 +1524,8 @@
 
 		/* 'cycle' is only mod 8000, but we also need two 'seconds' bits -
 		   just snarf them from the current time */
-		seconds = reg_read(recv->ohci, OHCI1394_IsochronousCycleTimer) >> 25;
+		seconds =
+		    reg_read(recv->ohci, OHCI1394_IsochronousCycleTimer) >> 25;
 
 		/* advance one second to give some extra time for DMA to start */
 		seconds += 1;
@@ -1513,20 +1541,22 @@
 		cmd->control |= cpu_to_le32(DMA_CTL_WAIT);
 
 		/* match sync field */
-		contextMatch |= (sync&0xf)<<8;
+		contextMatch |= (sync & 0xf) << 8;
 	}
 
 	reg_write(recv->ohci, recv->ContextMatch, contextMatch);
 
 	/* address of first descriptor block */
 	command = dma_prog_region_offset_to_bus(&recv->prog,
-						recv->block_dma * sizeof(struct dma_cmd));
-	command |= 1; /* Z=1 */
+						recv->block_dma *
+						sizeof(struct dma_cmd));
+	command |= 1;		/* Z=1 */
 
 	reg_write(recv->ohci, recv->CommandPtr, command);
 
 	/* enable interrupts */
-	reg_write(recv->ohci, OHCI1394_IsoRecvIntMaskSet, 1 << recv->task.context);
+	reg_write(recv->ohci, OHCI1394_IsoRecvIntMaskSet,
+		  1 << recv->task.context);
 
 	wmb();
 
@@ -1567,15 +1597,16 @@
 	next->status = cpu_to_le32(recv->buf_stride);
 
 	/* link prev to next */
-	prev->branchAddress = cpu_to_le32(dma_prog_region_offset_to_bus(&recv->prog,
-									sizeof(struct dma_cmd) * next_i)
-					  | 1); /* Z=1 */
+	prev->branchAddress =
+	    cpu_to_le32(dma_prog_region_offset_to_bus
+			(&recv->prog, sizeof(struct dma_cmd) * next_i)
+			| 1);	/* Z=1 */
 
 	/* disable interrupt on previous DMA descriptor, except at intervals */
 	if ((prev_i % recv->block_irq_interval) == 0) {
-		prev->control |= cpu_to_le32(3 << 20); /* enable interrupt */
+		prev->control |= cpu_to_le32(3 << 20);	/* enable interrupt */
 	} else {
-		prev->control &= cpu_to_le32(~(3<<20)); /* disable interrupt */
+		prev->control &= cpu_to_le32(~(3 << 20));	/* disable interrupt */
 	}
 	wmb();
 
@@ -1608,7 +1639,8 @@
 	}
 }
 
-static inline void ohci_iso_recv_release(struct hpsb_iso *iso, struct hpsb_iso_packet_info *info)
+static inline void ohci_iso_recv_release(struct hpsb_iso *iso,
+					 struct hpsb_iso_packet_info *info)
 {
 	struct ohci_iso_recv *recv = iso->hostdata;
 	if (recv->dma_mode == BUFFER_FILL_MODE) {
@@ -1619,7 +1651,8 @@
 }
 
 /* parse all packets from blocks that have been fully received */
-static void ohci_iso_recv_bufferfill_parse(struct hpsb_iso *iso, struct ohci_iso_recv *recv)
+static void ohci_iso_recv_bufferfill_parse(struct hpsb_iso *iso,
+					   struct ohci_iso_recv *recv)
 {
 	int wake = 0;
 	int runaway = 0;
@@ -1635,7 +1668,7 @@
 
 		unsigned char *p = iso->data_buf.kvirt;
 
-		unsigned int this_block = recv->dma_offset/recv->buf_stride;
+		unsigned int this_block = recv->dma_offset / recv->buf_stride;
 
 		/* don't loop indefinitely */
 		if (runaway++ > 100000) {
@@ -1656,23 +1689,23 @@
 		/* note: we keep our own local copies of 'len' and 'offset'
 		   so the user can't mess with them by poking in the mmap area */
 
-		len = p[recv->dma_offset+2] | (p[recv->dma_offset+3] << 8);
+		len = p[recv->dma_offset + 2] | (p[recv->dma_offset + 3] << 8);
 
 		if (len > 4096) {
 			PRINT(KERN_ERR,
 			      "IR DMA error - bogus 'len' value %u\n", len);
 		}
 
-		channel = p[recv->dma_offset+1] & 0x3F;
-		tag = p[recv->dma_offset+1] >> 6;
-		sy = p[recv->dma_offset+0] & 0xF;
+		channel = p[recv->dma_offset + 1] & 0x3F;
+		tag = p[recv->dma_offset + 1] >> 6;
+		sy = p[recv->dma_offset + 0] & 0xF;
 
 		/* advance to data payload */
 		recv->dma_offset += 4;
 
 		/* check for wrap-around */
-		if (recv->dma_offset >= recv->buf_stride*recv->nblocks) {
-			recv->dma_offset -= recv->buf_stride*recv->nblocks;
+		if (recv->dma_offset >= recv->buf_stride * recv->nblocks) {
+			recv->dma_offset -= recv->buf_stride * recv->nblocks;
 		}
 
 		/* dma_offset now points to the first byte of the data payload */
@@ -1683,48 +1716,50 @@
 
 		/* payload is padded to 4 bytes */
 		if (len % 4) {
-			recv->dma_offset += 4 - (len%4);
+			recv->dma_offset += 4 - (len % 4);
 		}
 
 		/* check for wrap-around */
-		if (recv->dma_offset >= recv->buf_stride*recv->nblocks) {
+		if (recv->dma_offset >= recv->buf_stride * recv->nblocks) {
 			/* uh oh, the packet data wraps from the last
-                           to the first DMA block - make the packet
-                           contiguous by copying its "tail" into the
-                           guard page */
+			   to the first DMA block - make the packet
+			   contiguous by copying its "tail" into the
+			   guard page */
 
-			int guard_off = recv->buf_stride*recv->nblocks;
+			int guard_off = recv->buf_stride * recv->nblocks;
 			int tail_len = len - (guard_off - offset);
 
-			if (tail_len > 0  && tail_len < recv->buf_stride) {
+			if (tail_len > 0 && tail_len < recv->buf_stride) {
 				memcpy(iso->data_buf.kvirt + guard_off,
-				       iso->data_buf.kvirt,
-				       tail_len);
+				       iso->data_buf.kvirt, tail_len);
 			}
 
-			recv->dma_offset -= recv->buf_stride*recv->nblocks;
+			recv->dma_offset -= recv->buf_stride * recv->nblocks;
 		}
 
 		/* parse timestamp */
-		cycle = p[recv->dma_offset+0] | (p[recv->dma_offset+1]<<8);
+		cycle =
+		    p[recv->dma_offset + 0] | (p[recv->dma_offset + 1] << 8);
 		cycle &= 0x1FFF;
 
 		/* advance to next packet */
 		recv->dma_offset += 4;
 
 		/* check for wrap-around */
-		if (recv->dma_offset >= recv->buf_stride*recv->nblocks) {
-			recv->dma_offset -= recv->buf_stride*recv->nblocks;
+		if (recv->dma_offset >= recv->buf_stride * recv->nblocks) {
+			recv->dma_offset -= recv->buf_stride * recv->nblocks;
 		}
 
-		hpsb_iso_packet_received(iso, offset, len, cycle, channel, tag, sy);
+		hpsb_iso_packet_received(iso, offset, len, cycle, channel, tag,
+					 sy);
 	}
 
 	if (wake)
 		hpsb_iso_wake(iso);
 }
 
-static void ohci_iso_recv_bufferfill_task(struct hpsb_iso *iso, struct ohci_iso_recv *recv)
+static void ohci_iso_recv_bufferfill_task(struct hpsb_iso *iso,
+					  struct ohci_iso_recv *recv)
 {
 	int loop;
 	struct ti_ohci *ohci = recv->ohci;
@@ -1763,7 +1798,9 @@
 		/* OK, the block is finished... */
 
 		/* sync our view of the block */
-		dma_region_sync_for_cpu(&iso->data_buf, recv->block_dma*recv->buf_stride, recv->buf_stride);
+		dma_region_sync_for_cpu(&iso->data_buf,
+					recv->block_dma * recv->buf_stride,
+					recv->buf_stride);
 
 		/* reset the DMA descriptor */
 		im->status = recv->buf_stride;
@@ -1771,7 +1808,7 @@
 		/* advance block_dma */
 		recv->block_dma = (recv->block_dma + 1) % recv->nblocks;
 
-		if ((recv->block_dma+1) % recv->nblocks == recv->block_reader) {
+		if ((recv->block_dma + 1) % recv->nblocks == recv->block_reader) {
 			atomic_inc(&iso->overflows);
 			DBGMSG("ISO reception overflow - "
 			       "ran out of DMA blocks");
@@ -1782,7 +1819,8 @@
 	ohci_iso_recv_bufferfill_parse(iso, recv);
 }
 
-static void ohci_iso_recv_packetperbuf_task(struct hpsb_iso *iso, struct ohci_iso_recv *recv)
+static void ohci_iso_recv_packetperbuf_task(struct hpsb_iso *iso,
+					    struct ohci_iso_recv *recv)
 {
 	int count;
 	int wake = 0;
@@ -1793,7 +1831,8 @@
 		u32 packet_len = 0;
 
 		/* pointer to the DMA descriptor */
-		struct dma_cmd *il = ((struct dma_cmd*) recv->prog.kvirt) + iso->pkt_dma;
+		struct dma_cmd *il =
+		    ((struct dma_cmd *)recv->prog.kvirt) + iso->pkt_dma;
 
 		/* check the DMA descriptor for new writes to xferStatus */
 		u16 xferstatus = le32_to_cpu(il->status) >> 16;
@@ -1814,13 +1853,17 @@
 			packet_len = recv->buf_stride - rescount;
 
 		} else if (event == 0x02) {
-			PRINT(KERN_ERR, "IR DMA error - packet too long for buffer\n");
+			PRINT(KERN_ERR,
+			      "IR DMA error - packet too long for buffer\n");
 		} else if (event) {
-			PRINT(KERN_ERR, "IR DMA error - OHCI error code 0x%02x\n", event);
+			PRINT(KERN_ERR,
+			      "IR DMA error - OHCI error code 0x%02x\n", event);
 		}
 
 		/* sync our view of the buffer */
-		dma_region_sync_for_cpu(&iso->data_buf, iso->pkt_dma * recv->buf_stride, recv->buf_stride);
+		dma_region_sync_for_cpu(&iso->data_buf,
+					iso->pkt_dma * recv->buf_stride,
+					recv->buf_stride);
 
 		/* record the per-packet info */
 		{
@@ -1843,7 +1886,8 @@
 			tag = hdr[5] >> 6;
 			sy = hdr[4] & 0xF;
 
-			hpsb_iso_packet_received(iso, offset, packet_len, cycle, channel, tag, sy);
+			hpsb_iso_packet_received(iso, offset, packet_len, cycle,
+						 channel, tag, sy);
 		}
 
 		/* reset the DMA descriptor */
@@ -1853,14 +1897,14 @@
 		recv->block_dma = iso->pkt_dma;
 	}
 
-out:
+      out:
 	if (wake)
 		hpsb_iso_wake(iso);
 }
 
 static void ohci_iso_recv_task(unsigned long data)
 {
-	struct hpsb_iso *iso = (struct hpsb_iso*) data;
+	struct hpsb_iso *iso = (struct hpsb_iso *)data;
 	struct ohci_iso_recv *recv = iso->hostdata;
 
 	if (recv->dma_mode == BUFFER_FILL_MODE)
@@ -1923,7 +1967,7 @@
 		goto err;
 
 	ohci1394_init_iso_tasklet(&xmit->task, OHCI_ISO_TRANSMIT,
-				  ohci_iso_xmit_task, (unsigned long) iso);
+				  ohci_iso_xmit_task, (unsigned long)iso);
 
 	if (ohci1394_register_iso_tasklet(xmit->ohci, &xmit->task) < 0)
 		goto err;
@@ -1933,12 +1977,13 @@
 	/* xmit context registers are spaced 16 bytes apart */
 	ctx = xmit->task.context;
 	xmit->ContextControlSet = OHCI1394_IsoXmitContextControlSet + 16 * ctx;
-	xmit->ContextControlClear = OHCI1394_IsoXmitContextControlClear + 16 * ctx;
+	xmit->ContextControlClear =
+	    OHCI1394_IsoXmitContextControlClear + 16 * ctx;
 	xmit->CommandPtr = OHCI1394_IsoXmitCommandPtr + 16 * ctx;
 
 	return 0;
 
-err:
+      err:
 	ohci_iso_xmit_shutdown(iso);
 	return ret;
 }
@@ -1949,7 +1994,8 @@
 	struct ti_ohci *ohci = xmit->ohci;
 
 	/* disable interrupts */
-	reg_write(xmit->ohci, OHCI1394_IsoXmitIntMaskClear, 1 << xmit->task.context);
+	reg_write(xmit->ohci, OHCI1394_IsoXmitIntMaskClear,
+		  1 << xmit->task.context);
 
 	/* halt DMA */
 	if (ohci1394_stop_context(xmit->ohci, xmit->ContextControlClear, NULL)) {
@@ -1977,7 +2023,7 @@
 
 static void ohci_iso_xmit_task(unsigned long data)
 {
-	struct hpsb_iso *iso = (struct hpsb_iso*) data;
+	struct hpsb_iso *iso = (struct hpsb_iso *)data;
 	struct ohci_iso_xmit *xmit = iso->hostdata;
 	struct ti_ohci *ohci = xmit->ohci;
 	int wake = 0;
@@ -1988,11 +2034,13 @@
 		int cycle;
 
 		/* DMA descriptor */
-		struct iso_xmit_cmd *cmd = dma_region_i(&xmit->prog, struct iso_xmit_cmd, iso->pkt_dma);
+		struct iso_xmit_cmd *cmd =
+		    dma_region_i(&xmit->prog, struct iso_xmit_cmd,
+				 iso->pkt_dma);
 
 		/* check for new writes to xferStatus */
 		u16 xferstatus = le32_to_cpu(cmd->output_last.status) >> 16;
-		u8  event = xferstatus & 0x1F;
+		u8 event = xferstatus & 0x1F;
 
 		if (!event) {
 			/* packet hasn't been sent yet; we are done for now */
@@ -2020,7 +2068,8 @@
 		hpsb_iso_wake(iso);
 }
 
-static int ohci_iso_xmit_queue(struct hpsb_iso *iso, struct hpsb_iso_packet_info *info)
+static int ohci_iso_xmit_queue(struct hpsb_iso *iso,
+			       struct hpsb_iso_packet_info *info)
 {
 	struct ohci_iso_xmit *xmit = iso->hostdata;
 	struct ti_ohci *ohci = xmit->ohci;
@@ -2080,27 +2129,30 @@
 
 	/* set up the OUTPUT_LAST */
 	next->output_last.control = cpu_to_le32(1 << 28);
-	next->output_last.control |= cpu_to_le32(1 << 27); /* update timeStamp */
-	next->output_last.control |= cpu_to_le32(3 << 20); /* want interrupt */
-	next->output_last.control |= cpu_to_le32(3 << 18); /* enable branch */
+	next->output_last.control |= cpu_to_le32(1 << 27);	/* update timeStamp */
+	next->output_last.control |= cpu_to_le32(3 << 20);	/* want interrupt */
+	next->output_last.control |= cpu_to_le32(3 << 18);	/* enable branch */
 	next->output_last.control |= cpu_to_le32(len);
 
 	/* payload bus address */
-	next->output_last.address = cpu_to_le32(dma_region_offset_to_bus(&iso->data_buf, offset));
+	next->output_last.address =
+	    cpu_to_le32(dma_region_offset_to_bus(&iso->data_buf, offset));
 
 	/* leave branchAddress at zero for now */
 
 	/* re-write the previous DMA descriptor to chain to this one */
 
 	/* set prev branch address to point to next (Z=3) */
-	prev->output_last.branchAddress = cpu_to_le32(
-		dma_prog_region_offset_to_bus(&xmit->prog, sizeof(struct iso_xmit_cmd) * next_i) | 3);
+	prev->output_last.branchAddress =
+	    cpu_to_le32(dma_prog_region_offset_to_bus
+			(&xmit->prog,
+			 sizeof(struct iso_xmit_cmd) * next_i) | 3);
 
 	/* disable interrupt, unless required by the IRQ interval */
 	if (prev_i % iso->irq_interval) {
-		prev->output_last.control &= cpu_to_le32(~(3 << 20)); /* no interrupt */
+		prev->output_last.control &= cpu_to_le32(~(3 << 20));	/* no interrupt */
 	} else {
-		prev->output_last.control |= cpu_to_le32(3 << 20); /* enable interrupt */
+		prev->output_last.control |= cpu_to_le32(3 << 20);	/* enable interrupt */
 	}
 
 	wmb();
@@ -2127,7 +2179,10 @@
 
 	/* address and length of first descriptor block (Z=3) */
 	reg_write(xmit->ohci, xmit->CommandPtr,
-		  dma_prog_region_offset_to_bus(&xmit->prog, iso->pkt_dma * sizeof(struct iso_xmit_cmd)) | 3);
+		  dma_prog_region_offset_to_bus(&xmit->prog,
+						iso->pkt_dma *
+						sizeof(struct iso_xmit_cmd)) |
+		  3);
 
 	/* cycle match */
 	if (cycle != -1) {
@@ -2135,18 +2190,21 @@
 
 		/* 'cycle' is only mod 8000, but we also need two 'seconds' bits -
 		   just snarf them from the current time */
-		u32 seconds = reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer) >> 25;
+		u32 seconds =
+		    reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer) >> 25;
 
 		/* advance one second to give some extra time for DMA to start */
 		seconds += 1;
 
 		start |= (seconds & 3) << 13;
 
-		reg_write(xmit->ohci, xmit->ContextControlSet, 0x80000000 | (start << 16));
+		reg_write(xmit->ohci, xmit->ContextControlSet,
+			  0x80000000 | (start << 16));
 	}
 
 	/* enable interrupts */
-	reg_write(xmit->ohci, OHCI1394_IsoXmitIntMaskSet, 1 << xmit->task.context);
+	reg_write(xmit->ohci, OHCI1394_IsoXmitIntMaskSet,
+		  1 << xmit->task.context);
 
 	/* run */
 	reg_write(xmit->ohci, xmit->ContextControlSet, 0x8000);
@@ -2157,7 +2215,8 @@
 
 	/* check the RUN bit */
 	if (!(reg_read(xmit->ohci, xmit->ContextControlSet) & 0x8000)) {
-		PRINT(KERN_ERR, "Error starting IT DMA (ContextControl 0x%08x)\n",
+		PRINT(KERN_ERR,
+		      "Error starting IT DMA (ContextControl 0x%08x)\n",
 		      reg_read(xmit->ohci, xmit->ContextControlSet));
 		return -1;
 	}
@@ -2165,10 +2224,11 @@
 	return 0;
 }
 
-static int ohci_isoctl(struct hpsb_iso *iso, enum isoctl_cmd cmd, unsigned long arg)
+static int ohci_isoctl(struct hpsb_iso *iso, enum isoctl_cmd cmd,
+		       unsigned long arg)
 {
 
-	switch(cmd) {
+	switch (cmd) {
 	case XMIT_INIT:
 		return ohci_iso_xmit_init(iso);
 	case XMIT_START:
@@ -2177,25 +2237,27 @@
 		ohci_iso_xmit_stop(iso);
 		return 0;
 	case XMIT_QUEUE:
-		return ohci_iso_xmit_queue(iso, (struct hpsb_iso_packet_info*) arg);
+		return ohci_iso_xmit_queue(iso,
+					   (struct hpsb_iso_packet_info *)arg);
 	case XMIT_SHUTDOWN:
 		ohci_iso_xmit_shutdown(iso);
 		return 0;
 
 	case RECV_INIT:
 		return ohci_iso_recv_init(iso);
-	case RECV_START: {
-		int *args = (int*) arg;
-		return ohci_iso_recv_start(iso, args[0], args[1], args[2]);
-	}
+	case RECV_START:{
+			int *args = (int *)arg;
+			return ohci_iso_recv_start(iso, args[0], args[1],
+						   args[2]);
+		}
 	case RECV_STOP:
 		ohci_iso_recv_stop(iso);
 		return 0;
 	case RECV_RELEASE:
-		ohci_iso_recv_release(iso, (struct hpsb_iso_packet_info*) arg);
+		ohci_iso_recv_release(iso, (struct hpsb_iso_packet_info *)arg);
 		return 0;
 	case RECV_FLUSH:
-		ohci_iso_recv_task((unsigned long) iso);
+		ohci_iso_recv_task((unsigned long)iso);
 		return 0;
 	case RECV_SHUTDOWN:
 		ohci_iso_recv_shutdown(iso);
@@ -2207,7 +2269,7 @@
 		ohci_iso_recv_change_channel(iso, arg, 0);
 		return 0;
 	case RECV_SET_CHANNEL_MASK:
-		ohci_iso_recv_set_channel_mask(iso, *((u64*) arg));
+		ohci_iso_recv_set_channel_mask(iso, *((u64 *) arg));
 		return 0;
 
 	default:
@@ -2222,7 +2284,6 @@
  * IEEE-1394 functionality section END *
  ***************************************/
 
-
 /********************************************************
  * Global stuff (interrupt handler, init/shutdown code) *
  ********************************************************/
@@ -2267,8 +2328,7 @@
 }
 
 static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
-				       quadlet_t rx_event,
-				       quadlet_t tx_event)
+				       quadlet_t rx_event, quadlet_t tx_event)
 {
 	struct ohci1394_iso_tasklet *t;
 	unsigned long mask;
@@ -2289,7 +2349,7 @@
 }
 
 static irqreturn_t ohci_irq_handler(int irq, void *dev_id,
-                             struct pt_regs *regs_are_unused)
+				    struct pt_regs *regs_are_unused)
 {
 	quadlet_t event, node_id;
 	struct ti_ohci *ohci = (struct ti_ohci *)dev_id;
@@ -2324,43 +2384,65 @@
 
 		if (reg_read(ohci, OHCI1394_AsReqTrContextControlSet) & 0x800)
 			PRINT(KERN_ERR, "Async Req Tx Context died: "
-				"ctrl[%08x] cmdptr[%08x]",
-				reg_read(ohci, OHCI1394_AsReqTrContextControlSet),
-				reg_read(ohci, OHCI1394_AsReqTrCommandPtr));
+			      "ctrl[%08x] cmdptr[%08x]",
+			      reg_read(ohci, OHCI1394_AsReqTrContextControlSet),
+			      reg_read(ohci, OHCI1394_AsReqTrCommandPtr));
 
 		if (reg_read(ohci, OHCI1394_AsRspTrContextControlSet) & 0x800)
 			PRINT(KERN_ERR, "Async Rsp Tx Context died: "
-				"ctrl[%08x] cmdptr[%08x]",
-				reg_read(ohci, OHCI1394_AsRspTrContextControlSet),
-				reg_read(ohci, OHCI1394_AsRspTrCommandPtr));
+			      "ctrl[%08x] cmdptr[%08x]",
+			      reg_read(ohci, OHCI1394_AsRspTrContextControlSet),
+			      reg_read(ohci, OHCI1394_AsRspTrCommandPtr));
 
 		if (reg_read(ohci, OHCI1394_AsReqRcvContextControlSet) & 0x800)
 			PRINT(KERN_ERR, "Async Req Rcv Context died: "
-				"ctrl[%08x] cmdptr[%08x]",
-				reg_read(ohci, OHCI1394_AsReqRcvContextControlSet),
-				reg_read(ohci, OHCI1394_AsReqRcvCommandPtr));
+			      "ctrl[%08x] cmdptr[%08x]",
+			      reg_read(ohci,
+				       OHCI1394_AsReqRcvContextControlSet),
+			      reg_read(ohci, OHCI1394_AsReqRcvCommandPtr));
 
 		if (reg_read(ohci, OHCI1394_AsRspRcvContextControlSet) & 0x800)
 			PRINT(KERN_ERR, "Async Rsp Rcv Context died: "
-				"ctrl[%08x] cmdptr[%08x]",
-				reg_read(ohci, OHCI1394_AsRspRcvContextControlSet),
-				reg_read(ohci, OHCI1394_AsRspRcvCommandPtr));
+			      "ctrl[%08x] cmdptr[%08x]",
+			      reg_read(ohci,
+				       OHCI1394_AsRspRcvContextControlSet),
+			      reg_read(ohci, OHCI1394_AsRspRcvCommandPtr));
 
 		for (ctx = 0; ctx < ohci->nb_iso_xmit_ctx; ctx++) {
-			if (reg_read(ohci, OHCI1394_IsoXmitContextControlSet + (16 * ctx)) & 0x800)
-				PRINT(KERN_ERR, "Iso Xmit %d Context died: "
-					"ctrl[%08x] cmdptr[%08x]", ctx,
-					reg_read(ohci, OHCI1394_IsoXmitContextControlSet + (16 * ctx)),
-					reg_read(ohci, OHCI1394_IsoXmitCommandPtr + (16 * ctx)));
+			if (reg_read
+			    (ohci,
+			     OHCI1394_IsoXmitContextControlSet +
+			     (16 * ctx)) & 0x800)
+				PRINT(KERN_ERR,
+				      "Iso Xmit %d Context died: "
+				      "ctrl[%08x] cmdptr[%08x]", ctx,
+				      reg_read(ohci,
+					       OHCI1394_IsoXmitContextControlSet
+					       + (16 * ctx)), reg_read(ohci,
+								       OHCI1394_IsoXmitCommandPtr
+								       +
+								       (16 *
+									ctx)));
 		}
 
 		for (ctx = 0; ctx < ohci->nb_iso_rcv_ctx; ctx++) {
-			if (reg_read(ohci, OHCI1394_IsoRcvContextControlSet + (32 * ctx)) & 0x800)
-				PRINT(KERN_ERR, "Iso Recv %d Context died: "
-					"ctrl[%08x] cmdptr[%08x] match[%08x]", ctx,
-					reg_read(ohci, OHCI1394_IsoRcvContextControlSet + (32 * ctx)),
-					reg_read(ohci, OHCI1394_IsoRcvCommandPtr + (32 * ctx)),
-					reg_read(ohci, OHCI1394_IsoRcvContextMatch + (32 * ctx)));
+			if (reg_read
+			    (ohci,
+			     OHCI1394_IsoRcvContextControlSet +
+			     (32 * ctx)) & 0x800)
+				PRINT(KERN_ERR,
+				      "Iso Recv %d Context died: "
+				      "ctrl[%08x] cmdptr[%08x] match[%08x]",
+				      ctx, reg_read(ohci,
+						    OHCI1394_IsoRcvContextControlSet
+						    + (32 * ctx)),
+				      reg_read(ohci,
+					       OHCI1394_IsoRcvCommandPtr +
+					       (32 * ctx)), reg_read(ohci,
+								     OHCI1394_IsoRcvContextMatch
+								     +
+								     (32 *
+								      ctx)));
 		}
 
 		event &= ~OHCI1394_unrecoverableError;
@@ -2386,10 +2468,13 @@
 
 			udelay(10);
 
-			while (reg_read(ohci, OHCI1394_IntEventSet) & OHCI1394_busReset) {
-				reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
+			while (reg_read(ohci, OHCI1394_IntEventSet) &
+			       OHCI1394_busReset) {
+				reg_write(ohci, OHCI1394_IntEventClear,
+					  OHCI1394_busReset);
 
-				spin_unlock_irqrestore(&ohci->event_lock, flags);
+				spin_unlock_irqrestore(&ohci->event_lock,
+						       flags);
 				udelay(10);
 				spin_lock_irqsave(&ohci->event_lock, flags);
 
@@ -2400,8 +2485,10 @@
 				 * or out manually into a port! The forced reset seems
 				 * to solve this problem. This mainly effects nForce2. */
 				if (loop_count > 10000) {
-					ohci_devctl(host, RESET_BUS, LONG_RESET);
-					DBGMSG("Detected bus-reset loop. Forced a bus reset!");
+					ohci_devctl(host, RESET_BUS,
+						    LONG_RESET);
+					DBGMSG
+					    ("Detected bus-reset loop. Forced a bus reset!");
 					loop_count = 0;
 				}
 
@@ -2427,7 +2514,7 @@
 					      "reqTxComplete");
 		else
 			dma_trm_tasklet((unsigned long)d);
-			//tasklet_schedule(&d->task);
+		//tasklet_schedule(&d->task);
 		event &= ~OHCI1394_reqTxComplete;
 	}
 	if (event & OHCI1394_respTxComplete) {
@@ -2489,57 +2576,62 @@
 				goto selfid_not_valid;
 			}
 
-			phyid =  node_id & 0x0000003f;
+			phyid = node_id & 0x0000003f;
 			isroot = (node_id & 0x40000000) != 0;
 
 			DBGMSG("SelfID interrupt received "
-			      "(phyid %d, %s)", phyid,
-			      (isroot ? "root" : "not root"));
+			       "(phyid %d, %s)", phyid,
+			       (isroot ? "root" : "not root"));
 
 			handle_selfid(ohci, host, phyid, isroot);
 
 			/* Clear the bus reset event and re-enable the
 			 * busReset interrupt.  */
 			spin_lock_irqsave(&ohci->event_lock, flags);
-			reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
+			reg_write(ohci, OHCI1394_IntEventClear,
+				  OHCI1394_busReset);
 			reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_busReset);
 			spin_unlock_irqrestore(&ohci->event_lock, flags);
 
 			/* Accept Physical requests from all nodes. */
-			reg_write(ohci,OHCI1394_AsReqFilterHiSet, 0xffffffff);
-			reg_write(ohci,OHCI1394_AsReqFilterLoSet, 0xffffffff);
+			reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0xffffffff);
+			reg_write(ohci, OHCI1394_AsReqFilterLoSet, 0xffffffff);
 
 			/* Turn on phys dma reception.
 			 *
 			 * TODO: Enable some sort of filtering management.
 			 */
 			if (phys_dma) {
-				reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0xffffffff);
-				reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0xffffffff);
-				reg_write(ohci,OHCI1394_PhyUpperBound, 0xffff0000);
+				reg_write(ohci, OHCI1394_PhyReqFilterHiSet,
+					  0xffffffff);
+				reg_write(ohci, OHCI1394_PhyReqFilterLoSet,
+					  0xffffffff);
+				reg_write(ohci, OHCI1394_PhyUpperBound,
+					  0xffff0000);
 			} else {
-				reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0x00000000);
-				reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0x00000000);
+				reg_write(ohci, OHCI1394_PhyReqFilterHiSet,
+					  0x00000000);
+				reg_write(ohci, OHCI1394_PhyReqFilterLoSet,
+					  0x00000000);
 			}
 
 			DBGMSG("PhyReqFilter=%08x%08x",
-			       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
-			       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
+			       reg_read(ohci, OHCI1394_PhyReqFilterHiSet),
+			       reg_read(ohci, OHCI1394_PhyReqFilterLoSet));
 
 			hpsb_selfid_complete(host, phyid, isroot);
 		} else
 			PRINT(KERN_ERR,
 			      "SelfID received outside of bus reset sequence");
 
-selfid_not_valid:
+	      selfid_not_valid:
 		event &= ~OHCI1394_selfIDComplete;
 	}
 
 	/* Make sure we handle everything, just in case we accidentally
 	 * enabled an interrupt that we didn't write a handler for.  */
 	if (event)
-		PRINT(KERN_ERR, "Unhandled interrupt(s) 0x%08x",
-		      event);
+		PRINT(KERN_ERR, "Unhandled interrupt(s) 0x%08x", event);
 
 	return IRQ_HANDLED;
 }
@@ -2547,12 +2639,12 @@
 /* Put the buffer back into the dma context */
 static void insert_dma_buffer(struct dma_rcv_ctx *d, int idx)
 {
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct ti_ohci *ohci = (struct ti_ohci *)(d->ohci);
 	DBGMSG("Inserting dma buf ctx=%d idx=%d", d->ctx, idx);
 
 	d->prg_cpu[idx]->status = cpu_to_le32(d->buf_size);
 	d->prg_cpu[idx]->branchAddress &= le32_to_cpu(0xfffffff0);
-	idx = (idx + d->num_desc - 1 ) % d->num_desc;
+	idx = (idx + d->num_desc - 1) % d->num_desc;
 	d->prg_cpu[idx]->branchAddress |= le32_to_cpu(0x00000001);
 
 	/* wake up the dma context if necessary */
@@ -2569,15 +2661,17 @@
 #define cond_le32_to_cpu(data, noswap) \
 	(noswap ? data : le32_to_cpu(data))
 
-static const int TCODE_SIZE[16] = {20, 0, 16, -1, 16, 20, 20, 0,
-			    -1, 0, -1, 0, -1, -1, 16, -1};
+static const int TCODE_SIZE[16] = { 20, 0, 16, -1, 16, 20, 20, 0,
+	-1, 0, -1, 0, -1, -1, 16, -1
+};
 
 /*
  * Determine the length of a packet in the buffer
  * Optimization suggested by Pascal Drolet <pascal.drolet@informission.ca>
  */
-static __inline__ int packet_length(struct dma_rcv_ctx *d, int idx, quadlet_t *buf_ptr,
-			 int offset, unsigned char tcode, int noswap)
+static __inline__ int packet_length(struct dma_rcv_ctx *d, int idx,
+				    quadlet_t * buf_ptr, int offset,
+				    unsigned char tcode, int noswap)
 {
 	int length = -1;
 
@@ -2585,10 +2679,15 @@
 		length = TCODE_SIZE[tcode];
 		if (length == 0) {
 			if (offset + 12 >= d->buf_size) {
-				length = (cond_le32_to_cpu(d->buf_cpu[(idx + 1) % d->num_desc]
-						[3 - ((d->buf_size - offset) >> 2)], noswap) >> 16);
+				length =
+				    (cond_le32_to_cpu
+				     (d->buf_cpu[(idx + 1) % d->num_desc]
+				      [3 - ((d->buf_size - offset) >> 2)],
+				      noswap) >> 16);
 			} else {
-				length = (cond_le32_to_cpu(buf_ptr[3], noswap) >> 16);
+				length =
+				    (cond_le32_to_cpu(buf_ptr[3], noswap) >>
+				     16);
 			}
 			length += 20;
 		}
@@ -2604,10 +2703,10 @@
 }
 
 /* Tasklet that processes dma receive buffers */
-static void dma_rcv_tasklet (unsigned long data)
+static void dma_rcv_tasklet(unsigned long data)
 {
-	struct dma_rcv_ctx *d = (struct dma_rcv_ctx*)data;
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct dma_rcv_ctx *d = (struct dma_rcv_ctx *)data;
+	struct ti_ohci *ohci = (struct ti_ohci *)(d->ohci);
 	unsigned int split_left, idx, offset, rescount;
 	unsigned char tcode;
 	int length, bytes_left, ack;
@@ -2620,20 +2719,26 @@
 
 	idx = d->buf_ind;
 	offset = d->buf_offset;
-	buf_ptr = d->buf_cpu[idx] + offset/4;
+	buf_ptr = d->buf_cpu[idx] + offset / 4;
 
 	rescount = le32_to_cpu(d->prg_cpu[idx]->status) & 0xffff;
 	bytes_left = d->buf_size - rescount - offset;
 
 	while (bytes_left > 0) {
-		tcode = (cond_le32_to_cpu(buf_ptr[0], ohci->no_swap_incoming) >> 4) & 0xf;
+		tcode =
+		    (cond_le32_to_cpu(buf_ptr[0], ohci->no_swap_incoming) >> 4)
+		    & 0xf;
 
 		/* packet_length() will return < 4 for an error */
-		length = packet_length(d, idx, buf_ptr, offset, tcode, ohci->no_swap_incoming);
-
-		if (length < 4) { /* something is wrong */
-			sprintf(msg,"Unexpected tcode 0x%x(0x%08x) in AR ctx=%d, length=%d",
-				tcode, cond_le32_to_cpu(buf_ptr[0], ohci->no_swap_incoming),
+		length =
+		    packet_length(d, idx, buf_ptr, offset, tcode,
+				  ohci->no_swap_incoming);
+
+		if (length < 4) {	/* something is wrong */
+			sprintf(msg,
+				"Unexpected tcode 0x%x(0x%08x) in AR ctx=%d, length=%d",
+				tcode, cond_le32_to_cpu(buf_ptr[0],
+							ohci->no_swap_incoming),
 				d->ctx, length);
 			ohci1394_stop_context(ohci, d->ctrlClear, msg);
 			spin_unlock_irqrestore(&d->lock, flags);
@@ -2647,20 +2752,20 @@
 			DBGMSG("Split packet rcv'd");
 			if (length > d->split_buf_size) {
 				ohci1394_stop_context(ohci, d->ctrlClear,
-					     "Split packet size exceeded");
+						      "Split packet size exceeded");
 				d->buf_ind = idx;
 				d->buf_offset = offset;
 				spin_unlock_irqrestore(&d->lock, flags);
 				return;
 			}
 
-			if (le32_to_cpu(d->prg_cpu[(idx+1)%d->num_desc]->status)
+			if (le32_to_cpu
+			    (d->prg_cpu[(idx + 1) % d->num_desc]->status)
 			    == d->buf_size) {
 				/* Other part of packet not written yet.
 				 * this should never happen I think
 				 * anyway we'll get it on the next call.  */
-				PRINT(KERN_INFO,
-				      "Got only half a packet!");
+				PRINT(KERN_INFO, "Got only half a packet!");
 				d->buf_ind = idx;
 				d->buf_offset = offset;
 				spin_unlock_irqrestore(&d->lock, flags);
@@ -2669,38 +2774,38 @@
 
 			split_left = length;
 			split_ptr = (char *)d->spb;
-			memcpy(split_ptr,buf_ptr,d->buf_size-offset);
-			split_left -= d->buf_size-offset;
-			split_ptr += d->buf_size-offset;
+			memcpy(split_ptr, buf_ptr, d->buf_size - offset);
+			split_left -= d->buf_size - offset;
+			split_ptr += d->buf_size - offset;
 			insert_dma_buffer(d, idx);
-			idx = (idx+1) % d->num_desc;
+			idx = (idx + 1) % d->num_desc;
 			buf_ptr = d->buf_cpu[idx];
-			offset=0;
+			offset = 0;
 
 			while (split_left >= d->buf_size) {
-				memcpy(split_ptr,buf_ptr,d->buf_size);
+				memcpy(split_ptr, buf_ptr, d->buf_size);
 				split_ptr += d->buf_size;
 				split_left -= d->buf_size;
 				insert_dma_buffer(d, idx);
-				idx = (idx+1) % d->num_desc;
+				idx = (idx + 1) % d->num_desc;
 				buf_ptr = d->buf_cpu[idx];
 			}
 
 			if (split_left > 0) {
 				memcpy(split_ptr, buf_ptr, split_left);
 				offset = split_left;
-				buf_ptr += offset/4;
+				buf_ptr += offset / 4;
 			}
 		} else {
 			DBGMSG("Single packet rcv'd");
 			memcpy(d->spb, buf_ptr, length);
 			offset += length;
-			buf_ptr += length/4;
-			if (offset==d->buf_size) {
+			buf_ptr += length / 4;
+			if (offset == d->buf_size) {
 				insert_dma_buffer(d, idx);
-				idx = (idx+1) % d->num_desc;
+				idx = (idx + 1) % d->num_desc;
 				buf_ptr = d->buf_cpu[idx];
-				offset=0;
+				offset = 0;
 			}
 		}
 
@@ -2710,27 +2815,36 @@
 			if (!ohci->no_swap_incoming)
 				packet_swab(d->spb, tcode);
 			DBGMSG("Packet received from node"
-				" %d ack=0x%02X spd=%d tcode=0x%X"
-				" length=%d ctx=%d tlabel=%d",
-				(d->spb[1]>>16)&0x3f,
-				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f,
-				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>21)&0x3,
-				tcode, length, d->ctx,
-				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>10)&0x3f);
-
-			ack = (((cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f)
-				== 0x11) ? 1 : 0;
+			       " %d ack=0x%02X spd=%d tcode=0x%X"
+			       " length=%d ctx=%d tlabel=%d",
+			       (d->spb[1] >> 16) & 0x3f,
+			       (cond_le32_to_cpu
+				(d->spb[length / 4 - 1],
+				 ohci->no_swap_incoming) >> 16) & 0x1f,
+			       (cond_le32_to_cpu
+				(d->spb[length / 4 - 1],
+				 ohci->no_swap_incoming) >> 21) & 0x3, tcode,
+			       length, d->ctx,
+			       (cond_le32_to_cpu
+				(d->spb[length / 4 - 1],
+				 ohci->no_swap_incoming) >> 10) & 0x3f);
+
+			ack =
+			    (((cond_le32_to_cpu
+			       (d->spb[length / 4 - 1],
+				ohci->no_swap_incoming) >> 16) & 0x1f)
+			     == 0x11) ? 1 : 0;
 
 			hpsb_packet_received(ohci->host, d->spb,
-					     length-4, ack);
+					     length - 4, ack);
 		}
 #ifdef OHCI1394_DEBUG
 		else
-			PRINT (KERN_DEBUG, "Got phy packet ctx=%d ... discarded",
-			       d->ctx);
+			PRINT(KERN_DEBUG, "Got phy packet ctx=%d ... discarded",
+			      d->ctx);
 #endif
 
-	       	rescount = le32_to_cpu(d->prg_cpu[idx]->status) & 0xffff;
+		rescount = le32_to_cpu(d->prg_cpu[idx]->status) & 0xffff;
 
 		bytes_left = d->buf_size - rescount - offset;
 
@@ -2743,71 +2857,88 @@
 }
 
 /* Bottom half that processes sent packets */
-static void dma_trm_tasklet (unsigned long data)
+static void dma_trm_tasklet(unsigned long data)
 {
-	struct dma_trm_ctx *d = (struct dma_trm_ctx*)data;
-	struct ti_ohci *ohci = (struct ti_ohci*)(d->ohci);
+	struct dma_trm_ctx *d = (struct dma_trm_ctx *)data;
+	struct ti_ohci *ohci = (struct ti_ohci *)(d->ohci);
 	struct hpsb_packet *packet, *ptmp;
 	unsigned long flags;
 	u32 status, ack;
-        size_t datasize;
+	size_t datasize;
 
 	spin_lock_irqsave(&d->lock, flags);
 
 	list_for_each_entry_safe(packet, ptmp, &d->fifo_list, driver_list) {
-                datasize = packet->data_size;
+		datasize = packet->data_size;
 		if (datasize && packet->type != hpsb_raw)
-			status = le32_to_cpu(
-				d->prg_cpu[d->sent_ind]->end.status) >> 16;
+			status =
+			    le32_to_cpu(d->prg_cpu[d->sent_ind]->end.
+					status) >> 16;
 		else
-			status = le32_to_cpu(
-				d->prg_cpu[d->sent_ind]->begin.status) >> 16;
+			status =
+			    le32_to_cpu(d->prg_cpu[d->sent_ind]->begin.
+					status) >> 16;
 
 		if (status == 0)
-			/* this packet hasn't been sent yet*/
+			/* this packet hasn't been sent yet */
 			break;
 
 #ifdef OHCI1394_DEBUG
 		if (datasize)
-			if (((le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>4)&0xf) == 0xa)
-				DBGMSG("Stream packet sent to channel %d tcode=0x%X "
-				       "ack=0x%X spd=%d dataLength=%d ctx=%d",
-				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>8)&0x3f,
-				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>4)&0xf,
-				       status&0x1f, (status>>5)&0x3,
-				       le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])>>16,
-				       d->ctx);
+			if (((le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0]) >>
+			      4) & 0xf) == 0xa)
+				DBGMSG
+				    ("Stream packet sent to channel %d tcode=0x%X "
+				     "ack=0x%X spd=%d dataLength=%d ctx=%d",
+				     (le32_to_cpu
+				      (d->prg_cpu[d->sent_ind]->
+				       data[0]) >> 8) & 0x3f,
+				     (le32_to_cpu
+				      (d->prg_cpu[d->sent_ind]->
+				       data[0]) >> 4) & 0xf, status & 0x1f,
+				     (status >> 5) & 0x3,
+				     le32_to_cpu(d->prg_cpu[d->sent_ind]->
+						 data[1]) >> 16, d->ctx);
 			else
-				DBGMSG("Packet sent to node %d tcode=0x%X tLabel="
-				       "0x%02X ack=0x%X spd=%d dataLength=%d ctx=%d",
-				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])>>16)&0x3f,
-				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>4)&0xf,
-				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>10)&0x3f,
-				       status&0x1f, (status>>5)&0x3,
-				       le32_to_cpu(d->prg_cpu[d->sent_ind]->data[3])>>16,
-				       d->ctx);
+				DBGMSG
+				    ("Packet sent to node %d tcode=0x%X tLabel="
+				     "0x%02X ack=0x%X spd=%d dataLength=%d ctx=%d",
+				     (le32_to_cpu
+				      (d->prg_cpu[d->sent_ind]->
+				       data[1]) >> 16) & 0x3f,
+				     (le32_to_cpu
+				      (d->prg_cpu[d->sent_ind]->
+				       data[0]) >> 4) & 0xf,
+				     (le32_to_cpu
+				      (d->prg_cpu[d->sent_ind]->
+				       data[0]) >> 10) & 0x3f, status & 0x1f,
+				     (status >> 5) & 0x3,
+				     le32_to_cpu(d->prg_cpu[d->sent_ind]->
+						 data[3]) >> 16, d->ctx);
 		else
 			DBGMSG("Packet sent to node %d tcode=0x%X tLabel="
 			       "0x%02X ack=0x%X spd=%d data=0x%08X ctx=%d",
-                                (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])
-                                        >>16)&0x3f,
-                                (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])
-                                        >>4)&0xf,
-                                (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])
-                                        >>10)&0x3f,
-                                status&0x1f, (status>>5)&0x3,
-                                le32_to_cpu(d->prg_cpu[d->sent_ind]->data[3]),
-                                d->ctx);
+			       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])
+				>> 16) & 0x3f,
+			       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])
+				>> 4) & 0xf,
+			       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])
+				>> 10) & 0x3f,
+			       status & 0x1f, (status >> 5) & 0x3,
+			       le32_to_cpu(d->prg_cpu[d->sent_ind]->data[3]),
+			       d->ctx);
 #endif
 
 		if (status & 0x10) {
 			ack = status & 0xf;
 		} else {
 			switch (status & 0x1f) {
-			case EVT_NO_STATUS: /* that should never happen */
-			case EVT_RESERVED_A: /* that should never happen */
-			case EVT_LONG_PACKET: /* that should never happen */
-				PRINT(KERN_WARNING, "Received OHCI evt_* error 0x%x", status & 0x1f);
+			case EVT_NO_STATUS:	/* that should never happen */
+			case EVT_RESERVED_A:	/* that should never happen */
+			case EVT_LONG_PACKET:	/* that should never happen */
+				PRINT(KERN_WARNING,
+				      "Received OHCI evt_* error 0x%x",
+				      status & 0x1f);
 				ack = ACKX_SEND_ERROR;
 				break;
 			case EVT_MISSING_ACK:
@@ -2816,8 +2947,10 @@
 			case EVT_UNDERRUN:
 				ack = ACKX_SEND_ERROR;
 				break;
-			case EVT_OVERRUN: /* that should never happen */
-				PRINT(KERN_WARNING, "Received OHCI evt_* error 0x%x", status & 0x1f);
+			case EVT_OVERRUN:	/* that should never happen */
+				PRINT(KERN_WARNING,
+				      "Received OHCI evt_* error 0x%x",
+				      status & 0x1f);
 				ack = ACKX_SEND_ERROR;
 				break;
 			case EVT_DESCRIPTOR_READ:
@@ -2825,8 +2958,10 @@
 			case EVT_DATA_WRITE:
 				ack = ACKX_SEND_ERROR;
 				break;
-			case EVT_BUS_RESET: /* that should never happen */
-				PRINT(KERN_WARNING, "Received OHCI evt_* error 0x%x", status & 0x1f);
+			case EVT_BUS_RESET:	/* that should never happen */
+				PRINT(KERN_WARNING,
+				      "Received OHCI evt_* error 0x%x",
+				      status & 0x1f);
 				ack = ACKX_SEND_ERROR;
 				break;
 			case EVT_TIMEOUT:
@@ -2835,9 +2970,11 @@
 			case EVT_TCODE_ERR:
 				ack = ACKX_SEND_ERROR;
 				break;
-			case EVT_RESERVED_B: /* that should never happen */
-			case EVT_RESERVED_C: /* that should never happen */
-				PRINT(KERN_WARNING, "Received OHCI evt_* error 0x%x", status & 0x1f);
+			case EVT_RESERVED_B:	/* that should never happen */
+			case EVT_RESERVED_C:	/* that should never happen */
+				PRINT(KERN_WARNING,
+				      "Received OHCI evt_* error 0x%x",
+				      status & 0x1f);
 				ack = ACKX_SEND_ERROR;
 				break;
 			case EVT_UNKNOWN:
@@ -2845,7 +2982,9 @@
 				ack = ACKX_SEND_ERROR;
 				break;
 			default:
-				PRINT(KERN_ERR, "Unhandled OHCI evt_* error 0x%x", status & 0x1f);
+				PRINT(KERN_ERR,
+				      "Unhandled OHCI evt_* error 0x%x",
+				      status & 0x1f);
 				ack = ACKX_SEND_ERROR;
 				BUG();
 			}
@@ -2856,12 +2995,13 @@
 
 		if (datasize) {
 			pci_unmap_single(ohci->dev,
-					 cpu_to_le32(d->prg_cpu[d->sent_ind]->end.address),
-					 datasize, PCI_DMA_TODEVICE);
+					 cpu_to_le32(d->prg_cpu[d->sent_ind]->
+						     end.address), datasize,
+					 PCI_DMA_TODEVICE);
 			OHCI_DMA_FREE("single Xmit data packet");
 		}
 
-		d->sent_ind = (d->sent_ind+1)%d->num_desc;
+		d->sent_ind = (d->sent_ind + 1) % d->num_desc;
 		d->free_prgs++;
 	}
 
@@ -2877,17 +3017,18 @@
 
 		if (d->type == DMA_CTX_ISO) {
 			/* disable interrupts */
-			reg_write(d->ohci, OHCI1394_IsoRecvIntMaskClear, 1 << d->ctx);
-			ohci1394_unregister_iso_tasklet(d->ohci, &d->ohci->ir_legacy_tasklet);
+			reg_write(d->ohci, OHCI1394_IsoRecvIntMaskClear,
+				  1 << d->ctx);
+			ohci1394_unregister_iso_tasklet(d->ohci,
+							&d->ohci->
+							ir_legacy_tasklet);
 		} else {
 			tasklet_kill(&d->task);
 		}
 	}
 }
 
-
-static void free_dma_rcv_ctx(struct dma_rcv_ctx *d, int method,
-                             struct work_struct *work)
+static void free_dma_rcv_ctx(struct dma_rcv_ctx *d)
 {
 	int i;
 	struct ti_ohci *ohci = d->ohci;
@@ -2898,35 +3039,32 @@
 	DBGMSG("Freeing dma_rcv_ctx %d", d->ctx);
 
 	if (d->buf_cpu) {
-		for (i=0; i<d->num_desc; i++)
+		for (i = 0; i < d->num_desc; i++)
 			if (d->buf_cpu[i] && d->buf_bus[i]) {
-				pci_free_consistent(
-					ohci->dev, d->buf_size,
-					d->buf_cpu[i], d->buf_bus[i]);
+				pci_free_consistent(ohci->dev, d->buf_size,
+						    d->buf_cpu[i],
+						    d->buf_bus[i]);
 				OHCI_DMA_FREE("consistent dma_rcv buf[%d]", i);
 			}
 		kfree(d->buf_cpu);
 		kfree(d->buf_bus);
 	}
+
 	if (d->prg_cpu) {
-		for (i=0; i<d->num_desc; i++)
+		for (i = 0; i < d->num_desc; i++)
 			if (d->prg_cpu[i] && d->prg_bus[i]) {
-				pci_pool_free(d->prg_pool, d->prg_cpu[i], d->prg_bus[i]);
+				pci_pool_free(d->prg_pool, d->prg_cpu[i],
+					      d->prg_bus[i]);
 				OHCI_DMA_FREE("consistent dma_rcv prg[%d]", i);
 			}
-                if (method == OHCI_FREE_DMA_CTX_DIRECT) {
-                        pci_pool_destroy(d->prg_pool);
-                        OHCI_DMA_FREE("dma_rcv prg pool");
-                } else if (method == OHCI_FREE_DMA_CTX_DELAYED) {
-                        schedule_work(work);
-                } else {
-                       PRINT(KERN_ERR, "Invalid method passed - %d", method);
-                }
+		pci_pool_destroy(d->prg_pool);
+		OHCI_DMA_FREE("dma_rcv prg pool");
 
 		kfree(d->prg_cpu);
 		kfree(d->prg_bus);
 	}
-	if (d->spb) kfree(d->spb);
+	if (d->spb)
+		kfree(d->spb);
 
 	/* Mark this context as freed. */
 	d->ohci = NULL;
@@ -2951,95 +3089,95 @@
 	d->ctrlClear = 0;
 	d->cmdPtr = 0;
 
-	d->buf_cpu = kmalloc(d->num_desc * sizeof(quadlet_t*), GFP_ATOMIC);
+	d->buf_cpu = kmalloc(d->num_desc * sizeof(quadlet_t *), GFP_ATOMIC);
 	d->buf_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_ATOMIC);
 
 	if (d->buf_cpu == NULL || d->buf_bus == NULL) {
 		PRINT(KERN_ERR, "Failed to allocate dma buffer");
-                free_dma_rcv_ctx(d, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+		free_dma_rcv_ctx(d);
 		return -ENOMEM;
 	}
-	memset(d->buf_cpu, 0, d->num_desc * sizeof(quadlet_t*));
+	memset(d->buf_cpu, 0, d->num_desc * sizeof(quadlet_t *));
 	memset(d->buf_bus, 0, d->num_desc * sizeof(dma_addr_t));
 
-	d->prg_cpu = kmalloc(d->num_desc * sizeof(struct dma_cmd*),
-				GFP_ATOMIC);
+	d->prg_cpu = kmalloc(d->num_desc * sizeof(struct dma_cmd *),
+			     GFP_ATOMIC);
 	d->prg_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_ATOMIC);
 
 	if (d->prg_cpu == NULL || d->prg_bus == NULL) {
 		PRINT(KERN_ERR, "Failed to allocate dma prg");
-                free_dma_rcv_ctx(d, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+		free_dma_rcv_ctx(d);
 		return -ENOMEM;
 	}
-	memset(d->prg_cpu, 0, d->num_desc * sizeof(struct dma_cmd*));
+	memset(d->prg_cpu, 0, d->num_desc * sizeof(struct dma_cmd *));
 	memset(d->prg_bus, 0, d->num_desc * sizeof(dma_addr_t));
 
 	d->spb = kmalloc(d->split_buf_size, GFP_ATOMIC);
 
 	if (d->spb == NULL) {
 		PRINT(KERN_ERR, "Failed to allocate split buffer");
-                free_dma_rcv_ctx(d, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+		free_dma_rcv_ctx(d);
 		return -ENOMEM;
 	}
 
 	d->prg_pool = pci_pool_create("ohci1394 rcv prg", ohci->dev,
-				sizeof(struct dma_cmd), 4, 0);
+				      sizeof(struct dma_cmd), 4, 0);
 	OHCI_DMA_ALLOC("dma_rcv prg pool");
 
-	for (i=0; i<d->num_desc; i++) {
+	for (i = 0; i < d->num_desc; i++) {
 		d->buf_cpu[i] = pci_alloc_consistent(ohci->dev,
 						     d->buf_size,
-						     d->buf_bus+i);
+						     d->buf_bus + i);
 		OHCI_DMA_ALLOC("consistent dma_rcv buf[%d]", i);
 
 		if (d->buf_cpu[i] != NULL) {
 			memset(d->buf_cpu[i], 0, d->buf_size);
 		} else {
-			PRINT(KERN_ERR,
-			      "Failed to allocate dma buffer");
-                	free_dma_rcv_ctx(d, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+			PRINT(KERN_ERR, "Failed to allocate dma buffer");
+			free_dma_rcv_ctx(d);
 			return -ENOMEM;
 		}
 
-		d->prg_cpu[i] = pci_pool_alloc(d->prg_pool, SLAB_KERNEL, d->prg_bus+i);
+		d->prg_cpu[i] =
+		    pci_pool_alloc(d->prg_pool, SLAB_KERNEL, d->prg_bus + i);
 		OHCI_DMA_ALLOC("pool dma_rcv prg[%d]", i);
 
-                if (d->prg_cpu[i] != NULL) {
-                        memset(d->prg_cpu[i], 0, sizeof(struct dma_cmd));
+		if (d->prg_cpu[i] != NULL) {
+			memset(d->prg_cpu[i], 0, sizeof(struct dma_cmd));
 		} else {
-			PRINT(KERN_ERR,
-			      "Failed to allocate dma prg");
-                	free_dma_rcv_ctx(d, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+			PRINT(KERN_ERR, "Failed to allocate dma prg");
+			free_dma_rcv_ctx(d);
 			return -ENOMEM;
 		}
 	}
 
-        spin_lock_init(&d->lock);
+	spin_lock_init(&d->lock);
 
 	if (type == DMA_CTX_ISO) {
 		ohci1394_init_iso_tasklet(&ohci->ir_legacy_tasklet,
 					  OHCI_ISO_MULTICHANNEL_RECEIVE,
-					  dma_rcv_tasklet, (unsigned long) d);
+					  dma_rcv_tasklet, (unsigned long)d);
 		if (ohci1394_register_iso_tasklet(ohci,
-						  &ohci->ir_legacy_tasklet) < 0) {
+						  &ohci->ir_legacy_tasklet) <
+		    0) {
 			PRINT(KERN_ERR, "No IR DMA context available");
-                	free_dma_rcv_ctx(d, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+			free_dma_rcv_ctx(d);
 			return -EBUSY;
 		}
 
 		/* the IR context can be assigned to any DMA context
 		 * by ohci1394_register_iso_tasklet */
 		d->ctx = ohci->ir_legacy_tasklet.context;
-		d->ctrlSet = OHCI1394_IsoRcvContextControlSet + 32*d->ctx;
-		d->ctrlClear = OHCI1394_IsoRcvContextControlClear + 32*d->ctx;
-		d->cmdPtr = OHCI1394_IsoRcvCommandPtr + 32*d->ctx;
-		d->ctxtMatch = OHCI1394_IsoRcvContextMatch + 32*d->ctx;
+		d->ctrlSet = OHCI1394_IsoRcvContextControlSet + 32 * d->ctx;
+		d->ctrlClear = OHCI1394_IsoRcvContextControlClear + 32 * d->ctx;
+		d->cmdPtr = OHCI1394_IsoRcvCommandPtr + 32 * d->ctx;
+		d->ctxtMatch = OHCI1394_IsoRcvContextMatch + 32 * d->ctx;
 	} else {
 		d->ctrlSet = context_base + OHCI1394_ContextControlSet;
 		d->ctrlClear = context_base + OHCI1394_ContextControlClear;
 		d->cmdPtr = context_base + OHCI1394_ContextCommandPtr;
 
-		tasklet_init (&d->task, dma_rcv_tasklet, (unsigned long) d);
+		tasklet_init(&d->task, dma_rcv_tasklet, (unsigned long)d);
 	}
 
 	return 0;
@@ -3056,9 +3194,10 @@
 	DBGMSG("Freeing dma_trm_ctx %d", d->ctx);
 
 	if (d->prg_cpu) {
-		for (i=0; i<d->num_desc; i++)
+		for (i = 0; i < d->num_desc; i++)
 			if (d->prg_cpu[i] && d->prg_bus[i]) {
-				pci_pool_free(d->prg_pool, d->prg_cpu[i], d->prg_bus[i]);
+				pci_pool_free(d->prg_pool, d->prg_cpu[i],
+					      d->prg_bus[i]);
 				OHCI_DMA_FREE("pool dma_trm prg[%d]", i);
 			}
 		pci_pool_destroy(d->prg_pool);
@@ -3086,7 +3225,7 @@
 	d->ctrlClear = 0;
 	d->cmdPtr = 0;
 
-	d->prg_cpu = kmalloc(d->num_desc * sizeof(struct at_dma_prg*),
+	d->prg_cpu = kmalloc(d->num_desc * sizeof(struct at_dma_prg *),
 			     GFP_KERNEL);
 	d->prg_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_KERNEL);
 
@@ -3095,35 +3234,36 @@
 		free_dma_trm_ctx(d);
 		return -ENOMEM;
 	}
-	memset(d->prg_cpu, 0, d->num_desc * sizeof(struct at_dma_prg*));
+	memset(d->prg_cpu, 0, d->num_desc * sizeof(struct at_dma_prg *));
 	memset(d->prg_bus, 0, d->num_desc * sizeof(dma_addr_t));
 
 	d->prg_pool = pci_pool_create("ohci1394 trm prg", ohci->dev,
-				sizeof(struct at_dma_prg), 4, 0);
+				      sizeof(struct at_dma_prg), 4, 0);
 	OHCI_DMA_ALLOC("dma_rcv prg pool");
 
 	for (i = 0; i < d->num_desc; i++) {
-		d->prg_cpu[i] = pci_pool_alloc(d->prg_pool, SLAB_KERNEL, d->prg_bus+i);
+		d->prg_cpu[i] =
+		    pci_pool_alloc(d->prg_pool, SLAB_KERNEL, d->prg_bus + i);
 		OHCI_DMA_ALLOC("pool dma_trm prg[%d]", i);
 
-                if (d->prg_cpu[i] != NULL) {
-                        memset(d->prg_cpu[i], 0, sizeof(struct at_dma_prg));
+		if (d->prg_cpu[i] != NULL) {
+			memset(d->prg_cpu[i], 0, sizeof(struct at_dma_prg));
 		} else {
-			PRINT(KERN_ERR,
-			      "Failed to allocate at dma prg");
+			PRINT(KERN_ERR, "Failed to allocate at dma prg");
 			free_dma_trm_ctx(d);
 			return -ENOMEM;
 		}
 	}
 
-        spin_lock_init(&d->lock);
+	spin_lock_init(&d->lock);
 
 	/* initialize tasklet */
 	if (type == DMA_CTX_ISO) {
-		ohci1394_init_iso_tasklet(&ohci->it_legacy_tasklet, OHCI_ISO_TRANSMIT,
-					  dma_trm_tasklet, (unsigned long) d);
-		if (ohci1394_register_iso_tasklet(ohci,
-						  &ohci->it_legacy_tasklet) < 0) {
+		ohci1394_init_iso_tasklet(&ohci->it_legacy_tasklet,
+					  OHCI_ISO_TRANSMIT, dma_trm_tasklet,
+					  (unsigned long)d);
+		if (ohci1394_register_iso_tasklet
+		    (ohci, &ohci->it_legacy_tasklet) < 0) {
 			PRINT(KERN_ERR, "No IT DMA context available");
 			free_dma_trm_ctx(d);
 			return -EBUSY;
@@ -3132,19 +3272,21 @@
 		/* IT can be assigned to any context by register_iso_tasklet */
 		d->ctx = ohci->it_legacy_tasklet.context;
 		d->ctrlSet = OHCI1394_IsoXmitContextControlSet + 16 * d->ctx;
-		d->ctrlClear = OHCI1394_IsoXmitContextControlClear + 16 * d->ctx;
+		d->ctrlClear =
+		    OHCI1394_IsoXmitContextControlClear + 16 * d->ctx;
 		d->cmdPtr = OHCI1394_IsoXmitCommandPtr + 16 * d->ctx;
 	} else {
 		d->ctrlSet = context_base + OHCI1394_ContextControlSet;
 		d->ctrlClear = context_base + OHCI1394_ContextControlClear;
 		d->cmdPtr = context_base + OHCI1394_ContextCommandPtr;
-		tasklet_init (&d->task, dma_trm_tasklet, (unsigned long)d);
+		tasklet_init(&d->task, dma_trm_tasklet, (unsigned long)d);
 	}
 
 	return 0;
 }
 
-static void ohci_set_hw_config_rom(struct hpsb_host *host, quadlet_t *config_rom)
+static void ohci_set_hw_config_rom(struct hpsb_host *host,
+				   quadlet_t * config_rom)
 {
 	struct ti_ohci *ohci = host->hostdata;
 
@@ -3154,9 +3296,8 @@
 	memcpy(ohci->csr_config_rom_cpu, config_rom, OHCI_CONFIG_ROM_LEN);
 }
 
-
 static quadlet_t ohci_hw_csr_reg(struct hpsb_host *host, int reg,
-                                 quadlet_t data, quadlet_t compare)
+				 quadlet_t data, quadlet_t compare)
 {
 	struct ti_ohci *ohci = host->hostdata;
 	int i;
@@ -3176,17 +3317,15 @@
 }
 
 static struct hpsb_host_driver ohci1394_driver = {
-	.owner =		THIS_MODULE,
-	.name =			OHCI1394_DRIVER_NAME,
-	.set_hw_config_rom =	ohci_set_hw_config_rom,
-	.transmit_packet =	ohci_transmit,
-	.devctl =		ohci_devctl,
-	.isoctl =               ohci_isoctl,
-	.hw_csr_reg =		ohci_hw_csr_reg,
+	.owner = THIS_MODULE,
+	.name = OHCI1394_DRIVER_NAME,
+	.set_hw_config_rom = ohci_set_hw_config_rom,
+	.transmit_packet = ohci_transmit,
+	.devctl = ohci_devctl,
+	.isoctl = ohci_isoctl,
+	.hw_csr_reg = ohci_hw_csr_reg,
 };
-
 
-
 /***********************************
  * PCI Driver Interface functions  *
  ***********************************/
@@ -3210,12 +3349,15 @@
 	if (version_printed++ == 0)
 		PRINT_G(KERN_INFO, "%s", version);
 
-        if (pci_enable_device(dev))
+	if (pci_enable_device(dev))
 		FAIL(-ENXIO, "Failed to enable OHCI hardware");
-        pci_set_master(dev);
+	pci_set_master(dev);
 
-	host = hpsb_alloc_host(&ohci1394_driver, sizeof(struct ti_ohci), &dev->dev);
-	if (!host) FAIL(-ENOMEM, "Failed to allocate host structure");
+	host =
+	    hpsb_alloc_host(&ohci1394_driver, sizeof(struct ti_ohci),
+			    &dev->dev);
+	if (!host)
+		FAIL(-ENOMEM, "Failed to allocate host structure");
 
 	ohci = host->hostdata;
 	ohci->dev = dev;
@@ -3243,7 +3385,6 @@
 		ohci->selfid_swap = 1;
 #endif
 
-
 #ifndef PCI_DEVICE_ID_NVIDIA_NFORCE2_FW
 #define PCI_DEVICE_ID_NVIDIA_NFORCE2_FW 0x006e
 #endif
@@ -3252,7 +3393,7 @@
 	 * a busreset.  */
 	if ((dev->vendor == PCI_VENDOR_ID_APPLE &&
 	     dev->device == PCI_DEVICE_ID_APPLE_UNI_N_FW) ||
-	    (dev->vendor ==  PCI_VENDOR_ID_NVIDIA &&
+	    (dev->vendor == PCI_VENDOR_ID_NVIDIA &&
 	     dev->device == PCI_DEVICE_ID_NVIDIA_NFORCE2_FW))
 		ohci->check_busreset = 1;
 
@@ -3267,7 +3408,8 @@
 	/* Seems PCMCIA handles this internally. Not sure why. Seems
 	 * pretty bogus to force a driver to special case this.  */
 #ifndef PCMCIA
-	if (!request_mem_region (ohci_base, OHCI1394_REGISTER_SIZE, OHCI1394_DRIVER_NAME))
+	if (!request_mem_region
+	    (ohci_base, OHCI1394_REGISTER_SIZE, OHCI1394_DRIVER_NAME))
 		FAIL(-ENOMEM, "MMIO resource (0x%lx - 0x%lx) unavailable",
 		     ohci_base, ohci_base + OHCI1394_REGISTER_SIZE);
 #endif
@@ -3281,8 +3423,8 @@
 
 	/* csr_config rom allocation */
 	ohci->csr_config_rom_cpu =
-		pci_alloc_consistent(ohci->dev, OHCI_CONFIG_ROM_LEN,
-				     &ohci->csr_config_rom_bus);
+	    pci_alloc_consistent(ohci->dev, OHCI_CONFIG_ROM_LEN,
+				 &ohci->csr_config_rom_bus);
 	OHCI_DMA_ALLOC("consistent csr_config_rom");
 	if (ohci->csr_config_rom_cpu == NULL)
 		FAIL(-ENOMEM, "Failed to allocate buffer config rom");
@@ -3290,12 +3432,13 @@
 
 	/* self-id dma buffer allocation */
 	ohci->selfid_buf_cpu =
-		pci_alloc_consistent(ohci->dev, OHCI1394_SI_DMA_BUF_SIZE,
-                      &ohci->selfid_buf_bus);
+	    pci_alloc_consistent(ohci->dev, OHCI1394_SI_DMA_BUF_SIZE,
+				 &ohci->selfid_buf_bus);
 	OHCI_DMA_ALLOC("consistent selfid_buf");
 
 	if (ohci->selfid_buf_cpu == NULL)
-		FAIL(-ENOMEM, "Failed to allocate DMA buffer for self-id packets");
+		FAIL(-ENOMEM,
+		     "Failed to allocate DMA buffer for self-id packets");
 	ohci->init_state = OHCI_INIT_HAVE_SELFID_BUFFER;
 
 	if ((unsigned long)ohci->selfid_buf_cpu & 0x1fff)
@@ -3351,15 +3494,12 @@
 	mdelay(50);
 
 	/* Determine the number of available IR and IT contexts. */
-	ohci->nb_iso_rcv_ctx =
-		get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
-	DBGMSG("%d iso receive contexts available",
-	       ohci->nb_iso_rcv_ctx);
+	ohci->nb_iso_rcv_ctx = get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
+	DBGMSG("%d iso receive contexts available", ohci->nb_iso_rcv_ctx);
 
 	ohci->nb_iso_xmit_ctx =
-		get_nb_iso_ctx(ohci, OHCI1394_IsoXmitIntMaskSet);
-	DBGMSG("%d iso transmit contexts available",
-	       ohci->nb_iso_xmit_ctx);
+	    get_nb_iso_ctx(ohci, OHCI1394_IsoXmitIntMaskSet);
+	DBGMSG("%d iso transmit contexts available", ohci->nb_iso_xmit_ctx);
 
 	/* Set the usage bits for non-existent contexts so they can't
 	 * be allocated */
@@ -3369,18 +3509,21 @@
 	INIT_LIST_HEAD(&ohci->iso_tasklet_list);
 	spin_lock_init(&ohci->iso_tasklet_list_lock);
 	ohci->ISO_channel_usage = 0;
-        spin_lock_init(&ohci->IR_channel_lock);
-
-	/* the IR DMA context is allocated on-demand; mark it inactive */
-	ohci->ir_legacy_context.ohci = NULL;
-        ohci->ir_legacy_context.prg_pool = NULL;
-
-	/* same for the IT DMA context */
+	spin_lock_init(&ohci->IR_channel_lock);
+	
+	if (alloc_dma_rcv_ctx(ohci, &ohci->ir_legacy_context,
+			      DMA_CTX_ISO, 0, IR_NUM_DESC,
+			      IR_BUF_SIZE, IR_SPLIT_BUF_SIZE,
+			      OHCI1394_IsoRcvContextBase) < 0) {
+		FAIL(-ENOMEM, "Failed to allocate IR Legacy DMA context");
+	}
+	/* IT DMA context is allocated on demand, mark it as inactive */
 	ohci->it_legacy_context.ohci = NULL;
 
 	if (request_irq(dev->irq, ohci_irq_handler, SA_SHIRQ,
-			 OHCI1394_DRIVER_NAME, ohci))
-		FAIL(-ENOMEM, "Failed to allocate shared interrupt %d", dev->irq);
+			OHCI1394_DRIVER_NAME, ohci))
+		FAIL(-ENOMEM, "Failed to allocate shared interrupt %d",
+		     dev->irq);
 
 	ohci->init_state = OHCI_INIT_HAVE_IRQ;
 	ohci_initialize(ohci);
@@ -3388,7 +3531,7 @@
 	/* Set certain csr values */
 	host->csr.guid_hi = reg_read(ohci, OHCI1394_GUIDHi);
 	host->csr.guid_lo = reg_read(ohci, OHCI1394_GUIDLo);
-	host->csr.cyc_clk_acc = 100;  /* how do we determine clk accuracy? */
+	host->csr.cyc_clk_acc = 100;	/* how do we determine clk accuracy? */
 	host->csr.max_rec = (reg_read(ohci, OHCI1394_BusOptions) >> 12) & 0xf;
 	host->csr.lnk_spd = reg_read(ohci, OHCI1394_BusOptions) & 0x7;
 
@@ -3396,32 +3539,17 @@
 	if (hpsb_add_host(host))
 		FAIL(-ENOMEM, "Failed to register host with highlevel");
 
-        INIT_WORK(&ohci->irlc_free_dma, ohci_free_irlc_pci_pool,
-                        ohci->ir_legacy_context.prg_pool);
-
 	ohci->init_state = OHCI_INIT_DONE;
 
 	return 0;
 #undef FAIL
 }
 
-static void ohci_free_irlc_pci_pool(void *data)
-{
-        if (data == NULL)
-                return;
-        pci_pool_destroy(data);
-        OHCI_DMA_FREE("dma_rcv prg pool");
-        return;
-}
-
 static void ohci1394_pci_remove(struct pci_dev *pdev)
 {
 	struct ti_ohci *ohci;
 	struct device *dev;
 
-        /* Ensure all dma ctx are freed */
-        flush_scheduled_work();
-
 	ohci = pci_get_drvdata(pdev);
 	if (!ohci)
 		return;
@@ -3430,6 +3558,7 @@
 
 	switch (ohci->init_state) {
 	case OHCI_INIT_DONE:
+		stop_dma_rcv_ctx(&ohci->ir_legacy_context);
 		hpsb_remove_host(ohci->host);
 
 		/* Clear out BUS Options */
@@ -3466,23 +3595,25 @@
 		/* The ohci_soft_reset() stops all DMA contexts, so we
 		 * dont need to do this.  */
 		/* Free AR dma */
-                free_dma_rcv_ctx(&ohci->ar_req_context, OHCI_FREE_DMA_CTX_DIRECT, NULL);
-                free_dma_rcv_ctx(&ohci->ar_resp_context, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+		free_dma_rcv_ctx(&ohci->ar_req_context);
+		free_dma_rcv_ctx(&ohci->ar_resp_context);
 
 		/* Free AT dma */
 		free_dma_trm_ctx(&ohci->at_req_context);
 		free_dma_trm_ctx(&ohci->at_resp_context);
 
 		/* Free IR dma */
-                free_dma_rcv_ctx(&ohci->ir_legacy_context, OHCI_FREE_DMA_CTX_DIRECT, NULL);
+		free_dma_rcv_ctx(&ohci->ir_legacy_context);
 
 		/* Free IT dma */
 		free_dma_trm_ctx(&ohci->it_legacy_context);
 
+		/* Free IR legacy dma */
+		free_dma_rcv_ctx(&ohci->ir_legacy_context);
+
 	case OHCI_INIT_HAVE_SELFID_BUFFER:
 		pci_free_consistent(ohci->dev, OHCI1394_SI_DMA_BUF_SIZE,
-				    ohci->selfid_buf_cpu,
-				    ohci->selfid_buf_bus);
+				    ohci->selfid_buf_cpu, ohci->selfid_buf_bus);
 		OHCI_DMA_FREE("consistent selfid_buf");
 
 	case OHCI_INIT_HAVE_CONFIG_ROM_BUFFER:
@@ -3501,20 +3632,22 @@
 #endif
 
 #ifdef CONFIG_PPC_PMAC
-	/* On UniNorth, power down the cable and turn off the chip
-	 * clock when the module is removed to save power on
-	 * laptops. Turning it back ON is done by the arch code when
-	 * pci_enable_device() is called */
-	{
-		struct device_node* of_node;
+		/* On UniNorth, power down the cable and turn off the chip
+		 * clock when the module is removed to save power on
+		 * laptops. Turning it back ON is done by the arch code when
+		 * pci_enable_device() is called */
+		{
+			struct device_node *of_node;
 
-		of_node = pci_device_to_OF_node(ohci->dev);
-		if (of_node) {
-			pmac_call_feature(PMAC_FTR_1394_ENABLE, of_node, 0, 0);
-			pmac_call_feature(PMAC_FTR_1394_CABLE_POWER, of_node, 0, 0);
+			of_node = pci_device_to_OF_node(ohci->dev);
+			if (of_node) {
+				pmac_call_feature(PMAC_FTR_1394_ENABLE, of_node,
+						  0, 0);
+				pmac_call_feature(PMAC_FTR_1394_CABLE_POWER,
+						  of_node, 0, 0);
+			}
 		}
-	}
-#endif /* CONFIG_PPC_PMAC */
+#endif				/* CONFIG_PPC_PMAC */
 
 	case OHCI_INIT_ALLOC_HOST:
 		pci_set_drvdata(ohci->dev, NULL);
@@ -3524,17 +3657,16 @@
 		put_device(dev);
 }
 
-
-static int ohci1394_pci_resume (struct pci_dev *pdev)
+static int ohci1394_pci_resume(struct pci_dev *pdev)
 {
 #ifdef CONFIG_PMAC_PBOOK
 	{
 		struct device_node *of_node;
 
 		/* Re-enable 1394 */
-		of_node = pci_device_to_OF_node (pdev);
+		of_node = pci_device_to_OF_node(pdev);
 		if (of_node)
-			pmac_call_feature (PMAC_FTR_1394_ENABLE, of_node, 0, 1);
+			pmac_call_feature(PMAC_FTR_1394_ENABLE, of_node, 0, 1);
 	}
 #endif
 
@@ -3543,15 +3675,14 @@
 	return 0;
 }
 
-
-static int ohci1394_pci_suspend (struct pci_dev *pdev, u32 state)
+static int ohci1394_pci_suspend(struct pci_dev *pdev, u32 state)
 {
 #ifdef CONFIG_PMAC_PBOOK
 	{
 		struct device_node *of_node;
 
 		/* Disable 1394 */
-		of_node = pci_device_to_OF_node (pdev);
+		of_node = pci_device_to_OF_node(pdev);
 		if (of_node)
 			pmac_call_feature(PMAC_FTR_1394_ENABLE, of_node, 0, 0);
 	}
@@ -3560,34 +3691,31 @@
 	return 0;
 }
 
-
 #define PCI_CLASS_FIREWIRE_OHCI     ((PCI_CLASS_SERIAL_FIREWIRE << 8) | 0x10)
 
 static struct pci_device_id ohci1394_pci_tbl[] = {
 	{
-		.class = 	PCI_CLASS_FIREWIRE_OHCI,
-		.class_mask = 	PCI_ANY_ID,
-		.vendor =	PCI_ANY_ID,
-		.device =	PCI_ANY_ID,
-		.subvendor =	PCI_ANY_ID,
-		.subdevice =	PCI_ANY_ID,
-	},
-	{ 0, },
+	 .class = PCI_CLASS_FIREWIRE_OHCI,
+	 .class_mask = PCI_ANY_ID,
+	 .vendor = PCI_ANY_ID,
+	 .device = PCI_ANY_ID,
+	 .subvendor = PCI_ANY_ID,
+	 .subdevice = PCI_ANY_ID,
+	 },
+	{0,},
 };
 
 MODULE_DEVICE_TABLE(pci, ohci1394_pci_tbl);
 
 static struct pci_driver ohci1394_pci_driver = {
-	.name =		OHCI1394_DRIVER_NAME,
-	.id_table =	ohci1394_pci_tbl,
-	.probe =	ohci1394_pci_probe,
-	.remove =	ohci1394_pci_remove,
-	.resume =	ohci1394_pci_resume,
-	.suspend =	ohci1394_pci_suspend,
+	.name = OHCI1394_DRIVER_NAME,
+	.id_table = ohci1394_pci_tbl,
+	.probe = ohci1394_pci_probe,
+	.remove = ohci1394_pci_remove,
+	.resume = ohci1394_pci_resume,
+	.suspend = ohci1394_pci_suspend,
 };
-
 
-
 /***********************************
  * OHCI1394 Video Interface        *
  ***********************************/
@@ -3597,7 +3725,7 @@
 
 int ohci1394_stop_context(struct ti_ohci *ohci, int reg, char *msg)
 {
-	int i=0;
+	int i = 0;
 
 	/* stop the channel program if it's still running */
 	reg_write(ohci, reg, 0x8000);
@@ -3605,21 +3733,23 @@
 	/* Wait until it effectively stops */
 	while (reg_read(ohci, reg) & 0x400) {
 		i++;
-		if (i>5000) {
+		if (i > 5000) {
 			PRINT(KERN_ERR,
-			      "Runaway loop while stopping context: %s...", msg ? msg : "");
+			      "Runaway loop while stopping context: %s...",
+			      msg ? msg : "");
 			return 1;
 		}
 
 		mb();
 		udelay(10);
 	}
-	if (msg) PRINT(KERN_ERR, "%s: dma prg stopped", msg);
+	if (msg)
+		PRINT(KERN_ERR, "%s: dma prg stopped", msg);
 	return 0;
 }
 
 void ohci1394_init_iso_tasklet(struct ohci1394_iso_tasklet *tasklet, int type,
-			       void (*func)(unsigned long), unsigned long data)
+			       void (*func) (unsigned long), unsigned long data)
 {
 	tasklet_init(&tasklet->tasklet, func, data);
 	tasklet->type = type;
@@ -3637,8 +3767,7 @@
 	if (tasklet->type == OHCI_ISO_TRANSMIT) {
 		n = ohci->nb_iso_xmit_ctx;
 		usage = &ohci->it_ctx_usage;
-	}
-	else {
+	} else {
 		n = ohci->nb_iso_rcv_ctx;
 		usage = &ohci->ir_ctx_usage;
 
@@ -3694,7 +3823,6 @@
 EXPORT_SYMBOL(ohci1394_register_iso_tasklet);
 EXPORT_SYMBOL(ohci1394_unregister_iso_tasklet);
 
-
 /***********************************
  * General module initialization   *
  ***********************************/
@@ -3703,7 +3831,7 @@
 MODULE_DESCRIPTION("Driver for PCI OHCI IEEE-1394 controllers");
 MODULE_LICENSE("GPL");
 
-static void __exit ohci1394_cleanup (void)
+static void __exit ohci1394_cleanup(void)
 {
 	pci_unregister_driver(&ohci1394_pci_driver);
 }

--=-UbDyivqTaeKBZpr/THiW
Content-Disposition: attachment; filename=ohci1394.h.patch
Content-Type: text/x-patch; name=ohci1394.h.patch; charset=utf-8
Content-Transfer-Encoding: 7bit

--- drivers/ieee1394/ohci1394.h.orig	2005-02-05 21:09:24.000000000 -0500
+++ drivers/ieee1394/ohci1394.h	2005-02-06 00:56:26.000000000 -0500
@@ -197,7 +197,6 @@
 				   it is safe to free the legacy API context */
 
 	struct dma_rcv_ctx ir_legacy_context;
-	struct work_struct irlc_free_dma;
 	struct ohci1394_iso_tasklet ir_legacy_tasklet;
 
         /* iso transmit */

--=-UbDyivqTaeKBZpr/THiW--




