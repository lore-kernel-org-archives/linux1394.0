From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Memory allocation
Message-ID: <20030509092458.A10835@morpheus>
References: <3EBA2D26.7B782F13@emt.iis.fhg.de> <20030508152409.A30808@morpheus> <3EBB4E21.AC150B4B@emt.iis.fhg.de>
Mime-Version: 1.0
In-Reply-To: <3EBB4E21.AC150B4B@emt.iis.fhg.de>; from dga@emt.iis.fhg.de on Fri, May 09, 2003 at 08:43:45AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 06:26:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joachim Deguara <dga@emt.iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

* Joachim Deguara (dga@emt.iis.fhg.de) wrote:
> This is what I was thinking.  That it might be *possible* to use vmalloc,
> especially on the highly developed i386 kernel.  But, it seams problematic on
> the sh-kernel.  I am not to impressed with how the sh-kernel does the pci_map_sg
> and maybe the memory management with the SH is the problem instead of the 1394
> driver.

This sounds like a good question to ask on the linux-kernel
list. Someone there should know whether the PCI DMA API is working on
SH.

I can't see any way around vmalloc(), since we need to allocate a such
a large DMA buffer. (I suppose we could allocate one page at a time
and do our own virtual mapping, but that's a LOT of complexity, and
vmalloc() should work fine as far as I know - plenty of other drivers
use it!).

> Also I noticed that we jumped to using pages with the memory
> allocation instead of addresses. Why?

HIGHMEM. In a HIGHMEM kernel not all physical pages are addressable by
the kernel. Every page has a struct page* but not every page has an
address.

Regards,
Dan



