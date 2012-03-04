Date: Sun, 4 Mar 2012 20:45:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [work in progress] firewire: ohci: handle register access failure
	in SCLK domain
Message-ID: <20120304204528.6bfa5a9e@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

So here is about half of the necessary implementation for SCLK loss handling.
The "fixme" comments in the ohci.h diff at the end of this patch indicate
which registers are not yet checked against regAccessFail in some or all of
their accesses.  In terms of functions that need to be modified yet, this
means:
	ohci_read_csr()
	ohci_write_csr()
	get_cycle_time()
	context_run()
	context_stop()
	detect_dead_context()
	ohci_flush_iso()
and possibly some of their callers.

The latter four functions may encounter regAccessFail only together with IR
contexts, not with AT, AR, or IT contexts.

ohci_read_csr() and ohci_write_csr() will need to have their function
prototypes changed to return 0 or -ERRNO.  This change needs to bubble up to
core.h::struct fw_card_driver and to firewire-core's call sites.

A thorough reader of the diff will notice that a great deal of failure
handling merely serves to limit the damage somewhat; recovery is hardly
possible anywhere.  Sometimes an error message in the log is still the only
effect.  However, my hope is that the whole regAccessFail affair will in
practice be limited to having to wait a bit in ohci_enable() for the SClk
signal to appear after LPS was switched on.

References: OHCI-1394 v1.1, sections 1.4.1, 4., and 6.1.

Oh, perhaps we should add optimizations for OHCI 1.0 chips because these
supposedly do not exhibit a regAccessFail flag.

This patch was only compile-tested so far.  I won't be applying anything
like this until each and every affected register access is converted.
Or we scale this down to a minimal change to ohci_enable() only and keep
the current irq_handler part for the rest of potential failures.
---
 drivers/firewire/ohci.c |  259 +++++++++++++++++++++++++++++-----------
 drivers/firewire/ohci.h |   47 ++++---
 2 files changed, 215 insertions(+), 91 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -200,6 +200,7 @@ struct fw_ohci {
 	 */
 	spinlock_t lock;
 
+	spinlock_t sclk_domain_reg_lock;
 	struct mutex phy_reg_mutex;
 
 	void *misc_buffer;
@@ -360,7 +361,7 @@ static void log_irqs(struct fw_ohci *ohc
 		return;
 
 	dev_notice(ohci->card.device,
-	    "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
+	    "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
 	    evt & OHCI1394_selfIDComplete	? " selfID"		: "",
 	    evt & OHCI1394_RQPkt		? " AR_req"		: "",
 	    evt & OHCI1394_RSPkt		? " AR_resp"		: "",
@@ -372,7 +373,6 @@ static void log_irqs(struct fw_ohci *ohc
 	    evt & OHCI1394_cycleTooLong		? " cycleTooLong"	: "",
 	    evt & OHCI1394_cycle64Seconds	? " cycle64Seconds"	: "",
 	    evt & OHCI1394_cycleInconsistent	? " cycleInconsistent"	: "",
-	    evt & OHCI1394_regAccessFail	? " regAccessFail"	: "",
 	    evt & OHCI1394_unrecoverableError	? " unrecoverableError"	: "",
 	    evt & OHCI1394_busReset		? " busReset"		: "",
 	    evt & ~(OHCI1394_selfIDComplete | OHCI1394_RQPkt |
@@ -380,8 +380,7 @@ static void log_irqs(struct fw_ohci *ohc
 		    OHCI1394_respTxComplete | OHCI1394_isochRx |
 		    OHCI1394_isochTx | OHCI1394_postedWriteErr |
 		    OHCI1394_cycleTooLong | OHCI1394_cycle64Seconds |
-		    OHCI1394_cycleInconsistent |
-		    OHCI1394_regAccessFail | OHCI1394_busReset)
+		    OHCI1394_cycleInconsistent | OHCI1394_busReset)
 						? " ?"			: "");
 }
 
@@ -545,6 +544,84 @@ static inline void flush_writes(const st
 	reg_read(ohci, OHCI1394_Version);
 }
 
+/* caller must hold sclk_domain_reg_lock */
+static int check_reg_access_fail(const struct fw_ohci *ohci)
+{
+	u32 reg = reg_read(ohci, OHCI1394_IntEventSet);
+
+	if (!~reg)
+		return -ENODEV; /* Card was ejected. */
+
+	if (reg & OHCI1394_regAccessFail) {
+		reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);
+		/* Clear the bit before any other reg_write in SCLK domain. */
+		mmiowb();
+		return -EAGAIN;
+	}
+
+	return 0;
+}
+
+static int __reg_rw_sclk(struct fw_ohci *ohci, int offset, u32 *data, bool read)
+{
+	unsigned long flags;
+	int ret;
+
+	spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
+	if (read)
+		*data = reg_read(ohci, offset);
+	else
+		reg_write(ohci, offset, *data);
+	ret = check_reg_access_fail(ohci);
+	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
+
+	return ret;
+}
+
+static int reg_rw_sclk(struct fw_ohci *ohci, int offset, u32 *data,
+		       bool can_sleep, bool read)
+{
+	int i, ret;
+
+	for (i = 0; ; i++) {
+		ret = __reg_rw_sclk(ohci, offset, data, read);
+		if (ret != -EAGAIN)
+			return ret;
+		if (i == 20)
+			break;
+		if (can_sleep)
+			msleep(50);
+	}
+	dev_err(ohci->card.device, "SClk off while %sing at 0x%03x\n",
+		read ? "read" : "writ", offset);
+
+	return ret;
+}
+
+/* accessors for registers in SCLK domain, for use in atomic contexts */
+
+static int reg_write_sclk(struct fw_ohci *ohci, int offset, u32 data)
+{
+	return reg_rw_sclk(ohci, offset, &data, false, false);
+}
+
+static int reg_read_sclk(struct fw_ohci *ohci, int offset, u32 *data)
+{
+	return reg_rw_sclk(ohci, offset, data, false, true);
+}
+
+/* accessors for registers in SCLK domain, for use in process contexts */
+
+static int reg_write_sclk_wait(struct fw_ohci *ohci, int offset, u32 data)
+{
+	return reg_rw_sclk(ohci, offset, &data, true, false);
+}
+
+static int reg_read_sclk_wait(struct fw_ohci *ohci, int offset, u32 *data)
+{
+	return reg_rw_sclk(ohci, offset, data, true, true);
+}
+
 /*
  * Beware!  read_phy_reg(), write_phy_reg(), update_phy_reg(), and
  * read_paged_phy_reg() require the caller to hold ohci->phy_reg_mutex.
@@ -554,13 +631,16 @@ static inline void flush_writes(const st
 static int read_phy_reg(struct fw_ohci *ohci, int addr)
 {
 	u32 val;
-	int i;
+	int i, ret;
 
-	reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
+	ret = reg_write_sclk_wait(ohci, OHCI1394_PhyControl,
+				  OHCI1394_PhyControl_Read(addr));
+	if (ret < 0)
+		return ret;
 	for (i = 0; i < 3 + 100; i++) {
-		val = reg_read(ohci, OHCI1394_PhyControl);
-		if (!~val)
-			return -ENODEV; /* Card was ejected. */
+		ret = reg_read_sclk_wait(ohci, OHCI1394_PhyControl, &val);
+		if (ret < 0)
+			return ret;
 
 		if (val & OHCI1394_PhyControl_ReadDone)
 			return OHCI1394_PhyControl_ReadData(val);
@@ -577,16 +657,18 @@ static int read_phy_reg(struct fw_ohci *
 	return -EBUSY;
 }
 
-static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
+static int write_phy_reg(struct fw_ohci *ohci, int addr, u32 val)
 {
-	int i;
+	int i, ret;
 
-	reg_write(ohci, OHCI1394_PhyControl,
-		  OHCI1394_PhyControl_Write(addr, val));
+	ret = reg_write_sclk_wait(ohci, OHCI1394_PhyControl,
+				  OHCI1394_PhyControl_Write(addr, val));
+	if (ret < 0)
+		return ret;
 	for (i = 0; i < 3 + 100; i++) {
-		val = reg_read(ohci, OHCI1394_PhyControl);
-		if (!~val)
-			return -ENODEV; /* Card was ejected. */
+		ret = reg_read_sclk_wait(ohci, OHCI1394_PhyControl, &val);
+		if (ret < 0)
+			return ret;
 
 		if (!(val & OHCI1394_PhyControl_WritePending))
 			return 0;
@@ -1531,7 +1613,8 @@ static void handle_local_lock(struct fw_
 	struct fw_packet response;
 	int tcode, length, ext_tcode, sel, try;
 	__be32 *payload, lock_old;
-	u32 lock_arg, lock_data;
+	u32 lock_arg, lock_data, reg;
+	unsigned long flags;
 
 	tcode = HEADER_GET_TCODE(packet->header[0]);
 	length = HEADER_GET_DATA_LENGTH(packet->header[3]);
@@ -1551,24 +1634,35 @@ static void handle_local_lock(struct fw_
 		goto out;
 	}
 
+	spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
+
 	sel = (csr - CSR_BUS_MANAGER_ID) / 4;
 	reg_write(ohci, OHCI1394_CSRData, lock_data);
 	reg_write(ohci, OHCI1394_CSRCompareData, lock_arg);
 	reg_write(ohci, OHCI1394_CSRControl, sel);
 
-	for (try = 0; try < 20; try++)
-		if (reg_read(ohci, OHCI1394_CSRControl) & 0x80000000) {
-			lock_old = cpu_to_be32(reg_read(ohci,
-							OHCI1394_CSRData));
+	for (try = 0; try < 20; try++) {
+		reg = reg_read(ohci, OHCI1394_CSRControl);
+		if (check_reg_access_fail(ohci))
+			break;
+
+		if (reg & OHCI1394_CSRControl_csrDone) {
+			lock_old = cpu_to_be32(reg_read(ohci, OHCI1394_CSRData));
+			if (check_reg_access_fail(ohci))
+				break;
+
 			fw_fill_response(&response, packet->header,
 					 RCODE_COMPLETE,
 					 &lock_old, sizeof(lock_old));
-			goto out;
+			goto out_unlock;
 		}
+	}
 
 	dev_err(ohci->card.device, "swap not done (CSR lock timeout)\n");
 	fw_fill_response(&response, packet->header, RCODE_BUSY, NULL, 0);
 
+ out_unlock:
+	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
  out:
 	fw_core_handle_response(&ohci->card, &response);
 }
@@ -1794,11 +1888,13 @@ static int get_self_id_pos(struct fw_ohc
  */
 static int find_and_insert_self_id(struct fw_ohci *ohci, int self_id_count)
 {
-	int reg, i, pos, status;
+	int ret, i, pos, status;
 	/* link active 1, speed 3, bridge 0, contender 1, more packets 0 */
-	u32 self_id = 0x8040c800;
+	u32 reg, self_id = 0x8040c800;
 
-	reg = reg_read(ohci, OHCI1394_NodeID);
+	ret = reg_read_sclk_wait(ohci, OHCI1394_NodeID, &reg);
+	if (ret < 0)
+		return ret;
 	if (!(reg & OHCI1394_NodeID_idValid)) {
 		dev_notice(ohci->card.device,
 			   "node ID not valid, new bus reset in progress\n");
@@ -1845,7 +1941,8 @@ static void bus_reset_work(struct work_s
 	dma_addr_t free_rom_bus = 0;
 	bool is_new_root;
 
-	reg = reg_read(ohci, OHCI1394_NodeID);
+	if (reg_read_sclk_wait(ohci, OHCI1394_NodeID, &reg) < 0)
+		return;
 	if (!(reg & OHCI1394_NodeID_idValid)) {
 		dev_notice(ohci->card.device,
 			   "node ID not valid, new bus reset in progress\n");
@@ -1860,8 +1957,8 @@ static void bus_reset_work(struct work_s
 
 	is_new_root = (reg & OHCI1394_NodeID_root) != 0;
 	if (!(ohci->is_root && is_new_root))
-		reg_write(ohci, OHCI1394_LinkControlSet,
-			  OHCI1394_LinkControl_cycleMaster);
+		reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
+				    OHCI1394_LinkControl_cycleMaster);
 	ohci->is_root = is_new_root;
 
 	reg = reg_read(ohci, OHCI1394_SelfIDCount);
@@ -2003,8 +2100,8 @@ static void bus_reset_work(struct work_s
 	}
 
 #ifdef CONFIG_FIREWIRE_OHCI_REMOTE_DMA
-	reg_write(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
-	reg_write(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
+	reg_write_sclk(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
+	reg_write_sclk(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
 #endif
 
 	spin_unlock_irqrestore(&ohci->lock, flags);
@@ -2079,9 +2176,6 @@ static irqreturn_t irq_handler(int irq,
 		}
 	}
 
-	if (unlikely(event & OHCI1394_regAccessFail))
-		dev_err(ohci->card.device, "register access failure\n");
-
 	if (unlikely(event & OHCI1394_postedWriteErr)) {
 		reg_read(ohci, OHCI1394_PostedWriteAddressHi);
 		reg_read(ohci, OHCI1394_PostedWriteAddressLo);
@@ -2095,8 +2189,8 @@ static irqreturn_t irq_handler(int irq,
 		if (printk_ratelimit())
 			dev_notice(ohci->card.device,
 				   "isochronous cycle too long\n");
-		reg_write(ohci, OHCI1394_LinkControlSet,
-			  OHCI1394_LinkControl_cycleMaster);
+		reg_write_sclk(ohci, OHCI1394_LinkControlSet,
+			       OHCI1394_LinkControl_cycleMaster);
 	}
 
 	if (unlikely(event & OHCI1394_cycleInconsistent)) {
@@ -2231,7 +2325,7 @@ static int ohci_enable(struct fw_card *c
 {
 	struct fw_ohci *ohci = fw_ohci(card);
 	struct pci_dev *dev = to_pci_dev(card->device);
-	u32 lps, seconds, version, irqs;
+	u32 lps, seconds, version, irqs, reg;
 	int i, ret;
 
 	if (software_reset(ohci)) {
@@ -2262,6 +2356,7 @@ static int ohci_enable(struct fw_card *c
 		dev_err(card->device, "failed to set Link Power Status\n");
 		return -EIO;
 	}
+	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);
 
 	if (ohci->quirks & QUIRK_TI_SLLZ059) {
 		ret = probe_tsb41ba3d(ohci);
@@ -2277,9 +2372,11 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_noByteSwapData);
 
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->self_id_bus);
-	reg_write(ohci, OHCI1394_LinkControlSet,
-		  OHCI1394_LinkControl_cycleTimerEnable |
-		  OHCI1394_LinkControl_cycleMaster);
+	ret = reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
+				  OHCI1394_LinkControl_cycleTimerEnable |
+				  OHCI1394_LinkControl_cycleMaster);
+	if (ret < 0)
+		return ret;
 
 	reg_write(ohci, OHCI1394_ATRetries,
 		  OHCI1394_MAX_AT_REQ_RETRIES |
@@ -2288,8 +2385,11 @@ static int ohci_enable(struct fw_card *c
 		  (200 << 16));
 
 	seconds = lower_32_bits(get_seconds());
-	reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << 25);
 	ohci->bus_time = seconds & ~0x3f;
+	ret = reg_write_sclk_wait(ohci, OHCI1394_IsochronousCycleTimer,
+				  seconds << 25);
+	if (ret < 0)
+		return ret;
 
 	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	if (version >= OHCI_VERSION_1_1) {
@@ -2299,9 +2399,16 @@ static int ohci_enable(struct fw_card *c
 	}
 
 	/* Get implemented bits of the priority arbitration request counter. */
-	reg_write(ohci, OHCI1394_FairnessControl, 0x3f);
-	ohci->pri_req_max = reg_read(ohci, OHCI1394_FairnessControl) & 0x3f;
-	reg_write(ohci, OHCI1394_FairnessControl, 0);
+	ret = reg_write_sclk_wait(ohci, OHCI1394_FairnessControl, 0x3f);
+	if (ret < 0)
+		return ret;
+	ret = reg_read_sclk_wait(ohci, OHCI1394_FairnessControl, &reg);
+	if (ret < 0)
+		return ret;
+	ret = reg_write_sclk_wait(ohci, OHCI1394_FairnessControl, 0);
+	if (ret < 0)
+		return ret;
+	ohci->pri_req_max = reg & 0x3f;
 	card->priority_budget_implemented = ohci->pri_req_max != 0;
 
 	reg_write(ohci, OHCI1394_PhyUpperBound, 0x00010000);
@@ -2361,24 +2468,20 @@ static int ohci_enable(struct fw_card *c
 		  be32_to_cpu(ohci->next_config_rom[2]));
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->next_config_rom_bus);
 
-	reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
+	ret = reg_write_sclk_wait(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
+	if (ret < 0)
+		goto out;
 
 	if (!(ohci->quirks & QUIRK_NO_MSI))
 		pci_enable_msi(dev);
-	if (request_irq(dev->irq, irq_handler,
-			pci_dev_msi_enabled(dev) ? 0 : IRQF_SHARED,
-			ohci_driver_name, ohci)) {
+	ret = request_irq(dev->irq, irq_handler,
+			  pci_dev_msi_enabled(dev) ? 0 : IRQF_SHARED,
+			  ohci_driver_name, ohci);
+	if (ret < 0) {
 		dev_err(card->device, "failed to allocate interrupt %d\n",
 			dev->irq);
 		pci_disable_msi(dev);
-
-		if (config_rom) {
-			dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
-					  ohci->next_config_rom,
-					  ohci->next_config_rom_bus);
-			ohci->next_config_rom = NULL;
-		}
-		return -EIO;
+		goto out;
 	}
 
 	irqs =	OHCI1394_reqTxComplete | OHCI1394_respTxComplete |
@@ -2386,7 +2489,6 @@ static int ohci_enable(struct fw_card *c
 		OHCI1394_isochTx | OHCI1394_isochRx |
 		OHCI1394_postedWriteErr |
 		OHCI1394_selfIDComplete |
-		OHCI1394_regAccessFail |
 		OHCI1394_cycle64Seconds |
 		OHCI1394_cycleInconsistent |
 		OHCI1394_unrecoverableError |
@@ -2400,9 +2502,11 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_linkEnable |
 		  OHCI1394_HCControl_BIBimageValid);
 
-	reg_write(ohci, OHCI1394_LinkControlSet,
-		  OHCI1394_LinkControl_rcvSelfID |
-		  OHCI1394_LinkControl_rcvPhyPkt);
+	ret = reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
+				  OHCI1394_LinkControl_rcvSelfID |
+				  OHCI1394_LinkControl_rcvPhyPkt);
+	if (ret < 0)
+		goto out;
 
 	ar_context_run(&ohci->ar_request_ctx);
 	ar_context_run(&ohci->ar_response_ctx);
@@ -2413,6 +2517,14 @@ static int ohci_enable(struct fw_card *c
 	fw_schedule_bus_reset(&ohci->card, false, true);
 
 	return 0;
+ out:
+	if (config_rom) {
+		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+				  ohci->next_config_rom,
+				  ohci->next_config_rom_bus);
+		ohci->next_config_rom = NULL;
+	}
+	return ret;
 }
 
 static int ohci_set_config_rom(struct fw_card *card,
@@ -2574,11 +2686,9 @@ static int ohci_enable_phys_dma(struct f
 
 	n = (node_id & 0xffc0) == LOCAL_BUS ? node_id & 0x3f : 63;
 	if (n < 32)
-		reg_write(ohci, OHCI1394_PhyReqFilterLoSet, 1 << n);
+		reg_write_sclk(ohci, OHCI1394_PhyReqFilterLoSet, 1 << n);
 	else
-		reg_write(ohci, OHCI1394_PhyReqFilterHiSet, 1 << (n - 32));
-
-	flush_writes(ohci);
+		reg_write_sclk(ohci, OHCI1394_PhyReqFilterHiSet, 1 << (n - 32));
  out:
 	spin_unlock_irqrestore(&ohci->lock, flags);
 
@@ -2866,16 +2976,23 @@ static int handle_it_packet(struct conte
 	return 1;
 }
 
-static void set_multichannel_mask(struct fw_ohci *ohci, u64 channels)
+static int set_multichannel_mask(struct fw_ohci *ohci, u64 channels)
 {
 	u32 hi = channels >> 32, lo = channels;
+	unsigned long flags;
+	int ret;
 
+	spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, ~hi);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, ~lo);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet, hi);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet, lo);
-	mmiowb();
-	ohci->mc_channels = channels;
+	ret = check_reg_access_fail(ohci);
+	if (ret == 0)
+		ohci->mc_channels = channels;
+	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
+
+	return ret;
 }
 
 static struct fw_iso_context *ohci_allocate_iso_context(struct fw_card *card,
@@ -2949,11 +3066,16 @@ static struct fw_iso_context *ohci_alloc
 	if (ret < 0)
 		goto out_with_header;
 
-	if (type == FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL)
-		set_multichannel_mask(ohci, 0);
+	if (type == FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {
+		ret = set_multichannel_mask(ohci, 0);
+		if (ret < 0)
+			goto out_with_context;
+	}
 
 	return &ctx->base;
 
+ out_with_context:
+	context_release(&ctx->context);
  out_with_header:
 	free_page((unsigned long)ctx->header);
  out:
@@ -3497,6 +3619,7 @@ static int __devinit pci_probe(struct pc
 	pci_set_drvdata(dev, ohci);
 
 	spin_lock_init(&ohci->lock);
+	spin_lock_init(&ohci->sclk_domain_reg_lock);
 	mutex_init(&ohci->phy_reg_mutex);
 
 	INIT_WORK(&ohci->bus_reset_work, bus_reset_work);
--- a/drivers/firewire/ohci.h
+++ b/drivers/firewire/ohci.h
@@ -6,9 +6,10 @@
 #define OHCI1394_Version                      0x000
 #define OHCI1394_GUID_ROM                     0x004
 #define OHCI1394_ATRetries                    0x008
-#define OHCI1394_CSRData                      0x00C
-#define OHCI1394_CSRCompareData               0x010
-#define OHCI1394_CSRControl                   0x014
+#define OHCI1394_CSRData                      0x00C	/* SCLK domain */
+#define OHCI1394_CSRCompareData               0x010	/* SCLK domain */
+#define OHCI1394_CSRControl                   0x014	/* SCLK domain */
+#define  OHCI1394_CSRControl_csrDone		0x80000000
 #define OHCI1394_ConfigROMhdr                 0x018
 #define OHCI1394_BusID                        0x01C
 #define OHCI1394_BusOptions                   0x020
@@ -31,10 +32,10 @@
 #define OHCI1394_SelfIDBuffer                 0x064
 #define OHCI1394_SelfIDCount                  0x068
 #define  OHCI1394_SelfIDCount_selfIDError	0x80000000
-#define OHCI1394_IRMultiChanMaskHiSet         0x070
-#define OHCI1394_IRMultiChanMaskHiClear       0x074
-#define OHCI1394_IRMultiChanMaskLoSet         0x078
-#define OHCI1394_IRMultiChanMaskLoClear       0x07C
+#define OHCI1394_IRMultiChanMaskHiSet         0x070	/* SCLK domain */
+#define OHCI1394_IRMultiChanMaskHiClear       0x074	/* SCLK domain */
+#define OHCI1394_IRMultiChanMaskLoSet         0x078	/* SCLK domain */
+#define OHCI1394_IRMultiChanMaskLoClear       0x07C	/* SCLK domain */
 #define OHCI1394_IntEventSet                  0x080
 #define OHCI1394_IntEventClear                0x084
 #define OHCI1394_IntMaskSet                   0x088
@@ -50,34 +51,34 @@
 #define OHCI1394_InitialBandwidthAvailable    0x0B0
 #define OHCI1394_InitialChannelsAvailableHi   0x0B4
 #define OHCI1394_InitialChannelsAvailableLo   0x0B8
-#define OHCI1394_FairnessControl              0x0DC
-#define OHCI1394_LinkControlSet               0x0E0
-#define OHCI1394_LinkControlClear             0x0E4
+#define OHCI1394_FairnessControl              0x0DC	/* fixme SCLK domain */
+#define OHCI1394_LinkControlSet               0x0E0	/* fixme SCLK domain */
+#define OHCI1394_LinkControlClear             0x0E4	/* fixme SCLK domain */
 #define   OHCI1394_LinkControl_rcvSelfID	(1 << 9)
 #define   OHCI1394_LinkControl_rcvPhyPkt	(1 << 10)
 #define   OHCI1394_LinkControl_cycleTimerEnable	(1 << 20)
 #define   OHCI1394_LinkControl_cycleMaster	(1 << 21)
 #define   OHCI1394_LinkControl_cycleSource	(1 << 22)
-#define OHCI1394_NodeID                       0x0E8
+#define OHCI1394_NodeID                       0x0E8	/* fixme SCLK domain */
 #define   OHCI1394_NodeID_idValid             0x80000000
 #define   OHCI1394_NodeID_root                0x40000000
 #define   OHCI1394_NodeID_nodeNumber          0x0000003f
 #define   OHCI1394_NodeID_busNumber           0x0000ffc0
-#define OHCI1394_PhyControl                   0x0EC
+#define OHCI1394_PhyControl                   0x0EC	/* SCLK domain */
 #define   OHCI1394_PhyControl_Read(addr)	(((addr) << 8) | 0x00008000)
 #define   OHCI1394_PhyControl_ReadDone		0x80000000
 #define   OHCI1394_PhyControl_ReadData(r)	(((r) & 0x00ff0000) >> 16)
 #define   OHCI1394_PhyControl_Write(addr, data)	(((addr) << 8) | (data) | 0x00004000)
 #define   OHCI1394_PhyControl_WritePending	0x00004000
-#define OHCI1394_IsochronousCycleTimer        0x0F0
-#define OHCI1394_AsReqFilterHiSet             0x100
-#define OHCI1394_AsReqFilterHiClear           0x104
-#define OHCI1394_AsReqFilterLoSet             0x108
-#define OHCI1394_AsReqFilterLoClear           0x10C
-#define OHCI1394_PhyReqFilterHiSet            0x110
-#define OHCI1394_PhyReqFilterHiClear          0x114
-#define OHCI1394_PhyReqFilterLoSet            0x118
-#define OHCI1394_PhyReqFilterLoClear          0x11C
+#define OHCI1394_IsochronousCycleTimer        0x0F0	/* fixme SCLK domain */
+#define OHCI1394_AsReqFilterHiSet             0x100	/* SCLK domain */
+#define OHCI1394_AsReqFilterHiClear           0x104	/* SCLK domain */
+#define OHCI1394_AsReqFilterLoSet             0x108	/* SCLK domain */
+#define OHCI1394_AsReqFilterLoClear           0x10C	/* SCLK domain */
+#define OHCI1394_PhyReqFilterHiSet            0x110	/* SCLK domain */
+#define OHCI1394_PhyReqFilterHiClear          0x114	/* SCLK domain */
+#define OHCI1394_PhyReqFilterLoSet            0x118	/* SCLK domain */
+#define OHCI1394_PhyReqFilterLoClear          0x11C	/* SCLK domain */
 #define OHCI1394_PhyUpperBound                0x120
 
 #define OHCI1394_AsReqTrContextBase           0x180
@@ -108,8 +109,8 @@
 
 /* Isochronous receive registers */
 #define OHCI1394_IsoRcvContextBase(n)         (0x400 + 32 * (n))
-#define OHCI1394_IsoRcvContextControlSet(n)   (0x400 + 32 * (n))
-#define OHCI1394_IsoRcvContextControlClear(n) (0x404 + 32 * (n))
+#define OHCI1394_IsoRcvContextControlSet(n)   (0x400 + 32 * (n)) /* fixme SCLK domain */
+#define OHCI1394_IsoRcvContextControlClear(n) (0x404 + 32 * (n)) /* fixme SCLK domain */
 #define OHCI1394_IsoRcvCommandPtr(n)          (0x40C + 32 * (n))
 #define OHCI1394_IsoRcvContextMatch(n)        (0x410 + 32 * (n))
 
-- 
Stefan Richter
-=====-===-- --== --=--
http://arcgraph.de/sr/



