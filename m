Message-ID: <3EBB4E21.AC150B4B@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Re: Memory allocation
References: <3EBA2D26.7B782F13@emt.iis.fhg.de> <20030508152409.A30808@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  8 23:44:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> 
> * Joachim Deguara (dga@emt.iis.fhg.de) wrote:
> > have a question about the memory allocation.  I noticed that kmalloc is used for
> > most memory allocation.  Then when we get into the dma.c we see that the DMA
> > descriptors are allocated with pci_alloc_consistent in dma_prog_region_alloc.
> 
> Right. kmalloc() is used for memory that is private to the kernel,
> while pci_alloc_consistent() is used for memory that is also
> accessible to the OHCI card. pci_alloc_consistent() both allocates the
> memory (in system RAM) and makes it addressable to the OHCI card.
> 
> > What I find funny is when we go to dma_region_alloc.  This sets up
> > the buffers that are pointed to from the DMA programs as to where
> > the data should be written/read from.  Here we are using
> > vmalloc_32. And that looked weird, or at least through a lot of
> > debugging screamed bad at me.  I also foround in the kernel
> > documenation under DMA-mapping.txt a piece that said not to use
> > vmalloc for DMA.
> 
> We must use vmalloc() because the DMA buffer can be very large
> (several MB). kmalloc()/pci_alloc_consistent() cannot allocate more
> than 128KB of memory (and that will usually fail), since they allocate
> contiguous pages. vmalloc() allocates physically non-contiguous pages,
> and then creates a kernel memory mapping to make them virtually
> contiguous.
> 
> You *can* use memory from vmalloc() for DMA - you just have to take
> special care to undo the virtual kernel mapping and map the proper
> physical pages (we use pci_map_sg() for this). See dma_region_alloc()
> and dma_region_offset_to_bus(). This is a common techninque used by
> several drivers that need to use large DMA buffers. bttv.c is another
> example.

This is what I was thinking.  That it might be *possible* to use vmalloc,
especially on the highly developed i386 kernel.  But, it seams problematic on
the sh-kernel.  I am not to impressed with how the sh-kernel does the pci_map_sg
and maybe the memory management with the SH is the problem instead of the 1394
driver.  Thats why I thought maybe there is a better alternative to using
vmalloc.

Also I noticed that we jumped to using pages with the memory allocation instead
of addresses. Why?  I knew that the SH kernel's memory management was broke when
I found massive holes where it would automaticall go for the scatterlist address
and not the page.

> 
> Note, however, that on platforms without a PCI MMU (e.g. x86),
> pci_map_sg() and friends are mostly no-ops. So, there may be bugs in
> our implementation that we haven't detected because we're not running
> on a platform with a PCI MMU. On the other hand, we do have success
> reports on PPC and UltraSparc.
> 
> I encourage you to read "Linux Device Drivers", 2nd ed., by Rubini and
> Corbet. It includes a detailed explanation of the vmalloc() DMA
> technique.

Thanks for the tip.

-joachim
> 
> Regards,
> Dan
> 
> -------------------------------------------------------
> Enterprise Linux Forum Conference & Expo, June 4-6, 2003, Santa Clara
> The only event dedicated to issues related to Linux enterprise solutions
> www.enterpriselinuxforum.com
> 
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/69-4851 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/69-4399



