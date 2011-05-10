Message-ID: <4DC96134.3050304@ladisch.de>
Date: Tue, 10 May 2011 18:00:52 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH RFC 3a/3] firewire: cdev: use coherent mappings for iso packet
	data
References: <4DC960B2.40406@ladisch.de>
In-Reply-To: <4DC960B2.40406@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The cdev userspace API does not have functions for synchronizing DMA
buffers, so to ensure that old applications work on non-coherent
architectures, map the data buffers coherently.  This implies that on
those architectures, the pages must be mapped non-cacheable.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/Kconfig     |    6 +++++-
 drivers/firewire/core-cdev.c |    2 +-
 drivers/firewire/core-iso.c  |   24 +++++++++++++++++++++++-
 drivers/firewire/core.h      |    3 ++-
 4 files changed, 31 insertions(+), 4 deletions(-)

--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -2,6 +2,10 @@ menu "IEEE 1394 (FireWire) support"
 	depends on PCI || BROKEN
 	# firewire-core does not depend on PCI but is
 	# not useful without PCI controller driver
+	depends on MMU
+	depends on ALPHA || ARM || FRV || IA64 || M68K || MICROBLAZE || \
+		   MIPS || PARISC || PPC || SPARC64 || UNICORE32 || X86
+	# for iso buffers, we must be able to remap coherent DMA memory
 
 config FIREWIRE
 	tristate "FireWire driver stack"
@@ -19,7 +23,7 @@ config FIREWIRE
 
 config FIREWIRE_OHCI
 	tristate "OHCI-1394 controllers"
-	depends on PCI && FIREWIRE && MMU
+	depends on PCI && FIREWIRE
 	help
 	  Enable this driver if you have a FireWire controller based
 	  on the OHCI specification.  For all practical purposes, this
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
@@ -31,9 +31,21 @@
 #include <linux/vmalloc.h>
 
 #include <asm/byteorder.h>
+#include <asm/pgtable.h>
 
 #include "core.h"
 
+#ifndef pgprot_dmacoherent
+#if defined(CONFIG_ALPHA) || \
+    defined(CONFIG_IA64) || \
+    (defined(CONFIG_MIPS) && defined(CONFIG_DMA_COHERENT)) || \
+    (defined(CONFIG_PPC) && !defined(CONFIG_NOT_COHERENT_CACHE)) || \
+    defined(CONFIG_SPARC64) || \
+    defined(CONFIG_X86)
+#define ARCH_HAS_DMA_COHERENT_CACHE
+#endif
+#endif
+
 /*
  * Isochronous DMA context management
  */
@@ -83,11 +95,21 @@ int fw_iso_buffer_init(struct fw_iso_buf
 }
 EXPORT_SYMBOL(fw_iso_buffer_init);
 
-int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct vm_area_struct *vma)
+int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct fw_card *card,
+		      struct vm_area_struct *vma)
 {
 	unsigned long uaddr;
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
 		err = vm_insert_page(vma, uaddr, buffer->pages[i]);
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -148,7 +148,8 @@ void fw_node_event(struct fw_card *card,
 
 /* -iso */
 
-int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct vm_area_struct *vma);
+int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct fw_card *card,
+		      struct vm_area_struct *vma);
 
 
 /* -topology */



