From: Dan Maas <dmaas@maasdigital.com>
Message-ID: <20030508152409.A30808@morpheus>
References: <3EBA2D26.7B782F13@emt.iis.fhg.de>
Mime-Version: 1.0
In-Reply-To: <3EBA2D26.7B782F13@emt.iis.fhg.de>; from dga@emt.iis.fhg.de on Thu, May 08, 2003 at 12:10:46PM +0200
Subject: Re: Memory allocation
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  8 18:33:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joachim Deguara <dga@emt.iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

* Joachim Deguara (dga@emt.iis.fhg.de) wrote:
> have a question about the memory allocation.  I noticed that kmalloc is used for
> most memory allocation.  Then when we get into the dma.c we see that the DMA
> descriptors are allocated with pci_alloc_consistent in dma_prog_region_alloc. 

Right. kmalloc() is used for memory that is private to the kernel,
while pci_alloc_consistent() is used for memory that is also
accessible to the OHCI card. pci_alloc_consistent() both allocates the
memory (in system RAM) and makes it addressable to the OHCI card.

> What I find funny is when we go to dma_region_alloc.  This sets up
> the buffers that are pointed to from the DMA programs as to where
> the data should be written/read from.  Here we are using
> vmalloc_32. And that looked weird, or at least through a lot of
> debugging screamed bad at me.  I also foround in the kernel
> documenation under DMA-mapping.txt a piece that said not to use
> vmalloc for DMA.

We must use vmalloc() because the DMA buffer can be very large
(several MB). kmalloc()/pci_alloc_consistent() cannot allocate more
than 128KB of memory (and that will usually fail), since they allocate
contiguous pages. vmalloc() allocates physically non-contiguous pages,
and then creates a kernel memory mapping to make them virtually
contiguous.

You *can* use memory from vmalloc() for DMA - you just have to take
special care to undo the virtual kernel mapping and map the proper
physical pages (we use pci_map_sg() for this). See dma_region_alloc()
and dma_region_offset_to_bus(). This is a common techninque used by
several drivers that need to use large DMA buffers. bttv.c is another
example.

Note, however, that on platforms without a PCI MMU (e.g. x86),
pci_map_sg() and friends are mostly no-ops. So, there may be bugs in
our implementation that we haven't detected because we're not running
on a platform with a PCI MMU. On the other hand, we do have success
reports on PPC and UltraSparc.

I encourage you to read "Linux Device Drivers", 2nd ed., by Rubini and
Corbet. It includes a detailed explanation of the vmalloc() DMA
technique.

Regards,
Dan



