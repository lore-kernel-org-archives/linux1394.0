From: Ben Collins <bcollins@debian.org>
Subject: Re: Kernel oops allocating DMA memory space
Message-ID: <20040223123851.GA4407@phunnypharm.org>
References: <1077529135.476.16.camel@spiff>
Mime-Version: 1.0
In-Reply-To: <1077529135.476.16.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 05:06:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Mon, Feb 23, 2004 at 10:38:56AM +0100, Damien Douxchamps wrote:
> Hi all,
> 
> As recently reported by Johann Schoonees, the kernel crashes when trying
> to allocate large DMA regions. This typically happens with high-res
> cameras and can be reproduced.
> 
> So far I've narrowed the problem to dma.c, dma_region_alloc, around line
> 88: the allocation
> 
> dma->sglist = kmalloc(dma->n_pages * sizeof(struct scatterlist),
> GFP_KERNEL);
> 
> fails when the number of DMA pages "dma->n_pages" is over 8192. On my
> machine the DMA page size is 4KB, which means the DMA buffer size limit
> is 33.554.432 bytes == 32768 KB == 32 MB. Does this limit sounds
> familiar to anyone?

Yeah, but this kmalloc shouldn't fail. The struct scatterlist is only
less than 32 bytes on the architectures I looked at. So even if n_pages
is 8192, that's less than 256k for this kmalloc().

Are you sure it isn't the vmalloc_32() that fails?

I'm thinking that dma_region_alloc should memset() the *dma to zero
before starting, else dma_region_free() might not work correctly.

> Also, there is no message in the kernel log the DMA region allocation
> fails (strange: there is a printk around line 91...). Following the
> error procedure of the function, "dma_region_free()" is called and exits
> successfully. The kernel seems to hang when the function returns. 

I think you need to redo your tests to make sure you are seeing what you
think you are.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



