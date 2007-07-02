Date: Mon, 2 Jul 2007 21:04:08 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/3] firewire: fw-sbp2: fix DMA mapping of command ORBs
In-Reply-To: <tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
Message-ID: <tkrat.5c38ec97e70c4011@s5r6.in-berlin.de>
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de> 
	<tkrat.d38eecdf453c8f84@s5r6.in-berlin.de> 
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de> 
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de> 
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de> 
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de> 
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
	<46893D66.1090001@s5r6.in-berlin.de>
	<tkrat.baf05b9df4958a6a@s5r6.in-berlin.de>
	<tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

The CPU must not touch the buffer after it was DMA-mapped.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-sbp2.c |   15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -1010,11 +1010,6 @@ static int sbp2_scsi_queuecommand(struct
 
 	/* Initialize rcode to something not RCODE_COMPLETE. */
 	orb->base.rcode = -1;
-	orb->base.request_bus =
-		dma_map_single(device->card->device, &orb->request,
-			       sizeof(orb->request), DMA_TO_DEVICE);
-	if (dma_mapping_error(orb->base.request_bus))
-		goto fail_mapping;
 
 	orb->unit = unit;
 	orb->done = done;
@@ -1041,7 +1036,7 @@ static int sbp2_scsi_queuecommand(struct
 			COMMAND_ORB_DIRECTION(SBP2_DIRECTION_TO_MEDIA);
 
 	if (cmd->use_sg && sbp2_command_orb_map_scatterlist(orb) < 0)
-		goto fail_map_payload;
+		goto fail_mapping;
 
 	fw_memcpy_to_be32(&orb->request, &orb->request, sizeof(orb->request));
 
@@ -1050,15 +1045,17 @@ static int sbp2_scsi_queuecommand(struct
 	memcpy(orb->request.command_block, cmd->cmnd, COMMAND_SIZE(*cmd->cmnd));
 
 	orb->base.callback = complete_command_orb;
+	orb->base.request_bus =
+		dma_map_single(device->card->device, &orb->request,
+			       sizeof(orb->request), DMA_TO_DEVICE);
+	if (dma_mapping_error(orb->base.request_bus))
+		goto fail_mapping;
 
 	sbp2_send_orb(&orb->base, unit, sd->node_id, sd->generation,
 		      sd->command_block_agent_address + SBP2_ORB_POINTER);
 
 	return 0;
 
- fail_map_payload:
-	dma_unmap_single(device->card->device, orb->base.request_bus,
-			 sizeof(orb->request), DMA_TO_DEVICE);
  fail_mapping:
 	kfree(orb);
  fail_alloc:

-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/




