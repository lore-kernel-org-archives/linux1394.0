Message-ID: <3EBA2D26.7B782F13@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Memory allocation
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  8 03:13:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello all, i am somewhat new to kernel and driver programming and i have a
question about memory allocation.
I am getting some funny stuff trying to get the 1394 ISO Receive to work on an
SH4 processor.  I think that the SH4 linux kernel might be more to blame, but I
have a question about the memory allocation.  I noticed that kmalloc is used for
most memory allocation.  Then when we get into the dma.c we see that the DMA
descriptors are allocated with pci_alloc_consistent in dma_prog_region_alloc. 
This made sense, but I at first I thought that the DMA descriptors and programs
are written to the OHCI chip, so if they are located on the OHCI chip then why
do we have to allocate memory for them.  But I guess the Command Pointer points
to the dma decriptors in host memory.  Well anyway the memory allocation would
then make sense, no problem.  

What I find funny is when we go to dma_region_alloc.  This sets up the buffers
that are pointed to from the DMA programs as to where the data should be
written/read from.  Here we are using vmalloc_32. And that looked weird, or at
least through a lot of debugging screamed bad at me.  I also foround in the
kernel documenation under DMA-mapping.txt a piece that said not to use vmalloc
for DMA. This is probably a result that the sh4 kernel handles this bad, it has
trouble translating this into a bus address and vice versa.  Is this proper to
use vmalloc_32 in this situation?  Does this not cause DMA problems? Any further
explanations to fill in the holes in my understanding are welcome.

-joachim 


-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/69-4851 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/69-4399



