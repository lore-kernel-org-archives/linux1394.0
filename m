From: Ben Collins <bcollins@debian.org>
Subject: Re: Memory allocation
Message-ID: <20030509133859.GP679@phunnypharm.org>
References: <3EBA2D26.7B782F13@emt.iis.fhg.de> <20030508152409.A30808@morpheus> <3EBB4E21.AC150B4B@emt.iis.fhg.de> <20030509092458.A10835@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030509092458.A10835@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 07:13:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Joachim Deguara <dga@emt.iis.fhg.de>, linux1394-devel@lists.sourceforge.net

On Fri, May 09, 2003 at 09:24:58AM -0400, Dan Maas wrote:
> * Joachim Deguara (dga@emt.iis.fhg.de) wrote:
> > This is what I was thinking.  That it might be *possible* to use vmalloc,
> > especially on the highly developed i386 kernel.  But, it seams problematic on
> > the sh-kernel.  I am not to impressed with how the sh-kernel does the pci_map_sg
> > and maybe the memory management with the SH is the problem instead of the 1394
> > driver.
> 
> This sounds like a good question to ask on the linux-kernel
> list. Someone there should know whether the PCI DMA API is working on
> SH.
> 
> I can't see any way around vmalloc(), since we need to allocate a such
> a large DMA buffer. (I suppose we could allocate one page at a time
> and do our own virtual mapping, but that's a LOT of complexity, and
> vmalloc() should work fine as far as I know - plenty of other drivers
> use it!).

If SH has issues with PCI DMA, I suggest Cc'ing Dave Miller aswell,
since he wrote the majority of the API and can explain the usage and
answer the detailed questions.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



