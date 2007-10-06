From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 6/7] firewire: allow dma-less handling of isochronous packets.
Date: Sat, 06 Oct 2007 22:23:52 +0200
Message-ID: <20071006202351.29219.41287.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

This will allow for HCI implementations that do not need or cannot
use DMA.

This patch is indeed a kludge only, mostly suited to early VHCI
development under UML: it probably does not allow non-dma-aware
HCIs on DMA-capable host, and we should indeed allow both
dma-aware and non-dma-aware HCIs on the same host.

The code in the non-dma parts is also completely untested, as VHCI
has not seen any work for isochronous support yet.
---

 drivers/firewire/fw-iso.c |   16 +++++++++++++++-
 1 files changed, 15 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-iso.c b/drivers/firewire/fw-iso.c
index 2b640e9..484ce13 100644
--- a/drivers/firewire/fw-iso.c
+++ b/drivers/firewire/fw-iso.c
@@ -33,7 +33,9 @@ fw_iso_buffer_init(struct fw_iso_buffer *buffer, struct fw_card *card,
 		   int page_count, enum dma_data_direction direction)
 {
 	int i, j, retval = -ENOMEM;
+#ifdef CONFIG_DMA
 	dma_addr_t address;
+#endif
 
 	buffer->page_count = page_count;
 	buffer->direction = direction;
@@ -44,10 +46,15 @@ fw_iso_buffer_init(struct fw_iso_buffer *buffer, struct fw_card *card,
 		goto out;
 
 	for (i = 0; i < buffer->page_count; i++) {
-		buffer->pages[i] = alloc_page(GFP_KERNEL | GFP_DMA32 | __GFP_ZERO);
+		buffer->pages[i] = alloc_page(GFP_KERNEL
+#ifdef CONFIG_DMA
+					      | GFP_DMA32
+#endif
+					      | __GFP_ZERO);
 		if (buffer->pages[i] == NULL)
 			goto out_pages;
 
+#ifdef CONFIG_DMA
 		address = dma_map_page(card->device, buffer->pages[i],
 				       0, PAGE_SIZE, direction);
 		if (dma_mapping_error(address)) {
@@ -55,15 +62,18 @@ fw_iso_buffer_init(struct fw_iso_buffer *buffer, struct fw_card *card,
 			goto out_pages;
 		}
 		set_page_private(buffer->pages[i], address);
+#endif
 	}
 
 	return 0;
 
  out_pages:
 	for (j = 0; j < i; j++) {
+#ifdef CONFIG_DMA
 		address = page_private(buffer->pages[j]);
 		dma_unmap_page(card->device, address,
 			       PAGE_SIZE, DMA_TO_DEVICE);
+#endif
 		__free_page(buffer->pages[j]);
 	}
 	kfree(buffer->pages);
@@ -92,12 +102,16 @@ void fw_iso_buffer_destroy(struct fw_iso_buffer *buffer,
 			   struct fw_card *card)
 {
 	int i;
+#ifdef CONFIG_DMA
 	dma_addr_t address;
+#endif
 
 	for (i = 0; i < buffer->page_count; i++) {
+#ifdef CONFIG_DMA
 		address = page_private(buffer->pages[i]);
 		dma_unmap_page(card->device, address,
 			       PAGE_SIZE, DMA_TO_DEVICE);
+#endif
 		__free_page(buffer->pages[i]);
 	}
 


