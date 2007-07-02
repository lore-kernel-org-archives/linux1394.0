Date: Mon, 2 Jul 2007 21:04:44 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/3] firewire: fw-sbp2: fix DMA mapping of management ORBs
In-Reply-To: <tkrat.5c38ec97e70c4011@s5r6.in-berlin.de>
Message-ID: <tkrat.05728ff98750f112@s5r6.in-berlin.de>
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
	<tkrat.5c38ec97e70c4011@s5r6.in-berlin.de>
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
 drivers/firewire/fw-sbp2.c |   21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -417,21 +417,11 @@ sbp2_send_management_orb(struct fw_unit 
 	if (orb == NULL)
 		return -ENOMEM;
 
-	/*
-	 * The sbp2 device is going to send a block read request to
-	 * read out the request from host memory, so map it for dma.
-	 */
-	orb->base.request_bus =
-		dma_map_single(device->card->device, &orb->request,
-			       sizeof(orb->request), DMA_TO_DEVICE);
-	if (dma_mapping_error(orb->base.request_bus))
-		goto out;
-
 	orb->response_bus =
 		dma_map_single(device->card->device, &orb->response,
 			       sizeof(orb->response), DMA_FROM_DEVICE);
 	if (dma_mapping_error(orb->response_bus))
-		goto out;
+		goto fail_mapping_response;
 
 	orb->request.response.high    = 0;
 	orb->request.response.low     = orb->response_bus;
@@ -457,6 +447,12 @@ sbp2_send_management_orb(struct fw_unit 
 	init_completion(&orb->done);
 	orb->base.callback = complete_management_orb;
 
+	orb->base.request_bus =
+		dma_map_single(device->card->device, &orb->request,
+			       sizeof(orb->request), DMA_TO_DEVICE);
+	if (dma_mapping_error(orb->base.request_bus))
+		goto fail_mapping_request;
+
 	sbp2_send_orb(&orb->base, unit,
 		      node_id, generation, sd->management_agent_address);
 
@@ -488,9 +484,10 @@ sbp2_send_management_orb(struct fw_unit 
  out:
 	dma_unmap_single(device->card->device, orb->base.request_bus,
 			 sizeof(orb->request), DMA_TO_DEVICE);
+ fail_mapping_request:
 	dma_unmap_single(device->card->device, orb->response_bus,
 			 sizeof(orb->response), DMA_FROM_DEVICE);
-
+ fail_mapping_response:
 	if (response)
 		fw_memcpy_from_be32(response,
 				    orb->response, sizeof(orb->response));

-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/




