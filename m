From: Christoph Hellwig <hch@lst.de>
Subject: Re: [uClinux-dev] RFC: PATCH to support IEEE1394 on non-PCI / non-MMU platforms
Message-ID: <20041114091248.GA30771@lst.de>
References: <41926EBF.6000006@mailcan.com>
Mime-Version: 1.0
In-Reply-To: <41926EBF.6000006@mailcan.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 14 01:13:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Leon Woestenberg <leonw@mailcan.com>
Cc: uClinux development list <uclinux-dev@uclinux.org>, linux1394-devel@lists.sourceforge.net

> +#ifdef CONFIG_PCI
>  	prog->kvirt = pci_alloc_consistent(dev, n_bytes, &prog->bus_addr);
> +#else
> +	prog->kvirt = kmalloc(n_bytes, in_interrupt()? GFP_ATOMIC: GFP_KERNEL);
> +#endif
>  	if (!prog->kvirt) {
>  		printk(KERN_ERR "dma_prog_region_alloc: pci_alloc_consistent() failed\n");
>  		dma_prog_region_free(prog);
> @@ -45,7 +49,11 @@
>  void dma_prog_region_free(struct dma_prog_region *prog)
>  {
>  	if (prog->kvirt) {
> +#ifdef CONFIG_PCI
>  		pci_free_consistent(prog->dev, prog->n_pages << PAGE_SHIFT, prog->kvirt, prog->bus_addr);
> +#else
> +		kfree(prog->kvirt);
> +#endif

Please don't do things like this.  Use dma_alloc_coherent /
dma_free_coherent (aka the generic routines) instead of the pci specific
ones everywhere.  Also replace the struct pci_dev * with a struct device
* and then you can derive that one either from the pci_dev or from your
platform's busses implementation.

> +#ifdef CONFIG_PCI
>  	dma->n_dma_pages = pci_map_sg(dev, dma->sglist, dma->n_pages, direction);
> -
> +#else
> +	dma->n_dma_pages = dma->n_pages;
> +	for (i = 0; i < dma->n_pages; i++) {
> +		dma->sglist[i].dma_address = virt_to_bus(page_address(dma->sglist[i].page));
> +	}
> +#endif

Dito here (use dma_map_sg/dma_unmap_sg) - note that virt_to_bus is
deprecated and shouldn't be used at all.

> -	depends on PCI || BROKEN
> +#	depends on PCI || BROKEN

Please don't unbcomment things in the Kconfig - just remove it once it's
not true anymore.

> +comment "OHCI-1394 requires PCI"
> +	depends on IEEE1394 && PCI=n

bogus.  With the partial patch you sent it still depends on PCI.
Once you submit your bus glue make it depend on PCI || YOUR_BUS




