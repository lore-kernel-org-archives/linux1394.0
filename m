Date: Fri, 25 Dec 2009 19:17:13 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Large packet iso xmit trouble
Message-ID: <tkrat.d2d07ba9331af850@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

This is just in order to use the linux1394-devel list archive as a
dumping ground for mental notes...

Pieter just made me aware of (or reminded me) that isochronous
transmission is very fragile on many controllers if larger packet sizes
are used.  "Large" in this context means as puny as ~ 1 kB, alas.  A
test case for this is ffado-test-isoxmit with respectively large -s
parameter.  The old stack and the new stack are affected the same way.

Since he suspects that controllers react buggy if their DMA engine can't
feed their xmit FIFO on time, and that allocating the packet payloads
buffer in coherent memory might improve things, I tried the modification
below.  However, on usual PCs this doesn't really do much because
GFP_DMA32 allocations on your average PC is already coherent memory. So,
as I suspected, this does not cure the behavior.

But another thing that should be tried is to interleave DMA descriptors
and packet payloads into the same (series of) pages.  Then, the FireWire
controller's DMA unit has to jump around less between different memory
locations (read descriptor, read packet, write descriptor's status). But
that's for another day to hack together.  Actually, this already works
as pointed out in a current discussion with Clemens if packets are not
bigger than 256 bytes and the firewire-cdev interface is used
accordingly --- but with so small packets, the problem does apparently
not occur in practice.

So, here is the little diff of the failed attempt:
---
 drivers/firewire/core-iso.c |   48 +++++++++++++++---------------------
 drivers/firewire/ohci.c     |    6 ++--
 include/linux/firewire.h    |    3 +-
 3 files changed, 25 insertions(+), 32 deletions(-)

Index: linux-2.6.32/drivers/firewire/core-iso.c
===================================================================
--- linux-2.6.32.orig/drivers/firewire/core-iso.c
+++ linux-2.6.32/drivers/firewire/core-iso.c
@@ -40,8 +40,7 @@
 int fw_iso_buffer_init(struct fw_iso_buffer *buffer, struct fw_card *card,
 		       int page_count, enum dma_data_direction direction)
 {
-	int i, j;
-	dma_addr_t address;
+	int i;
 
 	buffer->page_count = page_count;
 	buffer->direction = direction;
@@ -51,33 +50,29 @@ int fw_iso_buffer_init(struct fw_iso_buf
 	if (buffer->pages == NULL)
 		goto out;
 
+	buffer->bus = kmalloc(page_count * sizeof(buffer->bus[0]), GFP_KERNEL);
+	if (buffer->bus == NULL)
+		goto out_bus;
+
 	for (i = 0; i < buffer->page_count; i++) {
-		buffer->pages[i] = alloc_page(GFP_KERNEL | GFP_DMA32 | __GFP_ZERO);
+		buffer->pages[i] = dma_alloc_coherent(card->device, PAGE_SIZE,
+					&buffer->bus[i], GFP_KERNEL | __GFP_ZERO);
 		if (buffer->pages[i] == NULL)
 			goto out_pages;
-
-		address = dma_map_page(card->device, buffer->pages[i],
-				       0, PAGE_SIZE, direction);
-		if (dma_mapping_error(card->device, address)) {
-			__free_page(buffer->pages[i]);
-			goto out_pages;
-		}
-		set_page_private(buffer->pages[i], address);
 	}
 
 	return 0;
 
  out_pages:
-	for (j = 0; j < i; j++) {
-		address = page_private(buffer->pages[j]);
-		dma_unmap_page(card->device, address,
-			       PAGE_SIZE, direction);
-		__free_page(buffer->pages[j]);
-	}
+	while (--i >= 0)
+		dma_free_coherent(card->device, PAGE_SIZE,
+				  buffer->pages[i], buffer->bus[i]);
+	kfree(buffer->bus);
+	buffer->bus = NULL;
+ out_bus:
 	kfree(buffer->pages);
- out:
 	buffer->pages = NULL;
-
+ out:
 	return -ENOMEM;
 }
 EXPORT_SYMBOL(fw_iso_buffer_init);
@@ -89,7 +84,7 @@ int fw_iso_buffer_map(struct fw_iso_buff
 
 	uaddr = vma->vm_start;
 	for (i = 0; i < buffer->page_count; i++) {
-		err = vm_insert_page(vma, uaddr, buffer->pages[i]);
+		err = vm_insert_page(vma, uaddr, virt_to_page(buffer->pages[i]));
 		if (err)
 			return err;
 
@@ -103,15 +98,12 @@ void fw_iso_buffer_destroy(struct fw_iso
 			   struct fw_card *card)
 {
 	int i;
-	dma_addr_t address;
-
-	for (i = 0; i < buffer->page_count; i++) {
-		address = page_private(buffer->pages[i]);
-		dma_unmap_page(card->device, address,
-			       PAGE_SIZE, buffer->direction);
-		__free_page(buffer->pages[i]);
-	}
 
+	for (i = 0; i < buffer->page_count; i++)
+		dma_free_coherent(card->device, PAGE_SIZE,
+				  buffer->pages[i], buffer->bus[i]);
+	kfree(buffer->bus);
+	buffer->bus = NULL;
 	kfree(buffer->pages);
 	buffer->pages = NULL;
 }
Index: linux-2.6.32/drivers/firewire/ohci.c
===================================================================
--- linux-2.6.32.orig/drivers/firewire/ohci.c
+++ linux-2.6.32/drivers/firewire/ohci.c
@@ -2163,7 +2163,7 @@ static int ohci_queue_iso_transmit(struc
 			min(next_page_index, payload_end_index) - payload_index;
 		pd[i].req_count    = cpu_to_le16(length);
 
-		page_bus = page_private(buffer->pages[page]);
+		page_bus = buffer->bus[page];
 		pd[i].data_address = cpu_to_le32(page_bus + offset);
 
 		payload_index += length;
@@ -2256,7 +2256,7 @@ static int ohci_queue_iso_receive_dualbu
 
 		db->second_req_count = cpu_to_le16(length);
 		db->second_res_count = db->second_req_count;
-		page_bus = page_private(buffer->pages[page]);
+		page_bus = buffer->bus[page];
 		db->second_buffer = cpu_to_le32(page_bus + offset);
 
 		if (p->interrupt && length == rest)
@@ -2330,7 +2330,7 @@ static int ohci_queue_iso_receive_packet
 			pd->res_count = pd->req_count;
 			pd->transfer_status = 0;
 
-			page_bus = page_private(buffer->pages[page]);
+			page_bus = buffer->bus[page];
 			pd->data_address = cpu_to_le32(page_bus + offset);
 
 			offset = (offset + length) & ~PAGE_MASK;
Index: linux-2.6.32/include/linux/firewire.h
===================================================================
--- linux-2.6.32.orig/include/linux/firewire.h
+++ linux-2.6.32/include/linux/firewire.h
@@ -382,7 +382,8 @@ struct fw_iso_packet {
  */
 struct fw_iso_buffer {
 	enum dma_data_direction direction;
-	struct page **pages;
+	void **pages;
+	dma_addr_t *bus;
 	int page_count;
 };
 

-- 
Stefan Richter
-=====-==--= ==-- ==--=
http://arcgraph.de/sr/




