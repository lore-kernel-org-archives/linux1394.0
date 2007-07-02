Date: Mon, 2 Jul 2007 22:07:34 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 1/3 update] firewire: fw-sbp2: fix DMA mapping of S/G tables
In-Reply-To: <59ad55d30707021229k7fa94185j25adb7adbcb22fe0@mail.gmail.com>
Message-ID: <tkrat.91f0f98865e0b2a4@s5r6.in-berlin.de>
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de> 
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de> 
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de> 
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de> 
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de> 
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de> 
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com> 
	<46893D66.1090001@s5r6.in-berlin.de> 
	<tkrat.baf05b9df4958a6a@s5r6.in-berlin.de> 
	<tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
	<59ad55d30707021229k7fa94185j25adb7adbcb22fe0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

  - The CPU must not touch the buffer after it was DMA-mapped.
  - The size argument of dma_unmap_single(...page_table...) was bogus.
  - Move a comment closer to the code to which it refers to.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Update:  Map the whole sizeof(orb->page_table).

Left for another patch 'cause I'm too numb for it today:
   - Replace after-the-fact fw_memcpy_to_be32() by immediate cpu_to_be32().
   - Annotate __be32 members in ORBs and page tables.


 drivers/firewire/fw-sbp2.c |   19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -887,7 +887,7 @@ complete_command_orb(struct sbp2_orb *ba
 
 	if (orb->page_table_bus != 0)
 		dma_unmap_single(device->card->device, orb->page_table_bus,
-				 sizeof(orb->page_table_bus), DMA_TO_DEVICE);
+				 sizeof(orb->page_table), DMA_TO_DEVICE);
 
 	orb->cmd->result = result;
 	orb->done(orb->cmd);
@@ -902,7 +902,6 @@ static int sbp2_command_orb_map_scatterl
 	struct fw_device *device = fw_device(unit->device.parent);
 	struct scatterlist *sg;
 	int sg_len, l, i, j, count;
-	size_t size;
 	dma_addr_t sg_addr;
 
 	sg = (struct scatterlist *)orb->cmd->request_buffer;
@@ -951,7 +950,13 @@ static int sbp2_command_orb_map_scatterl
 		}
 	}
 
-	size = sizeof(orb->page_table[0]) * j;
+	fw_memcpy_to_be32(orb->page_table, orb->page_table,
+			  sizeof(orb->page_table[0]) * j);
+	orb->page_table_bus =
+		dma_map_single(device->card->device, orb->page_table,
+			       sizeof(orb->page_table), DMA_TO_DEVICE);
+	if (dma_mapping_error(orb->page_table_bus))
+		goto fail_page_table;
 
 	/*
 	 * The data_descriptor pointer is the one case where we need
@@ -960,20 +965,12 @@ static int sbp2_command_orb_map_scatterl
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
 
-	fw_memcpy_to_be32(orb->page_table, orb->page_table, size);
-
 	return 0;
 
  fail_page_table:

-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/




