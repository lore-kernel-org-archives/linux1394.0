From: Ben Collins <bcollins@debian.org>
Subject: Re: Kernel oops allocating DMA memory space
Message-ID: <20040223145903.GE4407@phunnypharm.org>
References: <1077529135.476.16.camel@spiff> <20040223123851.GA4407@phunnypharm.org> <1077544611.449.16.camel@spiff> <20040223134505.GD4407@phunnypharm.org> <1077547293.355.8.camel@spiff>
Mime-Version: 1.0
In-Reply-To: <1077547293.355.8.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 07:27:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Ok, try the attached patch. I did a lot of cleanup here, but the main
change is to use vmalloc instead of kmalloc.


===== dma.c 1.6 vs edited =====
--- 1.6/drivers/ieee1394/dma.c	Mon Dec 29 17:04:51 2003
+++ edited/dma.c	Mon Feb 23 09:57:17 2004
@@ -26,11 +26,11 @@
 int  dma_prog_region_alloc(struct dma_prog_region *prog, unsigned long n_bytes, struct pci_dev *dev)
 {
 	/* round up to page size */
-	n_bytes = round_up_to_page(n_bytes);
+	n_bytes = PAGE_ALIGN(n_bytes);
 
-	prog->n_pages = n_bytes / PAGE_SIZE;
+	prog->n_pages = n_bytes >> PAGE_SHIFT;
 
-	prog->kvirt = pci_alloc_consistent(dev, prog->n_pages * PAGE_SIZE, &prog->bus_addr);
+	prog->kvirt = pci_alloc_consistent(dev, n_bytes, &prog->bus_addr);
 	if (!prog->kvirt) {
 		printk(KERN_ERR "dma_prog_region_alloc: pci_alloc_consistent() failed\n");
 		dma_prog_region_free(prog);
@@ -45,7 +45,7 @@
 void dma_prog_region_free(struct dma_prog_region *prog)
 {
 	if (prog->kvirt) {
-		pci_free_consistent(prog->dev, prog->n_pages * PAGE_SIZE, prog->kvirt, prog->bus_addr);
+		pci_free_consistent(prog->dev, prog->n_pages << PAGE_SHIFT, prog->kvirt, prog->bus_addr);
 	}
 
 	prog->kvirt = NULL;
@@ -67,44 +67,42 @@
 
 int dma_region_alloc(struct dma_region *dma, unsigned long n_bytes, struct pci_dev *dev, int direction)
 {
-	unsigned int i, n_pages;
+	unsigned int i;
 
 	/* round up to page size */
-	n_bytes = round_up_to_page(n_bytes);
+	n_bytes = PAGE_ALIGN(n_bytes);
 
-	n_pages = n_bytes / PAGE_SIZE;
+	dma->n_pages = n_bytes >> PAGE_SHIFT;
 
-	dma->kvirt = vmalloc_32(n_pages * PAGE_SIZE);
+	dma->kvirt = vmalloc_32(n_bytes);
 	if (!dma->kvirt) {
 		printk(KERN_ERR "dma_region_alloc: vmalloc_32() failed\n");
 		goto err;
 	}
 
-	dma->n_pages = n_pages;
-
 	/* Clear the ram out, no junk to the user */
-	memset(dma->kvirt, 0, n_pages * PAGE_SIZE);
+	memset(dma->kvirt, 0, n_bytes);
 
 	/* allocate scatter/gather list */
-	dma->sglist = kmalloc(dma->n_pages * sizeof(struct scatterlist), GFP_KERNEL);
+	dma->sglist = vmalloc(dma->n_pages * sizeof(*dma->sglist));
 	if (!dma->sglist) {
-		printk(KERN_ERR "dma_region_alloc: kmalloc(sglist) failed\n");
+		printk(KERN_ERR "dma_region_alloc: vmalloc(sglist) failed\n");
 		goto err;
 	}
 
 	/* just to be safe - this will become unnecessary once sglist->address goes away */
-	memset(dma->sglist, 0, dma->n_pages * sizeof(struct scatterlist));
+	memset(dma->sglist, 0, dma->n_pages * sizeof(*dma->sglist));
 
 	/* fill scatter/gather list with pages */
 	for (i = 0; i < dma->n_pages; i++) {
-		unsigned long va = (unsigned long) dma->kvirt + i * PAGE_SIZE;
+		unsigned long va = (unsigned long) dma->kvirt + (i << PAGE_SHIFT);
 			
 		dma->sglist[i].page = vmalloc_to_page((void *)va);
 		dma->sglist[i].length = PAGE_SIZE;
 	}
 
 	/* map sglist to the IOMMU */
-	dma->n_dma_pages = pci_map_sg(dev, &dma->sglist[0], dma->n_pages, direction);
+	dma->n_dma_pages = pci_map_sg(dev, dma->sglist, dma->n_pages, direction);
 
 	if (dma->n_dma_pages == 0) {
 		printk(KERN_ERR "dma_region_alloc: pci_map_sg() failed\n");
@@ -130,7 +128,7 @@
 	}
 
 	if (dma->sglist) {
-		kfree(dma->sglist);
+		vfree(dma->sglist);
 		dma->sglist = NULL;
 	}
 
@@ -199,7 +197,7 @@
 		goto out;
 
 	if ( (address < (unsigned long) area->vm_start) ||
-	    (address > (unsigned long) area->vm_start + (PAGE_SIZE * dma->n_pages)) )
+	    (address > (unsigned long) area->vm_start + (dma->n_pages << PAGE_SHIFT)) )
 		goto out;
 
 	if (type)
@@ -229,7 +227,7 @@
 
 	/* check the length */
 	size = vma->vm_end - vma->vm_start;
-	if (size > (PAGE_SIZE * dma->n_pages))
+	if (size > (dma->n_pages << PAGE_SHIFT))
 		return -EINVAL;
 
 	vma->vm_ops = &dma_region_vm_ops;
===== dma.h 1.3 vs edited =====
--- 1.3/drivers/ieee1394/dma.h	Sat Jun 14 08:57:26 2003
+++ edited/dma.h	Mon Feb 23 07:54:37 2004
@@ -73,12 +73,4 @@
    relative to the beginning of the dma_region */
 dma_addr_t dma_region_offset_to_bus(struct dma_region *dma, unsigned long offset);
 
-/* round up a number of bytes to be a multiple of the PAGE_SIZE */
-static inline unsigned long round_up_to_page(unsigned long len)
-{
-	if (len % PAGE_SIZE)
-		len += PAGE_SIZE - (len % PAGE_SIZE);
-	return len;
-}
-
 #endif /* IEEE1394_DMA_H */
-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



