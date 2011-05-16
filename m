Message-ID: <4DD13342.3090202@ladisch.de>
Date: Mon, 16 May 2011 16:22:58 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 1/1 v2] firewire: use coherent DMA memory for iso buffers
References: <4DC960B2.40406@ladisch.de> <20110510203826.17d1ad91@stein>
	<4DCAAEFF.8060907@ladisch.de>
In-Reply-To: <4DCAAEFF.8060907@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Buffers for isochronous transfers (struct fw_iso_buffer) have been using
streaming DMA mappings, but were used without any dma_sync_* calls, so
they happened to work only on architectures with coherent caches.

The absence of explicit DMA synchronization is now part of the user
space API, so our only backward-compatible choice is to use coherent DMA
memory for the iso buffers.

This patch changes the buffer page allocation from alloc_page()+
dma_map_page() to dma_alloc_coherent().  We cannot use
dma_mmap_coherent() (even when it is available) because the buffer
pages are not physically contiguous, so we need a little bit of
architecture-specific hackery to do the remapping to user space.

v2: don't mix streaming and coherent mappings

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/Kconfig                |    2
 drivers/firewire/core-cdev.c            |    2
 drivers/firewire/core-iso.c             |  132 +++++++++++++++++++-----
 drivers/firewire/core.h                 |    3
 drivers/firewire/net.c                  |    3
 drivers/firewire/ohci.c                 |    6 -
 drivers/media/dvb/firewire/firedtv-fw.c |    6 -
 include/linux/firewire.h                |    5
 sound/firewire/packets-buffer.c         |    2
 9 files changed, 120 insertions(+), 41 deletions(-)

Most architectures are untested.

--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -2,6 +2,8 @@ menu "IEEE 1394 (FireWire) support"
 	depends on PCI || BROKEN
 	# firewire-core does not depend on PCI but is
 	# not useful without PCI controller driver
+	depends on MMU && !XTENSA
+	# iso buffers require the ability to remap coherent DMA memory
 
 config FIREWIRE
 	tristate "FireWire driver stack"
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1653,7 +1653,7 @@ static int fw_device_op_mmap(struct file
 	if (ret < 0)
 		return ret;
 
-	ret = fw_iso_buffer_map(&client->buffer, vma);
+	ret = fw_iso_buffer_map(&client->buffer, client->device->card, vma);
 	if (ret < 0)
 		fw_iso_buffer_destroy(&client->buffer, client->device->card);
 
--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -31,10 +31,83 @@
 #include <linux/vmalloc.h>
 
 #include <asm/byteorder.h>
+#include <asm/dma-mapping.h>
+#include <asm/io.h>
+#include <asm/page.h>
+#include <asm/pgtable.h>
 
 #include "core.h"
 
 /*
+ * architecture-specific coherent DMA memory management
+ */
+
+#ifndef pgprot_dmacoherent
+/* determine whether coherent mappings need to be uncached */
+#if defined(CONFIG_ALPHA) || \
+    defined(CONFIG_CRIS) || \
+    defined(CONFIG_IA64) || \
+    (defined(CONFIG_MIPS) && defined(CONFIG_DMA_COHERENT)) || \
+    (defined(CONFIG_PPC) && !defined(CONFIG_NOT_COHERENT_CACHE)) || \
+    defined(CONFIG_SPARC64) || \
+    defined(CONFIG_X86)
+#define ARCH_HAS_DMA_COHERENT_CACHE
+#endif
+#endif
+
+/* returns the struct page for the result of dma_alloc_coherent() */
+static inline struct page *dma_coherent_page(struct device *device,
+					     void *address, dma_addr_t bus)
+{
+#if defined(CONFIG_ALPHA) || \
+    defined(CONFIG_CRIS) || \
+    defined(CONFIG_IA64) || \
+    defined(CONFIG_MIPS) || \
+    (defined(CONFIG_PPC) && !defined(CONFIG_NOT_COHERENT_CACHE)) || \
+    defined(CONFIG_SPARC64) || \
+    defined(CONFIG_TILE) || \
+    defined(CONFIG_UNICORE32) || \
+    defined(CONFIG_X86)
+#ifdef CONFIG_MIPS
+	if (!plat_device_is_coherent(device))
+		address = CAC_ADDR(address);
+#endif
+	return virt_to_page(address);
+#elif defined(CONFIG_ARM)
+	return pfn_to_page(dma_to_pfn(device, bus));
+#elif defined(CONFIG_FRV) || \
+      defined(CONFIG_MN10300)
+#ifdef CONFIG_MN10300
+	if (WARN(!IS_ALIGNED(bus, PAGE_SIZE)), "PCI SRAM allocator is broken\n")
+		return NULL;
+#endif
+	return virt_to_page(bus_to_virt(bus));
+#elif defined(CONFIG_M68K) || \
+      defined(CONFIG_SPARC32)
+	return virt_to_page(phys_to_virt(bus));
+#elif defined(CONFIG_PARISC)
+	return virt_to_page(__va(bus));
+#elif defined(CONFIG_SUPERH)
+	return pfn_to_page(bus >> PAGE_SHIFT);
+#elif defined(CONFIG_MICROBLAZE) || \
+      (defined(CONFIG_PPC) && defined(CONFIG_NOT_COHERENT_CACHE))
+	unsigned long vaddr = (unsigned long)address;
+	pgd_t *pgd = pgd_offset_k(vaddr);
+	pud_t *pud = pud_offset(pgd, vaddr);
+	pmd_t *pmd = pmd_offset(pud, vaddr);
+	pte_t *pte = pte_offset_kernel(pmd, vaddr);
+	if (!pte_none(*pte) && pte_present(*pte)) {
+		unsigned long pfn = pte_pfn(*pte);
+		if (pfn_valid(pfn))
+			return pfn_to_page(pfn);
+	}
+	return NULL;
+#else
+#error unknown architecture
+#endif
+}
+
+/*
  * Isochronous DMA context management
  */
 
@@ -42,7 +115,6 @@ int fw_iso_buffer_init(struct fw_iso_buf
 		       int page_count, enum dma_data_direction direction)
 {
 	int i, j;
-	dma_addr_t address;
 
 	buffer->page_count = page_count;
 	buffer->direction = direction;
@@ -53,28 +125,21 @@ int fw_iso_buffer_init(struct fw_iso_buf
 		goto out;
 
 	for (i = 0; i < buffer->page_count; i++) {
-		buffer->pages[i] = alloc_page(GFP_KERNEL | GFP_DMA32 | __GFP_ZERO);
-		if (buffer->pages[i] == NULL)
+		buffer->pages[i].address =
+				dma_alloc_coherent(card->device, PAGE_SIZE,
+						   &buffer->pages[i].bus,
+						   GFP_KERNEL);
+		if (!buffer->pages[i].address)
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
+	for (j = 0; j < i; j++)
+		dma_free_coherent(card->device, PAGE_SIZE,
+				  buffer->pages[j].address,
+				  buffer->pages[j].bus);
 	kfree(buffer->pages);
  out:
 	buffer->pages = NULL;
@@ -83,14 +148,30 @@ int fw_iso_buffer_init(struct fw_iso_buf
 }
 EXPORT_SYMBOL(fw_iso_buffer_init);
 
-int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct vm_area_struct *vma)
+int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct fw_card *card,
+		      struct vm_area_struct *vma)
 {
 	unsigned long uaddr;
+	struct page *page;
 	int i, err;
 
+#ifdef pgprot_dmacoherent
+	vma->vm_page_prot = pgprot_dmacoherent(vma->vm_page_prot);
+#elif !defined(ARCH_HAS_DMA_COHERENT_CACHE)
+#ifdef CONFIG_MIPS
+	if (!plat_device_is_coherent(card->device))
+#endif
+		vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
+#endif
+
 	uaddr = vma->vm_start;
 	for (i = 0; i < buffer->page_count; i++) {
-		err = vm_insert_page(vma, uaddr, buffer->pages[i]);
+		page = dma_coherent_page(card->device,
+					 buffer->pages[i].address,
+					 buffer->pages[i].bus);
+		if (!page)
+			return -ENXIO;
+		err = vm_insert_page(vma, uaddr, page);
 		if (err)
 			return err;
 
@@ -104,14 +185,11 @@ void fw_iso_buffer_destroy(struct fw_iso
 			   struct fw_card *card)
 {
 	int i;
-	dma_addr_t address;
 
-	for (i = 0; i < buffer->page_count; i++) {
-		address = page_private(buffer->pages[i]);
-		dma_unmap_page(card->device, address,
-			       PAGE_SIZE, buffer->direction);
-		__free_page(buffer->pages[i]);
-	}
+	for (i = 0; i < buffer->page_count; i++)
+		dma_free_coherent(card->device, PAGE_SIZE,
+				  buffer->pages[i].address,
+				  buffer->pages[i].bus);
 
 	kfree(buffer->pages);
 	buffer->pages = NULL;
@@ -126,7 +204,7 @@ size_t fw_iso_buffer_lookup(struct fw_is
 	ssize_t offset;
 
 	for (i = 0; i < buffer->page_count; i++) {
-		address = page_private(buffer->pages[i]);
+		address = buffer->pages[i].bus;
 		offset = (ssize_t)completed - (ssize_t)address;
 		if (offset > 0 && offset <= PAGE_SIZE)
 			return (i << PAGE_SHIFT) + offset;
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -148,7 +148,8 @@ void fw_node_event(struct fw_card *card,
 
 /* -iso */
 
-int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct vm_area_struct *vma);
+int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct fw_card *card,
+		      struct vm_area_struct *vma);
 
 
 /* -topology */
--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -12,7 +12,6 @@
 #include <linux/ethtool.h>
 #include <linux/firewire.h>
 #include <linux/firewire-constants.h>
-#include <linux/highmem.h>
 #include <linux/in.h>
 #include <linux/ip.h>
 #include <linux/jiffies.h>
@@ -1171,7 +1170,7 @@ static int fwnet_broadcast_start(struct
 			void *ptr;
 			unsigned v;
 
-			ptr = kmap(dev->broadcast_rcv_buffer.pages[u]);
+			ptr = dev->broadcast_rcv_buffer.pages[u].address;
 			for (v = 0; v < num_packets / FWNET_ISO_PAGE_COUNT; v++)
 				*ptrptr++ = (void *)
 						((char *)ptr + v * max_receive);
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2943,7 +2943,7 @@ static int queue_iso_transmit(struct iso
 			min(next_page_index, payload_end_index) - payload_index;
 		pd[i].req_count    = cpu_to_le16(length);
 
-		page_bus = page_private(buffer->pages[page]);
+		page_bus = buffer->pages[page].bus;
 		pd[i].data_address = cpu_to_le32(page_bus + offset);
 
 		payload_index += length;
@@ -3021,7 +3021,7 @@ static int queue_iso_packet_per_buffer(s
 			pd->res_count = pd->req_count;
 			pd->transfer_status = 0;
 
-			page_bus = page_private(buffer->pages[page]);
+			page_bus = buffer->pages[page].bus;
 			pd->data_address = cpu_to_le32(page_bus + offset);
 
 			offset = (offset + length) & ~PAGE_MASK;
@@ -3080,7 +3080,7 @@ static int queue_iso_buffer_fill(struct
 		d->res_count = d->req_count;
 		d->transfer_status = 0;
 
-		page_bus = page_private(buffer->pages[page]);
+		page_bus = buffer->pages[page].bus;
 		d->data_address = cpu_to_le32(page_bus + offset);
 
 		rest -= length;
--- a/drivers/media/dvb/firewire/firedtv-fw.c
+++ b/drivers/media/dvb/firewire/firedtv-fw.c
@@ -79,7 +79,6 @@ struct fdtv_ir_context {
 	struct fw_iso_buffer buffer;
 	int interrupt_packet;
 	int current_packet;
-	char *pages[N_PAGES];
 };
 
 static int queue_iso(struct fdtv_ir_context *ctx, int index)
@@ -111,7 +110,7 @@ static void handle_iso(struct fw_iso_con
 			length = MAX_PACKET_SIZE;
 		}
 
-		p = ctx->pages[i / PACKETS_PER_PAGE]
+		p = ctx->buffer.pages[i / PACKETS_PER_PAGE].address
 				+ (i % PACKETS_PER_PAGE) * MAX_PACKET_SIZE;
 		p_end = p + length;
 
@@ -155,9 +154,6 @@ int fdtv_start_iso(struct firedtv *fdtv)
 	ctx->interrupt_packet = 0;
 	ctx->current_packet = 0;
 
-	for (i = 0; i < N_PAGES; i++)
-		ctx->pages[i] = page_address(ctx->buffer.pages[i]);
-
 	for (i = 0; i < N_PACKETS; i++) {
 		err = queue_iso(ctx, i);
 		if (err)
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -404,7 +404,10 @@ struct fw_iso_packet {
  */
 struct fw_iso_buffer {
 	enum dma_data_direction direction;
-	struct page **pages;
+	struct fw_iso_buffer_page {
+		void *address;
+		dma_addr_t bus;
+	} *pages;
 	int page_count;
 };
 
--- a/sound/firewire/packets-buffer.c
+++ b/sound/firewire/packets-buffer.c
@@ -47,7 +47,7 @@ int iso_packets_buffer_init(struct iso_p
 
 	for (i = 0; i < count; ++i) {
 		page_index = i / packets_per_page;
-		p = page_address(b->iso_buffer.pages[page_index]);
+		p = b->iso_buffer.pages[page_index].address;
 		offset_in_page = (i % packets_per_page) * packet_size;
 		b->packets[i].buffer = p + offset_in_page;
 		b->packets[i].offset = page_index * PAGE_SIZE + offset_in_page;



