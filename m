Message-ID: <41926EBF.6000006@mailcan.com>
From: Leon Woestenberg <leonw@mailcan.com>
MIME-Version: 1.0
Subject: RFC: PATCH to support IEEE1394 on non-PCI / non-MMU platforms
Content-Type: multipart/mixed;
 boundary="------------070904020200060107060502"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 10 11:41:02 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: uClinux development list <uclinux-dev@uclinux.org>, linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------070904020200060107060502
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

this patch should allow the IEEE1394 subsystem to work under non-PCI 
non-MMU targets,
as well as some exported symbols needed by the IEEE1394 modules in the 
m68knommu stuff.

This is largely based this on earlier work for 2.4.x by Steve Kinneberg, 
which he posted along
with an example non-PCI IEEE1394 link layer driver here:
http://mailman.uclinux.org/pipermail/uclinux-dev/2004-January/023691.html

It is against Linux 2.6.9 (which now includes uClinux) patched with this:
http://www.uclinux.org/pub/uClinux/uClinux-2.6.x/linux-2.6.9-uc0.patch.gz

Please anyone review for inclusion.

Regards,

Leon.

p.s.

I chose to send this email to *both* these lists:
uClinux development list <uclinux-dev@uclinux.org>
linux1394-devel@lists.sourceforge.net


--------------070904020200060107060502
Content-Type: text/plain; name="2.6.9-uc0-ieee1394_for_nommu.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="2.6.9-uc0-ieee1394_for_nommu.patch"

Support for the IEEE1394 subsystem to work on non-PCI non-MMU platforms.
Additionally, some new exported symbols needed by the IEEE1394 modules
which where missing in the m68knommu.

I based this on earlier work for 2.4.x by Steve Kinneberg, which he posted along with
an example non-PCI IEEE1394 link layer driver here:

http://mailman.uclinux.org/pipermail/uclinux-dev/2004-January/023691.html

Signed-off-by: Leon Woestenberg <leon.woestenberg@axon.tv>

diff -Nur linux-2.6.9-uc0/arch/m68knommu/kernel/setup.c linux-2.6.9-uc0-lw/arch/m68knommu/kernel/setup.c
--- linux-2.6.9-uc0/arch/m68knommu/kernel/setup.c	2004-11-07 18:14:10.000000000 +0100
+++ linux-2.6.9-uc0-lw/arch/m68knommu/kernel/setup.c	2004-11-10 20:08:48.000000000 +0100
@@ -23,6 +23,7 @@
 #include <linux/interrupt.h>
 #include <linux/fs.h>
 #include <linux/fb.h>
+#include <linux/module.h>
 #include <linux/console.h>
 #include <linux/genhd.h>
 #include <linux/errno.h>
@@ -45,6 +46,9 @@
 unsigned long memory_start;
 unsigned long memory_end;
 
+EXPORT_SYMBOL(memory_start);
+EXPORT_SYMBOL(memory_end);
+
 char command_line[COMMAND_LINE_SIZE];
 
 /* setup some dummy routines */
diff -Nur linux-2.6.9-uc0/arch/m68knommu/kernel/traps.c linux-2.6.9-uc0-lw/arch/m68knommu/kernel/traps.c
--- linux-2.6.9-uc0/arch/m68knommu/kernel/traps.c	2004-10-18 23:53:51.000000000 +0200
+++ linux-2.6.9-uc0-lw/arch/m68knommu/kernel/traps.c	2004-11-10 20:05:21.000000000 +0100
@@ -21,6 +21,7 @@
 #include <linux/signal.h>
 #include <linux/kernel.h>
 #include <linux/mm.h>
+#include <linux/module.h>
 #include <linux/types.h>
 #include <linux/a.out.h>
 #include <linux/user.h>
@@ -306,6 +307,8 @@
 	show_stack(current, &stack);
 }
 
+EXPORT_SYMBOL(dump_stack);
+
 #ifdef CONFIG_M68KFPU_EMU
 asmlinkage void fpemu_signal(int signal, int code, void *addr)
 {
diff -Nur linux-2.6.9-uc0/arch/m68knommu/lib/delay.c linux-2.6.9-uc0-lw/arch/m68knommu/lib/delay.c
--- linux-2.6.9-uc0/arch/m68knommu/lib/delay.c	2004-11-07 18:14:10.000000000 +0100
+++ linux-2.6.9-uc0-lw/arch/m68knommu/lib/delay.c	2004-11-09 00:33:31.000000000 +0100
@@ -8,9 +8,12 @@
  * published by the Free Software Foundation.
  */
 
+#include <linux/module.h>
 #include <asm/param.h>
 #include <asm/delay.h>
 
+EXPORT_SYMBOL(udelay);
+
 void udelay(unsigned long usecs)
 {
 	_udelay(usecs);
diff -Nur linux-2.6.9-uc0/drivers/ieee1394/dma.c linux-2.6.9-uc0-lw/drivers/ieee1394/dma.c
--- linux-2.6.9-uc0/drivers/ieee1394/dma.c	2004-10-18 23:54:26.000000000 +0200
+++ linux-2.6.9-uc0-lw/drivers/ieee1394/dma.c	2004-11-10 19:55:13.000000000 +0100
@@ -30,7 +30,11 @@
 
 	prog->n_pages = n_bytes >> PAGE_SHIFT;
 
+#ifdef CONFIG_PCI
 	prog->kvirt = pci_alloc_consistent(dev, n_bytes, &prog->bus_addr);
+#else
+	prog->kvirt = kmalloc(n_bytes, in_interrupt()? GFP_ATOMIC: GFP_KERNEL);
+#endif
 	if (!prog->kvirt) {
 		printk(KERN_ERR "dma_prog_region_alloc: pci_alloc_consistent() failed\n");
 		dma_prog_region_free(prog);
@@ -45,7 +49,11 @@
 void dma_prog_region_free(struct dma_prog_region *prog)
 {
 	if (prog->kvirt) {
+#ifdef CONFIG_PCI
 		pci_free_consistent(prog->dev, prog->n_pages << PAGE_SHIFT, prog->kvirt, prog->bus_addr);
+#else
+		kfree(prog->kvirt);
+#endif
 	}
 
 	prog->kvirt = NULL;
@@ -102,8 +110,14 @@
 	}
 
 	/* map sglist to the IOMMU */
+#ifdef CONFIG_PCI
 	dma->n_dma_pages = pci_map_sg(dev, dma->sglist, dma->n_pages, direction);
-
+#else
+	dma->n_dma_pages = dma->n_pages;
+	for (i = 0; i < dma->n_pages; i++) {
+		dma->sglist[i].dma_address = virt_to_bus(page_address(dma->sglist[i].page));
+	}
+#endif
 	if (dma->n_dma_pages == 0) {
 		printk(KERN_ERR "dma_region_alloc: pci_map_sg() failed\n");
 		goto err;
@@ -122,7 +136,9 @@
 void dma_region_free(struct dma_region *dma)
 {
 	if (dma->n_dma_pages) {
+#ifdef CONFIG_PCI
 		pci_unmap_sg(dma->dev, dma->sglist, dma->n_pages, dma->direction);
+#endif
 		dma->n_dma_pages = 0;
 		dma->dev = NULL;
 	}
@@ -170,6 +186,7 @@
 
 void dma_region_sync_for_cpu(struct dma_region *dma, unsigned long offset, unsigned long len)
 {
+#ifdef CONFIG_PCI
 	int first, last;
 	unsigned long rem;
 
@@ -180,10 +197,12 @@
 	last = dma_region_find(dma, offset + len - 1, &rem);
 
 	pci_dma_sync_sg_for_cpu(dma->dev, &dma->sglist[first], last - first + 1, dma->direction);
+#endif
 }
 
 void dma_region_sync_for_device(struct dma_region *dma, unsigned long offset, unsigned long len)
 {
+#ifdef CONFIG_PCI
 	int first, last;
 	unsigned long rem;
 
@@ -194,6 +213,7 @@
 	last = dma_region_find(dma, offset + len - 1, &rem);
 
 	pci_dma_sync_sg_for_device(dma->dev, &dma->sglist[first], last - first + 1, dma->direction);
+#endif
 }
 
 #ifdef CONFIG_MMU
diff -Nur linux-2.6.9-uc0/drivers/ieee1394/Kconfig linux-2.6.9-uc0-lw/drivers/ieee1394/Kconfig
--- linux-2.6.9-uc0/drivers/ieee1394/Kconfig	2004-10-18 23:53:06.000000000 +0200
+++ linux-2.6.9-uc0-lw/drivers/ieee1394/Kconfig	2004-11-09 01:05:23.000000000 +0100
@@ -4,7 +4,7 @@
 
 config IEEE1394
 	tristate "IEEE 1394 (FireWire) support"
-	depends on PCI || BROKEN
+#	depends on PCI || BROKEN
 	help
 	  IEEE 1394 describes a high performance serial bus, which is also
 	  known as FireWire(tm) or i.Link(tm) and is used for connecting all
@@ -88,6 +97,9 @@
 #     bool '    Use PCILynx local RAM' CONFIG_IEEE1394_PCILYNX_LOCALRAM
 #     bool '    Support for non-IEEE1394 local ports' CONFIG_IEEE1394_PCILYNX_PORTS
 # fi
+comment "OHCI-1394 requires PCI"
+	depends on IEEE1394 && PCI=n
+
 config IEEE1394_OHCI1394
 	tristate "OHCI-1394 support"
 	depends on PCI && IEEE1394
diff -Nur linux-2.6.9-uc0/include/asm-m68knommu/kmap_types.h linux-2.6.9-uc0-lw/include/asm-m68knommu/kmap_types.h
--- linux-2.6.9-uc0/include/asm-m68knommu/kmap_types.h	2004-10-18 23:53:06.000000000 +0200
+++ linux-2.6.9-uc0-lw/include/asm-m68knommu/kmap_types.h	2004-11-04 00:04:18.000000000 +0100
@@ -13,6 +13,8 @@
 	KM_PTE1,
 	KM_IRQ0,
 	KM_IRQ1,
+	KM_SOFTIRQ0,
+	KM_SOFTIRQ1,
 	KM_TYPE_NR
 };
 
diff -Nur linux-2.6.9-uc0/include/asm-m68knommu/scatterlist.h linux-2.6.9-uc0-lw/include/asm-m68knommu/scatterlist.h
--- linux-2.6.9-uc0/include/asm-m68knommu/scatterlist.h	2004-10-18 23:53:36.000000000 +0200
+++ linux-2.6.9-uc0-lw/include/asm-m68knommu/scatterlist.h	2004-11-10 19:11:42.000000000 +0100
@@ -1,6 +1,8 @@
 #ifndef _M68KNOMMU_SCATTERLIST_H
 #define _M68KNOMMU_SCATTERLIST_H
 
+#include <linux/mm.h>
+
 struct scatterlist {
 	struct page	*page;
 	unsigned int	offset;
@@ -8,6 +10,10 @@
 	unsigned int	length;
 };
 
+#define sg_address(sg) (page_address((sg)->page) + (sg)->offset
+#define sg_dma_address(sg)      ((sg)->dma_address)
+#define sg_dma_len(sg)          ((sg)->length)
+
 #define ISA_DMA_THRESHOLD	(0xffffffff)
 
 #endif /* !(_M68KNOMMU_SCATTERLIST_H) */
diff -Nur linux-2.6.9-uc0/mm/nommu.c linux-2.6.9-uc0-lw/mm/nommu.c
--- linux-2.6.9-uc0/mm/nommu.c	2004-11-07 18:14:10.000000000 +0100
+++ linux-2.6.9-uc0-lw/mm/nommu.c	2004-11-10 20:01:57.000000000 +0100
@@ -37,6 +37,11 @@
 EXPORT_SYMBOL(sysctl_max_map_count);
 EXPORT_SYMBOL(mem_map);
 
+EXPORT_SYMBOL(vmalloc);
+EXPORT_SYMBOL(vfree);
+EXPORT_SYMBOL(vmalloc_to_page);
+EXPORT_SYMBOL(vmalloc_32);
+
 /*
  * Handle all mappings that got truncated by a "truncate()"
  * system call.

--------------070904020200060107060502--



