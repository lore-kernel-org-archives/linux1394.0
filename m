Date: Wed, 12 Sep 2007 23:37:28 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] replace fw_notify() and fw_error() with dev_notice() and
	dev_err() (and printk() sometimes)
In-Reply-To: <46E85982.2070904@s5r6.in-berlin.de>
Message-ID: <tkrat.d0ed60d5e60765aa@s5r6.in-berlin.de>
References: <20070912163025.GA2865@redhat.com>
	<46E85982.2070904@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> At the same time this means that card->device cannot be used for
> dev_printks in fw-core and fw-sbp2.

Updates:
  - rebase onto latest sources
  - don't use card->device in fw-core and fw-sbp2 because this prints
    fw-ohci's KBUILD_MODNAME and the PCI device ID
  - always use unit->device in fw-sbp2 because fw-sbp2 binds only to
    this device, not device->device
  - don't repeat bus_id in the messages
  - adjust from &(a->b) to &a->b style like elsewhere in Juju sources
  - adjust whitespace

Before patch, on i586:
-rw-r--r-- 1 stefan users 19209 Sep 12 23:27 drivers/firewire/firewire-ohci.ko
-rw-r--r-- 1 stefan users 16346 Sep 12 23:27 drivers/firewire/firewire-sbp2.ko

After patch:
-rw-r--r-- 1 stefan users 19691 Sep 12 23:27 drivers/firewire/firewire-ohci.ko
-rw-r--r-- 1 stefan users 16684 Sep 12 23:27 drivers/firewire/firewire-sbp2.ko

Looks like Kristian's homebrewed macros are the optimum after all.
Drop it?
---
 drivers/firewire/fw-ohci.c |   54 +++++++++++++++++------------
 drivers/firewire/fw-sbp2.c |   67 +++++++++++++++++++------------------
 2 files changed, 67 insertions(+), 54 deletions(-)

Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c
+++ linux/drivers/firewire/fw-ohci.c
@@ -230,7 +230,7 @@ ohci_update_phy_reg(struct fw_card *card
 	msleep(2);
 	val = reg_read(ohci, OHCI1394_PhyControl);
 	if ((val & OHCI1394_PhyControl_ReadDone) == 0) {
-		fw_error("failed to set phy reg bits.\n");
+		dev_err(card->device, "failed to set phy reg bits.\n");
 		return -EBUSY;
 	}
 
@@ -588,7 +588,8 @@ static void context_stop(struct context 
 		if ((reg & CONTEXT_ACTIVE) == 0)
 			break;
 
-		fw_notify("context_stop: still active (0x%08x)\n", reg);
+		dev_notice(ctx->ohci->card.device,
+			   "context_stop: still active (0x%08x)\n", reg);
 		mdelay(1);
 	}
 }
@@ -834,7 +835,7 @@ handle_local_lock(struct fw_ohci *ohci, 
 	if (reg_read(ohci, OHCI1394_CSRControl) & 0x80000000)
 		lock_old = cpu_to_be32(reg_read(ohci, OHCI1394_CSRData));
 	else
-		fw_notify("swap not done yet\n");
+		dev_notice(ohci->card.device, "swap not done yet\n");
 
 	fw_fill_response(&response, packet->header,
 			 RCODE_COMPLETE, &lock_old, sizeof(lock_old));
@@ -917,11 +918,12 @@ static void bus_reset_tasklet(unsigned l
 
 	reg = reg_read(ohci, OHCI1394_NodeID);
 	if (!(reg & OHCI1394_NodeID_idValid)) {
-		fw_notify("node ID not valid, new bus reset in progress\n");
+		dev_notice(ohci->card.device,
+			   "node ID not valid, new bus reset in progress\n");
 		return;
 	}
 	if ((reg & OHCI1394_NodeID_nodeNumber) == 63) {
-		fw_notify("malconfigured bus\n");
+		dev_notice(ohci->card.device, "malconfigured bus\n");
 		return;
 	}
 	ohci->node_id = reg & (OHCI1394_NodeID_busNumber |
@@ -940,7 +942,7 @@ static void bus_reset_tasklet(unsigned l
 
 	for (i = 1, j = 0; j < self_id_count; i += 2, j++) {
 		if (ohci->self_id_cpu[i] != ~ohci->self_id_cpu[i + 1])
-			fw_error("inconsistent self IDs\n");
+			dev_err(ohci->card.device, "inconsistent self IDs\n");
 		ohci->self_id_buffer[j] = le32_to_cpu(ohci->self_id_cpu[i]);
 	}
 	rmb();
@@ -961,8 +963,8 @@ static void bus_reset_tasklet(unsigned l
 
 	new_generation = (reg_read(ohci, OHCI1394_SelfIDCount) >> 16) & 0xff;
 	if (new_generation != generation) {
-		fw_notify("recursive bus reset detected, "
-			  "discarding self ids\n");
+		dev_notice(ohci->card.device, "recursive bus reset detected, "
+			   "discarding self ids\n");
 		return;
 	}
 
@@ -1061,7 +1063,7 @@ static irqreturn_t irq_handler(int irq, 
 	}
 
 	if (unlikely(event & OHCI1394_postedWriteErr))
-		fw_error("PCI posted write error\n");
+		dev_err(ohci->card.device, "PCI posted write error\n");
 
 	if (event & OHCI1394_cycle64Seconds) {
 		cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
@@ -1094,7 +1096,7 @@ static int ohci_enable(struct fw_card *c
 	struct pci_dev *dev = to_pci_dev(card->device);
 
 	if (software_reset(ohci)) {
-		fw_error("Failed to reset ohci card.\n");
+		dev_err(card->device, "Failed to reset ohci card.\n");
 		return -EBUSY;
 	}
 
@@ -1193,7 +1195,8 @@ static int ohci_enable(struct fw_card *c
 
 	if (request_irq(dev->irq, irq_handler,
 			IRQF_SHARED, ohci_driver_name, ohci)) {
-		fw_error("Failed to allocate shared interrupt %d.\n",
+		dev_err(ohci->card.device,
+			"Failed to allocate shared interrupt %d.\n",
 			 dev->irq);
 		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
 				  ohci->config_rom, ohci->config_rom_bus);
@@ -1823,7 +1826,8 @@ pci_probe(struct pci_dev *dev, const str
 
 	ohci = kzalloc(sizeof(*ohci), GFP_KERNEL);
 	if (ohci == NULL) {
-		fw_error("Could not malloc fw_ohci data.\n");
+		printk(KERN_ERR KBUILD_MODNAME
+		       ": Could not alloc fw_ohci data.\n");
 		return -ENOMEM;
 	}
 
@@ -1831,7 +1835,8 @@ pci_probe(struct pci_dev *dev, const str
 
 	err = pci_enable_device(dev);
 	if (err) {
-		fw_error("Failed to enable OHCI hardware.\n");
+		printk(KERN_ERR KBUILD_MODNAME
+		       ": Failed to enable OHCI hardware.\n");
 		goto fail_put_card;
 	}
 
@@ -1846,13 +1851,13 @@ pci_probe(struct pci_dev *dev, const str
 
 	err = pci_request_region(dev, 0, ohci_driver_name);
 	if (err) {
-		fw_error("MMIO resource unavailable\n");
+		printk(KERN_ERR KBUILD_MODNAME ": MMIO resource unavailable\n");
 		goto fail_disable;
 	}
 
 	ohci->registers = pci_iomap(dev, 0, OHCI1394_REGISTER_SIZE);
 	if (ohci->registers == NULL) {
-		fw_error("Failed to remap registers\n");
+		printk(KERN_ERR KBUILD_MODNAME ": Failed to remap registers\n");
 		err = -ENXIO;
 		goto fail_iomem;
 	}
@@ -1882,7 +1887,8 @@ pci_probe(struct pci_dev *dev, const str
 	ohci->ir_context_list = kzalloc(size, GFP_KERNEL);
 
 	if (ohci->it_context_list == NULL || ohci->ir_context_list == NULL) {
-		fw_error("Out of memory for it/ir contexts.\n");
+		dev_err(ohci->card.device,
+			"Out of memory for it/ir contexts.\n");
 		err = -ENOMEM;
 		goto fail_registers;
 	}
@@ -1893,7 +1899,8 @@ pci_probe(struct pci_dev *dev, const str
 					       &ohci->self_id_bus,
 					       GFP_KERNEL);
 	if (ohci->self_id_cpu == NULL) {
-		fw_error("Out of memory for self ID buffer.\n");
+		dev_err(ohci->card.device,
+			"Out of memory for self ID buffer.\n");
 		err = -ENOMEM;
 		goto fail_registers;
 	}
@@ -1909,8 +1916,8 @@ pci_probe(struct pci_dev *dev, const str
 		goto fail_self_id;
 
 	ohci->version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
-	fw_notify("Added fw-ohci device %s, OHCI version %x.%x\n",
-		  dev->dev.bus_id, ohci->version >> 16, ohci->version & 0xff);
+	dev_notice(ohci->card.device, "Added device %s, OHCI version %x.%x\n",
+		   dev->dev.bus_id, ohci->version >> 16, ohci->version & 0xff);
 
 	return 0;
 
@@ -1956,7 +1963,7 @@ static void pci_remove(struct pci_dev *d
 	pci_disable_device(dev);
 	fw_card_put(&ohci->card);
 
-	fw_notify("Removed fw-ohci device.\n");
+	printk(KERN_NOTICE KBUILD_MODNAME ": Removed device.\n");
 }
 
 #ifdef CONFIG_PM
@@ -1969,12 +1976,13 @@ static int pci_suspend(struct pci_dev *p
 	free_irq(pdev->irq, ohci);
 	err = pci_save_state(pdev);
 	if (err) {
-		fw_error("pci_save_state failed\n");
+		dev_err(ohci->card.device, "pci_save_state() failed\n");
 		return err;
 	}
 	err = pci_set_power_state(pdev, pci_choose_state(pdev, state));
 	if (err)
-		fw_error("pci_set_power_state failed with %d\n", err);
+		dev_err(ohci->card.device,
+			"pci_set_power_state() failed with %d\n", err);
 
 	return 0;
 }
@@ -1988,7 +1996,7 @@ static int pci_resume(struct pci_dev *pd
 	pci_restore_state(pdev);
 	err = pci_enable_device(pdev);
 	if (err) {
-		fw_error("pci_enable_device failed\n");
+		dev_err(ohci->card.device, "pci_enable_device() failed\n");
 		return err;
 	}
 
Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -363,7 +363,8 @@ sbp2_status_write(struct fw_card *card, 
 	if (length > header_size)
 		memcpy(status.data, payload + 8, length - header_size);
 	if (STATUS_GET_SOURCE(status) == 2 || STATUS_GET_SOURCE(status) == 3) {
-		fw_notify("non-orb related status write, not handled\n");
+		printk(KERN_NOTICE KBUILD_MODNAME
+		       ": non-orb related status write, not handled\n");
 		fw_send_response(card, request, RCODE_COMPLETE);
 		return;
 	}
@@ -383,7 +384,8 @@ sbp2_status_write(struct fw_card *card, 
 	if (&orb->link != &lu->orb_list)
 		orb->callback(orb, &status);
 	else
-		fw_error("status write for unknown orb\n");
+		printk(KERN_ERR KBUILD_MODNAME
+		       ": status write for unknown orb\n");
 
 	kref_put(&orb->kref, free_orb);
 
@@ -487,7 +489,8 @@ sbp2_send_management_orb(struct sbp2_log
 			 int generation, int function, int lun_or_login_id,
 			 void *response)
 {
-	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
+	struct fw_unit *unit = lu->tgt->unit;
+	struct fw_device *device = fw_device(unit->device.parent);
 	struct sbp2_management_orb *orb;
 	int retval = -ENOMEM;
 
@@ -540,22 +543,23 @@ sbp2_send_management_orb(struct sbp2_log
 
 	retval = -EIO;
 	if (sbp2_cancel_orbs(lu) == 0) {
-		fw_error("orb reply timed out, rcode=0x%02x\n",
-			 orb->base.rcode);
+		dev_err(&unit->device, "orb reply timed out, rcode=0x%02x\n",
+			orb->base.rcode);
 		goto out;
 	}
 
 	if (orb->base.rcode != RCODE_COMPLETE) {
-		fw_error("management write failed, rcode 0x%02x\n",
-			 orb->base.rcode);
+		dev_err(&unit->device,
+			"management write failed, rcode 0x%02x\n",
+			orb->base.rcode);
 		goto out;
 	}
 
 	if (STATUS_GET_RESPONSE(orb->status) != 0 ||
 	    STATUS_GET_SBP_STATUS(orb->status) != 0) {
-		fw_error("error status: %d:%d\n",
-			 STATUS_GET_RESPONSE(orb->status),
-			 STATUS_GET_SBP_STATUS(orb->status));
+		dev_err(&unit->device, "error status: %d:%d\n",
+			STATUS_GET_RESPONSE(orb->status),
+			STATUS_GET_SBP_STATUS(orb->status));
 		goto out;
 	}
 
@@ -620,7 +624,7 @@ static void sbp2_release_target(struct k
 		kfree(lu);
 	}
 	scsi_remove_host(shost);
-	fw_notify("released %s\n", tgt->unit->device.bus_id);
+	dev_notice(&tgt->unit->device, "released\n");
 
 	put_device(&tgt->unit->device);
 	scsi_host_put(shost);
@@ -653,8 +657,8 @@ static void sbp2_login(struct work_struc
 			queue_delayed_work(sbp2_wq, &lu->work,
 					   DIV_ROUND_UP(HZ, 5));
 		} else {
-			fw_error("failed to login to %s LUN %04x\n",
-				 unit->device.bus_id, lu->lun);
+			dev_err(&unit->device, "failed to login to LUN %04x\n",
+				lu->lun);
 			kref_put(&lu->tgt->kref, sbp2_release_target);
 		}
 		return;
@@ -670,8 +674,8 @@ static void sbp2_login(struct work_struc
 		response.command_block_agent.low;
 	lu->login_id = LOGIN_RESPONSE_GET_LOGIN_ID(response);
 
-	fw_notify("logged in to %s LUN %04x (%d retries)\n",
-		  unit->device.bus_id, lu->lun, lu->retries);
+	dev_notice(&unit->device, "logged in to LUN %04x (%d retries)\n",
+		   lu->lun, lu->retries);
 
 #if 0
 	/* FIXME: The linux1394 sbp2 does this last step. */
@@ -792,9 +796,9 @@ static void sbp2_init_workarounds(struct
 	unsigned w = sbp2_param_workarounds;
 
 	if (w)
-		fw_notify("Please notify linux1394-devel@lists.sourceforge.net "
-			  "if you need the workarounds parameter for %s\n",
-			  tgt->unit->device.bus_id);
+		dev_notice(&tgt->unit->device, "Please notify "
+			   "linux1394-devel@lists.sourceforge.net if you need "
+			   "the workarounds parameter for this device\n");
 
 	if (w & SBP2_WORKAROUND_OVERRIDE)
 		goto out;
@@ -814,10 +818,9 @@ static void sbp2_init_workarounds(struct
 	}
  out:
 	if (w)
-		fw_notify("Workarounds for %s: 0x%x "
-			  "(firmware_revision 0x%06x, model_id 0x%06x)\n",
-			  tgt->unit->device.bus_id,
-			  w, firmware_revision, model);
+		dev_notice(&tgt->unit->device, "using workarounds 0x%x "
+			   "(firmware_revision 0x%06x, model_id 0x%06x)\n",
+			   w, firmware_revision, model);
 	tgt->workarounds = w;
 }
 
@@ -908,8 +911,7 @@ static void sbp2_reconnect(struct work_s
 				     SBP2_RECONNECT_REQUEST,
 				     lu->login_id, NULL) < 0) {
 		if (lu->retries++ >= 5) {
-			fw_error("failed to reconnect to %s\n",
-				 unit->device.bus_id);
+			dev_err(&unit->device, "failed to reconnect\n");
 			/* Fall back and try to log in again. */
 			lu->retries = 0;
 			PREPARE_DELAYED_WORK(&lu->work, sbp2_login);
@@ -922,8 +924,8 @@ static void sbp2_reconnect(struct work_s
 	lu->tgt->node_id      = node_id;
 	lu->tgt->address_high = local_node_id << 16;
 
-	fw_notify("reconnected to %s LUN %04x (%d retries)\n",
-		  unit->device.bus_id, lu->lun, lu->retries);
+	dev_notice(&unit->device, "reconnected to LUN %04x (%d retries)\n",
+		   lu->lun, lu->retries);
 
 	sbp2_agent_reset(lu);
 	sbp2_cancel_orbs(lu);
@@ -1106,7 +1108,8 @@ sbp2_map_scatterlist(struct sbp2_command
 		while (sg_len) {
 			/* FIXME: This won't get us out of the pinch. */
 			if (unlikely(j >= ARRAY_SIZE(orb->page_table))) {
-				fw_error("page table overflow\n");
+				dev_err(&lu->tgt->unit->device,
+					"page table overflow\n");
 				goto fail_page_table;
 			}
 			l = min(sg_len, SBP2_MAX_SG_ELEMENT_LENGTH);
@@ -1153,7 +1156,8 @@ sbp2_map_scatterlist(struct sbp2_command
 static int sbp2_scsi_queuecommand(struct scsi_cmnd *cmd, scsi_done_fn_t done)
 {
 	struct sbp2_logical_unit *lu = cmd->device->hostdata;
-	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
+	struct fw_unit *unit = lu->tgt->unit;
+	struct fw_device *device = fw_device(unit->device.parent);
 	struct sbp2_command_orb *orb;
 	unsigned max_payload;
 	int retval = SCSI_MLQUEUE_HOST_BUSY;
@@ -1163,7 +1167,8 @@ static int sbp2_scsi_queuecommand(struct
 	 * transfer direction not handled.
 	 */
 	if (cmd->sc_data_direction == DMA_BIDIRECTIONAL) {
-		fw_error("Can't handle DMA_BIDIRECTIONAL, rejecting command\n");
+		dev_err(&unit->device,
+			"Can't handle DMA_BIDIRECTIONAL, rejecting command\n");
 		cmd->result = DID_ERROR << 16;
 		done(cmd);
 		return 0;
@@ -1171,7 +1176,7 @@ static int sbp2_scsi_queuecommand(struct
 
 	orb = kzalloc(sizeof(*orb), GFP_ATOMIC);
 	if (orb == NULL) {
-		fw_notify("failed to alloc orb\n");
+		dev_notice(&unit->device, "failed to alloc orb\n");
 		return SCSI_MLQUEUE_HOST_BUSY;
 	}
 
@@ -1271,7 +1276,7 @@ static int sbp2_scsi_abort(struct scsi_c
 {
 	struct sbp2_logical_unit *lu = cmd->device->hostdata;
 
-	fw_notify("sbp2_scsi_abort\n");
+	dev_notice(&lu->tgt->unit->device, "sbp2_scsi_abort\n");
 	sbp2_agent_reset(lu);
 	sbp2_cancel_orbs(lu);
 


-- 
Stefan Richter
-=====-=-=== =--= -==--
http://arcgraph.de/sr/




