From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [PATCH] Re: arm_register() problem with big memory areas
Message-ID: <20030526102457.A18674@morpheus>
References: <11258.1053939955@www67.gmx.net>
Mime-Version: 1.0
In-Reply-To: <11258.1053939955@www67.gmx.net>; from a.neundorf-work@gmx.net on Mon, May 26, 2003 at 11:05:55AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 26 07:33:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

* a.neundorf-work@gmx.net (a.neundorf-work@gmx.net) wrote:
> Changing the kfree()s to vfree()s fixed the crasg and seems to make it work
> for me ( I thought I wouldn't call 
> any functions which would free the memory again so I thought I wouldn't have
> to care for this for testing 
> purposes, but obviously I was wrong). 

I'm not sure this will work in general. vmalloc() memory is different
from kmalloc() memory: it is not physically contiguous. Therefore if
you try to e.g. DMA a block of memory that crosses a page boundary,
you will get the wrong results. Also, you cannot directly map from
vmalloc() pages to I/O bus pages.

I don't know the specifics about how this driver uses the memory, but
I would be very cautious about replacing kmalloc with vmalloc without
fully auditing the driver (to remove any assumption that the memory is
physically contiguous). I would also suggest that you switch between
kmalloc and vmalloc depending on the size of the allocation, since
vmalloc() must allocate at least one whole page (4096 bytes).

The driver should be OK as long as it does not perform any DMA on the
vmalloc memory.

Regards,
Dan



