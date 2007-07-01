Date: Sun, 1 Jul 2007 13:56:33 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 6/6] firewire: fw-sbp2: preallocate command ORB and page table
In-Reply-To: <tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>
Message-ID: <tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>
	<tkrat.d38eecdf453c8f84@s5r6.in-berlin.de>
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

to avoid allocations in the hot path.

This also fixes a typo in the size argument of
dma_unmap_single(...page_table...).

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

The diffstat is a little bit on the plus side, mostly because
deallocations (or precisely, DMA unmappings) occur twice:
In device removal path and in failure cases of the device addition path.
Maybe we should unify these paths.


 drivers/firewire/fw-sbp2.c |  147 +++++++++++++++++++------------------
 1 file changed, 79 insertions(+), 68 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -66,31 +66,6 @@ typedef void (*scsi_done_fn_t)(struct sc
 
 static const char sbp2_driver_name[] = "sbp2";
 
-struct sbp2_device {
-	struct kref kref;
-	struct fw_unit *unit;
-	struct fw_address_handler address_handler;
-	struct list_head orb_list;
-	u64 management_agent_address;
-	u64 command_block_agent_address;
-	u32 workarounds;
-	int login_id;
-
-	/*
-	 * We cache these addresses and only update them once we've
-	 * logged in or reconnected to the sbp2 device.  That way, any
-	 * IO to the device will automatically fail and get retried if
-	 * it happens in a window where the device is not ready to
-	 * handle it (e.g. after a bus reset but before we reconnect).
-	 */
-	int node_id;
-	int address_high;
-	int generation;
-
-	int retries;
-	struct delayed_work work;
-};
-
 #define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
 #define SBP2_MAX_SECTORS		255	/* Max sectors supported */
 #define SBP2_ORB_TIMEOUT		2000	/* Timeout in ms */
@@ -218,12 +193,38 @@ struct sbp2_command_orb {
 	} request;
 	struct scsi_cmnd *cmd;
 	scsi_done_fn_t done;
-	struct fw_unit *unit;
 
 	struct sbp2_pointer page_table[SG_ALL] __attribute__((aligned(8)));
 	dma_addr_t page_table_bus;
 };
 
+struct sbp2_device {
+	struct kref kref;
+	struct fw_unit *unit;
+	struct fw_address_handler address_handler;
+	struct list_head orb_list;		/* all pending ORBs */
+	struct sbp2_command_orb command_orb;	/* one preallocated ORB */
+
+	u64 management_agent_address;
+	u64 command_block_agent_address;
+	u32 workarounds;
+	int login_id;
+
+	/*
+	 * We cache these addresses and only update them once we've
+	 * logged in or reconnected to the sbp2 device.  That way, any
+	 * IO to the device will automatically fail and get retried if
+	 * it happens in a window where the device is not ready to
+	 * handle it (e.g. after a bus reset but before we reconnect).
+	 */
+	int node_id;
+	int address_high;
+	int generation;
+
+	int retries;
+	struct delayed_work work;
+};
+
 /*
  * List of devices with known bugs.
  *
@@ -534,11 +535,18 @@ static void release_sbp2_device(struct k
 	struct sbp2_device *sd = container_of(kref, struct sbp2_device, kref);
 	struct Scsi_Host *host =
 		container_of((void *)sd, struct Scsi_Host, hostdata[0]);
+	struct fw_device *device = fw_device(sd->unit->device.parent);
 
 	scsi_remove_host(host);
 	sbp2_send_management_orb(sd->unit, sd->node_id, sd->generation,
 				 SBP2_LOGOUT_REQUEST, sd->login_id, NULL);
+
 	fw_core_remove_address_handler(&sd->address_handler);
+	dma_unmap_single(device->card->device, sd->command_orb.base.request_bus,
+ 			 sizeof(sd->command_orb.request), DMA_TO_DEVICE);
+	dma_unmap_single(device->card->device, sd->command_orb.page_table_bus,
+ 			 sizeof(sd->command_orb.page_table), DMA_TO_DEVICE);
+
 	fw_notify("removed sbp2 unit %s\n", sd->unit->device.bus_id);
 	put_device(&sd->unit->device);
 	scsi_host_put(host);
@@ -617,6 +625,9 @@ static void sbp2_login(struct work_struc
 	kref_put(&sd->kref, release_sbp2_device);
 }
 
+static void
+complete_command_orb(struct sbp2_orb *base_orb, struct sbp2_status *status);
+
 static int sbp2_probe(struct device *dev)
 {
 	struct fw_unit *unit = fw_unit(dev);
@@ -624,6 +635,7 @@ static int sbp2_probe(struct device *dev
 	struct sbp2_device *sd;
 	struct fw_csr_iterator ci;
 	struct Scsi_Host *host;
+	struct sbp2_command_orb *orb;
 	int i, key, value, err;
 	u32 model, firmware_revision;
 
@@ -642,10 +654,24 @@ static int sbp2_probe(struct device *dev
 	sd->address_handler.address_callback = sbp2_status_write;
 	sd->address_handler.callback_data = sd;
 
+	orb = &sd->command_orb;
+	orb->base.callback = complete_command_orb;
+	orb->base.request_bus =
+		dma_map_single(device->card->device, &orb->request,
+			       sizeof(orb->request), DMA_TO_DEVICE);
+	if (dma_mapping_error(orb->base.request_bus))
+		goto fail_host;
+
+	orb->page_table_bus =
+		dma_map_single(device->card->device, &orb->page_table,
+			       sizeof(orb->page_table), DMA_TO_DEVICE);
+	if (dma_mapping_error(orb->page_table_bus))
+		goto fail_dma_mapping_request;
+
 	err = fw_core_add_address_handler(&sd->address_handler,
 					  &fw_high_memory_region);
 	if (err < 0)
-		goto fail_host;
+		goto fail_dma_mapping_page_table;
 
 	err = fw_device_enable_phys_dma(device);
 	if (err < 0)
@@ -710,6 +736,12 @@ static int sbp2_probe(struct device *dev
 
  fail_address_handler:
 	fw_core_remove_address_handler(&sd->address_handler);
+ fail_dma_mapping_page_table:
+	dma_unmap_single(device->card->device, orb->page_table_bus,
+ 			 sizeof(orb->page_table), DMA_TO_DEVICE);
+ fail_dma_mapping_request:
+	dma_unmap_single(device->card->device, orb->base.request_bus,
+ 			 sizeof(orb->request), DMA_TO_DEVICE);
  fail_host:
 	scsi_host_put(host);
  fail:
@@ -841,7 +873,8 @@ complete_command_orb(struct sbp2_orb *ba
 {
 	struct sbp2_command_orb *orb =
 		container_of(base_orb, struct sbp2_command_orb, base);
-	struct fw_unit *unit = orb->unit;
+	struct fw_unit *unit =
+		container_of(orb, struct sbp2_device, command_orb)->unit;
 	struct fw_device *device = fw_device(unit->device.parent);
 	struct scatterlist *sg;
 	int result;
@@ -876,33 +909,23 @@ complete_command_orb(struct sbp2_orb *ba
 		result = DID_BUS_BUSY << 16;
 	}
 
-	dma_unmap_single(device->card->device, orb->base.request_bus,
-			 sizeof(orb->request), DMA_TO_DEVICE);
-
 	if (orb->cmd->use_sg > 0) {
 		sg = (struct scatterlist *)orb->cmd->request_buffer;
 		dma_unmap_sg(device->card->device, sg, orb->cmd->use_sg,
 			     orb->cmd->sc_data_direction);
 	}
-
-	if (orb->page_table_bus != 0)
-		dma_unmap_single(device->card->device, orb->page_table_bus,
-				 sizeof(orb->page_table_bus), DMA_TO_DEVICE);
-
 	orb->cmd->result = result;
 	orb->done(orb->cmd);
-	kfree(orb);
 }
 
 static int sbp2_command_orb_map_scatterlist(struct sbp2_command_orb *orb)
 {
 	struct sbp2_device *sd =
-		(struct sbp2_device *)orb->cmd->device->host->hostdata;
+		container_of(orb, struct sbp2_device, command_orb);
 	struct fw_unit *unit = sd->unit;
 	struct fw_device *device = fw_device(unit->device.parent);
 	struct scatterlist *sg;
 	int sg_len, l, i, j, count;
-	size_t size;
 	dma_addr_t sg_addr;
 
 	sg = (struct scatterlist *)orb->cmd->request_buffer;
@@ -933,6 +956,9 @@ static int sbp2_command_orb_map_scatterl
 	 * elements larger than 65535 bytes, some IOMMUs may merge sg elements
 	 * during DMA mapping, and Linux currently doesn't prevent this.
 	 */
+	dma_sync_single_for_cpu(device->card->device, orb->page_table_bus,
+				sizeof(orb->page_table), DMA_TO_DEVICE);
+
 	for (i = 0, j = 0; i < count; i++) {
 		sg_len = sg_dma_len(sg + i);
 		sg_addr = sg_dma_address(sg + i);
@@ -951,7 +977,11 @@ static int sbp2_command_orb_map_scatterl
 		}
 	}
 
-	size = sizeof(orb->page_table[0]) * j;
+	fw_memcpy_to_be32(orb->page_table, orb->page_table,
+			  sizeof(orb->page_table[0]) * j);
+
+	dma_sync_single_for_device(device->card->device, orb->page_table_bus,
+				   sizeof(orb->page_table), DMA_TO_DEVICE);
 
 	/*
 	 * The data_descriptor pointer is the one case where we need
@@ -960,23 +990,16 @@ static int sbp2_command_orb_map_scatterl
 	 * initiator (i.e. us), but data_descriptor can refer to data
 	 * on other nodes so we need to put our ID in descriptor.high.
 	 */
-
-	orb->page_table_bus =
-		dma_map_single(device->card->device, orb->page_table,
-			       size, DMA_TO_DEVICE);
-	if (dma_mapping_error(orb->page_table_bus))
-		goto fail_page_table;
 	orb->request.data_descriptor.high = sd->address_high;
 	orb->request.data_descriptor.low  = orb->page_table_bus;
 	orb->request.misc |=
 		COMMAND_ORB_PAGE_TABLE_PRESENT |
 		COMMAND_ORB_DATA_SIZE(j);
-
-	fw_memcpy_to_be32(orb->page_table, orb->page_table, size);
-
 	return 0;
 
  fail_page_table:
+	dma_sync_single_for_device(device->card->device, orb->page_table_bus,
+				   sizeof(orb->page_table), DMA_TO_DEVICE);
 	dma_unmap_sg(device->card->device, sg, orb->cmd->use_sg,
 		     orb->cmd->sc_data_direction);
  fail:
@@ -991,7 +1014,7 @@ static int sbp2_scsi_queuecommand(struct
 		(struct sbp2_device *)cmd->device->host->hostdata;
 	struct fw_unit *unit = sd->unit;
 	struct fw_device *device = fw_device(unit->device.parent);
-	struct sbp2_command_orb *orb;
+	struct sbp2_command_orb *orb = &sd->command_orb;
 
 	/*
 	 * Bidirectional commands are not yet implemented, and unknown
@@ -1004,21 +1027,11 @@ static int sbp2_scsi_queuecommand(struct
 		return 0;
 	}
 
-	orb = kzalloc(sizeof(*orb), GFP_ATOMIC);
-	if (orb == NULL) {
-		fw_notify("failed to alloc orb\n");
-		goto fail_alloc;
-	}
+	dma_sync_single_for_cpu(device->card->device, orb->base.request_bus,
+				sizeof(orb->request), DMA_TO_DEVICE);
 
 	/* Initialize rcode to something not RCODE_COMPLETE. */
 	orb->base.rcode = -1;
-	orb->base.request_bus =
-		dma_map_single(device->card->device, &orb->request,
-			       sizeof(orb->request), DMA_TO_DEVICE);
-	if (dma_mapping_error(orb->base.request_bus))
-		goto fail_mapping;
-
-	orb->unit = unit;
 	orb->done = done;
 	orb->cmd  = cmd;
 
@@ -1051,7 +1064,8 @@ static int sbp2_scsi_queuecommand(struct
 	       0, sizeof(orb->request.command_block));
 	memcpy(orb->request.command_block, cmd->cmnd, COMMAND_SIZE(*cmd->cmnd));
 
-	orb->base.callback = complete_command_orb;
+	dma_sync_single_for_device(device->card->device, orb->base.request_bus,
+				   sizeof(orb->request), DMA_TO_DEVICE);
 
 	sbp2_send_orb(&orb->base, unit, sd->node_id, sd->generation,
 		      sd->command_block_agent_address + SBP2_ORB_POINTER);
@@ -1059,11 +1073,8 @@ static int sbp2_scsi_queuecommand(struct
 	return 0;
 
  fail_map_payload:
-	dma_unmap_single(device->card->device, orb->base.request_bus,
-			 sizeof(orb->request), DMA_TO_DEVICE);
- fail_mapping:
-	kfree(orb);
- fail_alloc:
+	dma_sync_single_for_device(device->card->device, orb->base.request_bus,
+				   sizeof(orb->request), DMA_TO_DEVICE);
 	return SCSI_MLQUEUE_HOST_BUSY;
 }
 

-- 
Stefan Richter
-=====-=-=== -=== ----=
http://arcgraph.de/sr/




