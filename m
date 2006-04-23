From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 5/7 take_2] sbp2: automatically handle absence of physical dma
In-Reply-To: <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de>
Message-ID: <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
 <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
 <tkrat.ef33717d71fc154f@s5r6.in-berlin.de>
 <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de>
 <tkrat.2aeb5521500e946a@s5r6.in-berlin.de>
 <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 05:40:06 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

sbp2: automatically handle absence of physical dma

Now that the host tells upper layers what its capabilities are,
sbp2 may figure out by itself whether phys_dma is available.
If the 32bit DMA window is not covered by the host's physical
upper bound, sbp2 registers its respective ARM handlers.

We can now get rid of the CONFIG_IEEE1394_SBP2_PHYS_DMA option.
Unlike the help text in Kconfig suggests, this option was not
just a debugging facility but actually necessary if the host
controller did not support physical DMA (because it is not an
OHCI chip or because phys_dma was switched off by the user).

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
no change since first take

Index: linux-2.6.17-rc1/drivers/ieee1394/Kconfig
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/Kconfig	2006-04-08 09:13:19.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/Kconfig	2006-04-15 21:53:44.000000000 +0200
@@ -127,10 +127,6 @@ config IEEE1394_SBP2
 	  This option enables you to use SBP-2 devices connected to your IEEE
 	  1394 bus.  SBP-2 devices include harddrives and DVD devices.
 
-config IEEE1394_SBP2_PHYS_DMA
-	bool "Enable Phys DMA support for SBP2 (Debug)"
-	depends on IEEE1394 && IEEE1394_SBP2
-
 config IEEE1394_ETH1394
 	tristate "Ethernet over 1394"
 	depends on IEEE1394 && EXPERIMENTAL && INET
Index: linux-2.6.17-rc1/drivers/ieee1394/sbp2.h
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/sbp2.h	2006-04-14 13:20:46.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/sbp2.h	2006-04-15 21:53:44.000000000 +0200
@@ -373,12 +373,10 @@ static void sbp2util_mark_command_comple
 static int sbp2_start_device(struct scsi_id_instance_data *scsi_id);
 static void sbp2_remove_device(struct scsi_id_instance_data *scsi_id);
 
-#ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
 static int sbp2_handle_physdma_write(struct hpsb_host *host, int nodeid, int destid, quadlet_t *data,
                                      u64 addr, size_t length, u16 flags);
 static int sbp2_handle_physdma_read(struct hpsb_host *host, int nodeid, quadlet_t *data,
                                     u64 addr, size_t length, u16 flags);
-#endif
 
 /*
  * SBP-2 protocol related prototypes
Index: linux-2.6.17-rc1/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/sbp2.c	2006-04-15 21:53:27.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/sbp2.c	2006-04-15 21:53:44.000000000 +0200
@@ -277,12 +277,10 @@ static struct hpsb_address_ops sbp2_ops 
 	.write = sbp2_handle_status_write
 };
 
-#ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
 static struct hpsb_address_ops sbp2_physdma_ops = {
-	.read = sbp2_handle_physdma_read,
+	.read  = sbp2_handle_physdma_read,
 	.write = sbp2_handle_physdma_write,
 };
-#endif
 
 static struct hpsb_protocol_driver sbp2_driver = {
 	.name		= "SBP2 Driver",
@@ -814,16 +812,15 @@ static struct scsi_id_instance_data *sbp
 		hi->host = ud->ne->host;
 		INIT_LIST_HEAD(&hi->scsi_ids);
 
-#ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
 		/* Handle data movement if physical dma is not
 		 * enabled or not supported on host controller */
-		if (!hpsb_register_addrspace(&sbp2_highlevel, ud->ne->host,
+		if (ud->ne->host->low_addr_space < (1ULL << 32) &&
+		    !hpsb_register_addrspace(&sbp2_highlevel, ud->ne->host,
 					     &sbp2_physdma_ops,
-					     0x0ULL, 0xfffffffcULL)) {
-			SBP2_ERR("failed to register lower 4GB address range");
+					     0ULL, (1ULL << 32) - 4)) {
+			SBP2_ERR("failed to register IO address range");
 			goto failed_alloc;
 		}
-#endif
 	}
 
 	/* Prevent unloading of the 1394 host */
@@ -1104,43 +1101,29 @@ static void sbp2_remove_device(struct sc
 	kfree(scsi_id);
 }
 
-#ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
 /*
- * This function deals with physical dma write requests (for adapters that do not support
- * physical dma in hardware). Mostly just here for debugging...
+ * These functions deal with DMA if the local host adapter does not
+ * support physical DMA in hardware or if physical DMA was disabled.
  */
 static int sbp2_handle_physdma_write(struct hpsb_host *host, int nodeid,
 				     int destid, quadlet_t *data, u64 addr,
 				     size_t length, u16 flags)
 {
-
-	/*
-	 * Manually put the data in the right place.
-	 */
 	memcpy(bus_to_virt((u32) addr), data, length);
 	sbp2util_packet_dump(data, length, "sbp2 phys dma write by device",
 			     (u32) addr);
 	return RCODE_COMPLETE;
 }
 
-/*
- * This function deals with physical dma read requests (for adapters that do not support
- * physical dma in hardware). Mostly just here for debugging...
- */
 static int sbp2_handle_physdma_read(struct hpsb_host *host, int nodeid,
 				    quadlet_t *data, u64 addr, size_t length,
 				    u16 flags)
 {
-
-	/*
-	 * Grab data from memory and send a read response.
-	 */
 	memcpy(data, bus_to_virt((u32) addr), length);
 	sbp2util_packet_dump(data, length, "sbp2 phys dma read by device",
 			     (u32) addr);
 	return RCODE_COMPLETE;
 }
-#endif
 
 /**************************************
  * SBP-2 protocol related section





