Date: Wed, 12 Sep 2007 12:30:25 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] replace fw_notify() and fw_error() with dev_notice() and
	dev_err() (and printk() sometimes)
Message-ID: <20070912163025.GA2865@redhat.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="+QahgC5+KEYLbs62"
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--+QahgC5+KEYLbs62
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In response to the update of http://wiki.linux1394.org/ToDo and a slow
Monday, I wrote this patch, which replaces fw_notify() and fw_error()
with dev_notice() and dev_err().  I replaced a couple of calls early
in the initialization path with bare printk()s, because dev_*() on an
uninitialized struct device seemed somewhat pointless.

I tested this by creating a modified form of the patch that pushes the
dev_{notice,err}() calls outside their if blocks.  This let me find
the last place I was using an uninitialized struct device.
Unfortunately, I wasn't able to test the suspend/resume functions, or
the calls to "Out of memory when allocating bus reset event\n" and
"failed to login to %s LUN %04x\n"

And now, back to more important functionality improvements. . .

			-- JF

--+QahgC5+KEYLbs62
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="firewire-to-dev_log.patch"

--- linux-2.6.22.i686/drivers/firewire.orig/fw-card.c	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-card.c	2007-09-11 14:22:26.000000000 -0400
@@ -244,7 +244,8 @@
 		irm_id = card->irm_node->node_id;
 		if (!card->irm_node->link_on) {
 			new_root_id = card->local_node->node_id;
-			fw_notify("IRM has link off, making local node (%02x) root.\n",
+			dev_notice(card->device, "IRM has link off,"
+				   " making local node (%02x) root.\n",
 				  new_root_id);
 			goto pick_me;
 		}
@@ -283,7 +284,8 @@
 			 * root, and thus, IRM.
 			 */
 			new_root_id = card->local_node->node_id;
-			fw_notify("BM lock failed, making local node (%02x) root.\n",
+			dev_notice(card->device, "BM lock failed,"
+				   " making local node (%02x) root.\n",
 				  new_root_id);
 			goto pick_me;
 		}
@@ -359,7 +361,7 @@
 	spin_unlock_irqrestore(&card->lock, flags);
 
 	if (do_reset) {
-		fw_notify("phy config: card %d, new root=%x, gap_count=%d\n",
+		dev_notice(card->device, "phy config: card %d, new root=%x, gap_count=%d\n",
 			  card->index, new_root_id, gap_count);
 		fw_send_phy_config(card, new_root_id, generation, gap_count);
 		fw_core_initiate_bus_reset(card, 1);
--- linux-2.6.22.i686/drivers/firewire.orig/fw-cdev.c	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-cdev.c	2007-09-11 14:22:26.000000000 -0400
@@ -235,7 +235,8 @@
 
 	bus_reset = kzalloc(sizeof(*bus_reset), GFP_ATOMIC);
 	if (bus_reset == NULL) {
-		fw_notify("Out of memory when allocating bus reset event\n");
+		dev_notice(&(client->device->device),
+			   "Out of memory when allocating bus reset event\n");
 		return;
 	}
 
--- linux-2.6.22.i686/drivers/firewire.orig/fw-device.c	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-device.c	2007-09-11 15:27:06.000000000 -0400
@@ -563,7 +563,8 @@
 		 */
 		unit = kzalloc(sizeof(*unit), GFP_KERNEL);
 		if (unit == NULL) {
-			fw_error("failed to allocate memory for unit\n");
+			dev_err(&(device->device),
+				"failed to allocate memory for unit\n");
 			continue;
 		}
 
@@ -660,7 +661,8 @@
 			device->config_rom_retries++;
 			schedule_delayed_work(&device->work, RETRY_DELAY);
 		} else {
-			fw_notify("giving up on config rom for node id %x\n",
+			dev_notice(device->card->device,
+				   "giving up on config rom for node id %x\n",
 				  device->node_id);
 			if (device->node == device->card->root_node)
 				schedule_delayed_work(&device->card->work, 0);
@@ -688,7 +690,7 @@
 				fw_device_attributes,
 				&device->attribute_group);
 	if (device_add(&device->device)) {
-		fw_error("Failed to add device.\n");
+		printk(KERN_ERR KBUILD_MODNAME ": device_add() failed.\n");
 		goto error_with_cdev;
 	}
 
@@ -708,7 +710,7 @@
 		    FW_DEVICE_RUNNING) == FW_DEVICE_SHUTDOWN)
 		fw_device_shutdown(&device->work.work);
 	else
-		fw_notify("created new fw device %s "
+		dev_notice(&(device->device), "created new fw device %s "
 			  "(%d config rom retries, S%d00)\n",
 			  device->device.bus_id, device->config_rom_retries,
 			  1 << device->max_speed);
--- linux-2.6.22.i686/drivers/firewire.orig/fw-ohci.c	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-ohci.c	2007-09-11 14:56:23.000000000 -0400
@@ -228,7 +228,7 @@
 	msleep(2);
 	val = reg_read(ohci, OHCI1394_PhyControl);
 	if ((val & OHCI1394_PhyControl_ReadDone) == 0) {
-		fw_error("failed to set phy reg bits.\n");
+		dev_err(card->device, "failed to set phy reg bits.\n");
 		return -EBUSY;
 	}
 
@@ -586,7 +586,8 @@
 		if ((reg & CONTEXT_ACTIVE) == 0)
 			break;
 
-		fw_notify("context_stop: still active (0x%08x)\n", reg);
+		dev_notice(ctx->ohci->card.device,
+			   "context_stop: still active (0x%08x)\n", reg);
 		mdelay(1);
 	}
 }
@@ -829,7 +830,7 @@
 	if (reg_read(ohci, OHCI1394_CSRControl) & 0x80000000)
 		lock_old = cpu_to_be32(reg_read(ohci, OHCI1394_CSRData));
 	else
-		fw_notify("swap not done yet\n");
+		dev_notice(ohci->card.device, "swap not done yet\n");
 
 	fw_fill_response(&response, packet->header,
 			 RCODE_COMPLETE, &lock_old, sizeof(lock_old));
@@ -912,7 +913,8 @@
 
 	reg = reg_read(ohci, OHCI1394_NodeID);
 	if (!(reg & OHCI1394_NodeID_idValid)) {
-		fw_error("node ID not valid, new bus reset in progress\n");
+		dev_err(ohci->card.device,
+			"node ID not valid, new bus reset in progress\n");
 		return;
 	}
 	ohci->node_id = reg & 0xffff;
@@ -929,7 +931,7 @@
 
 	for (i = 1, j = 0; j < self_id_count; i += 2, j++) {
 		if (ohci->self_id_cpu[i] != ~ohci->self_id_cpu[i + 1])
-			fw_error("inconsistent self IDs\n");
+			dev_err(ohci->card.device, "inconsistent self IDs\n");
 		ohci->self_id_buffer[j] = le32_to_cpu(ohci->self_id_cpu[i]);
 	}
 
@@ -949,7 +951,7 @@
 
 	new_generation = (reg_read(ohci, OHCI1394_SelfIDCount) >> 16) & 0xff;
 	if (new_generation != generation) {
-		fw_notify("recursive bus reset detected, "
+		dev_notice(ohci->card.device, "recursive bus reset detected, "
 			  "discarding self ids\n");
 		return;
 	}
@@ -1077,7 +1079,7 @@
 	struct pci_dev *dev = to_pci_dev(card->device);
 
 	if (software_reset(ohci)) {
-		fw_error("Failed to reset ohci card.\n");
+		dev_err(card->device, "Failed to reset ohci card.\n");
 		return -EBUSY;
 	}
 
@@ -1165,7 +1167,8 @@
 
 	if (request_irq(dev->irq, irq_handler,
 			IRQF_SHARED, ohci_driver_name, ohci)) {
-		fw_error("Failed to allocate shared interrupt %d.\n",
+		dev_err(ohci->card.device,
+			"Failed to allocate shared interrupt %d.\n",
 			 dev->irq);
 		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
 				  ohci->config_rom, ohci->config_rom_bus);
@@ -1795,7 +1798,7 @@
 
 	ohci = kzalloc(sizeof(*ohci), GFP_KERNEL);
 	if (ohci == NULL) {
-		fw_error("Could not malloc fw_ohci data.\n");
+		printk( KERN_ERR KBUILD_MODNAME ": Could not alloc fw_ohci data.\n");
 		return -ENOMEM;
 	}
 
@@ -1803,7 +1806,7 @@
 
 	err = pci_enable_device(dev);
 	if (err) {
-		fw_error("Failed to enable OHCI hardware.\n");
+		printk( KERN_ERR KBUILD_MODNAME ": Failed to enable OHCI hardware.\n");
 		goto fail_put_card;
 	}
 
@@ -1818,13 +1821,13 @@
 
 	err = pci_request_region(dev, 0, ohci_driver_name);
 	if (err) {
-		fw_error("MMIO resource unavailable\n");
+		printk(KERN_ERR KBUILD_MODNAME ": MMIO resource unavailable\n");
 		goto fail_disable;
 	}
 
 	ohci->registers = pci_iomap(dev, 0, OHCI1394_REGISTER_SIZE);
 	if (ohci->registers == NULL) {
-		fw_error("Failed to remap registers\n");
+		printk( KERN_ERR KBUILD_MODNAME ": Failed to remap registers\n");
 		err = -ENXIO;
 		goto fail_iomem;
 	}
@@ -1854,7 +1857,7 @@
 	ohci->ir_context_list = kzalloc(size, GFP_KERNEL);
 
 	if (ohci->it_context_list == NULL || ohci->ir_context_list == NULL) {
-		fw_error("Out of memory for it/ir contexts.\n");
+		dev_err(ohci->card.device, "Out of memory for it/ir contexts.\n");
 		err = -ENOMEM;
 		goto fail_registers;
 	}
@@ -1865,7 +1868,7 @@
 					       &ohci->self_id_bus,
 					       GFP_KERNEL);
 	if (ohci->self_id_cpu == NULL) {
-		fw_error("Out of memory for self ID buffer.\n");
+		dev_err(ohci->card.device, "Out of memory for self ID buffer.\n");
 		err = -ENOMEM;
 		goto fail_registers;
 	}
@@ -1881,7 +1884,8 @@
 		goto fail_self_id;
 
 	ohci->version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
-	fw_notify("Added fw-ohci device %s, OHCI version %x.%x\n",
+	dev_notice(ohci->card.device, "Added device %s,"
+		   " OHCI version %x.%x\n",
 		  dev->dev.bus_id, ohci->version >> 16, ohci->version & 0xff);
 
 	return 0;
@@ -1928,7 +1932,7 @@
 	pci_disable_device(dev);
 	fw_card_put(&ohci->card);
 
-	fw_notify("Removed fw-ohci device.\n");
+	printk(KERN_NOTICE KBUILD_MODNAME ": Removed device.\n");
 }
 
 #ifdef CONFIG_PM
@@ -1941,12 +1945,14 @@
 	free_irq(pdev->irq, ohci);
 	err = pci_save_state(pdev);
 	if (err) {
-		fw_error("pci_save_state failed\n");
+		dev_err(ohci->card.device, "pci_save_state() failed\n");
 		return err;
 	}
 	err = pci_set_power_state(pdev, pci_choose_state(pdev, state));
-	if (err)
-		fw_error("pci_set_power_state failed with %d\n", err);
+	if (err) {
+		dev_err(ohci->card.device, "pci_set_power_state() failed\n");
+		return err;
+	}
 
 	return 0;
 }
@@ -1960,7 +1966,7 @@
 	pci_restore_state(pdev);
 	err = pci_enable_device(pdev);
 	if (err) {
-		fw_error("pci_enable_device failed\n");
+		dev_err(ohci->card.device, "pci_enable_device() failed\n");
 		return err;
 	}
 
--- linux-2.6.22.i686/drivers/firewire.orig/fw-sbp2.c	2007-09-11 15:51:27.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-sbp2.c	2007-09-11 14:22:26.000000000 -0400
@@ -328,7 +328,8 @@
 	if (length > header_size)
 		memcpy(status.data, payload + 8, length - header_size);
 	if (STATUS_GET_SOURCE(status) == 2 || STATUS_GET_SOURCE(status) == 3) {
-		fw_notify("non-orb related status write, not handled\n");
+		dev_notice(card->device,
+			   "non-orb related status write, not handled\n");
 		fw_send_response(card, request, RCODE_COMPLETE);
 		return;
 	}
@@ -348,7 +349,7 @@
 	if (&orb->link != &lu->orb_list)
 		orb->callback(orb, &status);
 	else
-		fw_error("status write for unknown orb\n");
+		dev_err(card->device, "status write for unknown orb\n");
 
 	kref_put(&orb->kref, free_orb);
 
@@ -504,20 +505,21 @@
 
 	retval = -EIO;
 	if (sbp2_cancel_orbs(lu) == 0) {
-		fw_error("orb reply timed out, rcode=0x%02x\n",
+		dev_err(&(device->device), "orb reply timed out, rcode=0x%02x\n",
 			 orb->base.rcode);
 		goto out;
 	}
 
 	if (orb->base.rcode != RCODE_COMPLETE) {
-		fw_error("management write failed, rcode 0x%02x\n",
+		dev_err(&(device->device),
+			"management write failed, rcode 0x%02x\n",
 			 orb->base.rcode);
 		goto out;
 	}
 
 	if (STATUS_GET_RESPONSE(orb->status) != 0 ||
 	    STATUS_GET_SBP_STATUS(orb->status) != 0) {
-		fw_error("error status: %d:%d\n",
+		dev_err(&(device->device), "error status: %d:%d\n",
 			 STATUS_GET_RESPONSE(orb->status),
 			 STATUS_GET_SBP_STATUS(orb->status));
 		goto out;
@@ -584,7 +586,7 @@
 		kfree(lu);
 	}
 	scsi_remove_host(shost);
-	fw_notify("released %s\n", tgt->unit->device.bus_id);
+	dev_notice(&(tgt->unit->device), "released %s\n", tgt->unit->device.bus_id);
 
 	put_device(&tgt->unit->device);
 	scsi_host_put(shost);
@@ -614,8 +616,9 @@
 		if (lu->retries++ < 5) {
 			schedule_delayed_work(&lu->work, DIV_ROUND_UP(HZ, 5));
 		} else {
-			fw_error("failed to login to %s LUN %04x\n",
-				 unit->device.bus_id, lu->lun);
+			dev_err(&(device->device),
+				"failed to login to %s LUN %04x\n",
+				unit->device.bus_id, lu->lun);
 			kref_put(&lu->tgt->kref, sbp2_release_target);
 		}
 		return;
@@ -631,7 +634,7 @@
 		response.command_block_agent.low;
 	lu->login_id = LOGIN_RESPONSE_GET_LOGIN_ID(response);
 
-	fw_notify("logged in to %s LUN %04x (%d retries)\n",
+	dev_notice(&(device->device), "logged in to %s LUN %04x (%d retries)\n",
 		  unit->device.bus_id, lu->lun, lu->retries);
 
 #if 0
@@ -768,7 +771,7 @@
 	}
 
 	if (tgt->workarounds)
-		fw_notify("Workarounds for %s: 0x%x "
+		dev_notice(&(tgt->unit->device), "Workarounds for %s: 0x%x "
 			  "(firmware_revision 0x%06x, model_id 0x%06x)\n",
 			  tgt->unit->device.bus_id,
 			  tgt->workarounds, firmware_revision, model);
@@ -861,7 +864,7 @@
 				     SBP2_RECONNECT_REQUEST,
 				     lu->login_id, NULL) < 0) {
 		if (lu->retries++ >= 5) {
-			fw_error("failed to reconnect to %s\n",
+			dev_err(&(device->device), "failed to reconnect to %s\n",
 				 unit->device.bus_id);
 			/* Fall back and try to log in again. */
 			lu->retries = 0;
@@ -875,7 +878,7 @@
 	lu->tgt->node_id      = node_id;
 	lu->tgt->address_high = local_node_id << 16;
 
-	fw_notify("reconnected to %s LUN %04x (%d retries)\n",
+	dev_notice(&(device->device), "reconnected to %s LUN %04x (%d retries)\n",
 		  unit->device.bus_id, lu->lun, lu->retries);
 
 	sbp2_agent_reset(lu);
@@ -1059,7 +1062,8 @@
 		while (sg_len) {
 			/* FIXME: This won't get us out of the pinch. */
 			if (unlikely(j >= ARRAY_SIZE(orb->page_table))) {
-				fw_error("page table overflow\n");
+				dev_err(&(device->device),
+					"page table overflow\n");
 				goto fail_page_table;
 			}
 			l = min(sg_len, SBP2_MAX_SG_ELEMENT_LENGTH);
@@ -1116,7 +1120,8 @@
 	 * transfer direction not handled.
 	 */
 	if (cmd->sc_data_direction == DMA_BIDIRECTIONAL) {
-		fw_error("Can't handle DMA_BIDIRECTIONAL, rejecting command\n");
+		dev_err(&(device->device),
+			"Can't handle DMA_BIDIRECTIONAL, rejecting command\n");
 		cmd->result = DID_ERROR << 16;
 		done(cmd);
 		return 0;
@@ -1124,7 +1129,7 @@
 
 	orb = kzalloc(sizeof(*orb), GFP_ATOMIC);
 	if (orb == NULL) {
-		fw_notify("failed to alloc orb\n");
+		dev_notice(&(device->device), "failed to alloc orb\n");
 		return SCSI_MLQUEUE_HOST_BUSY;
 	}
 
@@ -1224,7 +1229,7 @@
 {
 	struct sbp2_logical_unit *lu = cmd->device->hostdata;
 
-	fw_notify("sbp2_scsi_abort\n");
+	dev_notice(&(lu->tgt->unit->device), "sbp2_scsi_abort\n");
 	sbp2_agent_reset(lu);
 	sbp2_cancel_orbs(lu);
 
--- linux-2.6.22.i686/drivers/firewire.orig/fw-topology.c	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-topology.c	2007-09-11 14:22:26.000000000 -0400
@@ -189,19 +189,19 @@
 		next_sid = count_ports(sid, &port_count, &child_port_count);
 
 		if (next_sid == NULL) {
-			fw_error("Inconsistent extended self IDs.\n");
+			dev_err(card->device, "Inconsistent extended self IDs.\n");
 			return NULL;
 		}
 
 		q = *sid;
 		if (phy_id != SELF_ID_PHY_ID(q)) {
-			fw_error("PHY ID mismatch in self ID: %d != %d.\n",
+			dev_err(card->device, "PHY ID mismatch in self ID: %d != %d.\n",
 				 phy_id, SELF_ID_PHY_ID(q));
 			return NULL;
 		}
 
 		if (child_port_count > stack_depth) {
-			fw_error("Topology stack underflow\n");
+			dev_err(card->device, "Topology stack underflow\n");
 			return NULL;
 		}
 
@@ -215,7 +215,7 @@
 
 		node = fw_node_create(q, port_count, card->color);
 		if (node == NULL) {
-			fw_error("Out of memory while building topology.\n");
+			dev_err(card->device, "Out of memory while building topology.\n");
 			return NULL;
 		}
 
@@ -264,7 +264,7 @@
 		 */
 		if ((next_sid == end && parent_count != 0) ||
 		    (next_sid < end && parent_count != 1)) {
-			fw_error("Parent port inconsistency for node %d: "
+			dev_err(card->device, "Parent port inconsistency for node %d: "
 				 "parent_count=%d\n", phy_id, parent_count);
 			return NULL;
 		}
@@ -521,7 +521,7 @@
 	card->color++;
 
 	if (local_node == NULL) {
-		fw_error("topology build failed\n");
+		dev_err(card->device, "topology build failed\n");
 		/* FIXME: We need to issue a bus reset in this case. */
 	} else if (card->local_node == NULL) {
 		card->local_node = local_node;
--- linux-2.6.22.i686/drivers/firewire.orig/fw-transaction.c	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-transaction.c	2007-09-11 14:22:26.000000000 -0400
@@ -696,8 +696,9 @@
 	spin_unlock_irqrestore(&card->lock, flags);
 
 	if (&t->link == &card->transaction_list) {
-		fw_notify("Unsolicited response (source %x, tlabel %x)\n",
-			  source, tlabel);
+		dev_notice(card->device,
+			   "Unsolicited response (source %x, tlabel %x)\n",
+			   source, tlabel);
 		return;
 	}
 
--- linux-2.6.22.i686/drivers/firewire.orig/fw-transaction.h	2007-09-11 15:50:05.000000000 -0400
+++ linux-2.6.22.i686/drivers/firewire/fw-transaction.h	2007-09-11 16:07:51.000000000 -0400
@@ -79,9 +79,6 @@
 #define CSR_SPEED_MAP			0x2000
 #define CSR_SPEED_MAP_END		0x3000
 
-#define fw_notify(s, args...) printk(KERN_NOTICE KBUILD_MODNAME ": " s, ## args)
-#define fw_error(s, args...) printk(KERN_ERR KBUILD_MODNAME ": " s, ## args)
-
 static inline void
 fw_memcpy_from_be32(void *_dst, void *_src, size_t size)
 {

--+QahgC5+KEYLbs62--



