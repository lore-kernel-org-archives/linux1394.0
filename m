From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [PATCH] Raw1394 big ARM blocks, ioctl and mmap access to it
Message-ID: <20030408081614.A1282@morpheus>
References: <20030408141328.19a4886e.unrau@papillon.ru>
Mime-Version: 1.0
In-Reply-To: <20030408141328.19a4886e.unrau@papillon.ru>; from unrau@papillon.ru on Tue, Apr 08, 2003 at 02:13:28PM +0600
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  8 05:17:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Unrau Alexander <unrau@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Unrau, I've looked at it briefly.

struct large_region is unnecessary. Just use struct dma_region, it
already does what you need.  (mem_map_reserve() is no longer
necessary; setting the VM_RESERVED vma flag is enough to lock the
pages in RAM. In fact, mem_map_reserve() causes a huge memory leak -
I've seen the entire buffer lost on each call).

We should work together on making the raw1394 mmap() operation
cleaner. rawiso is very flexible about this. I think it would be OK
for raw1394 to allocate and mmap one single large mmap() buffer for
all uses (rawiso as well as your ARM code). libraw1394 can choose to
manage the buffer however it wants. rawiso imposes no restrictions on
the buffer layout, and hopefully ARM won't either.

How about we add an ioctl to raw1394, like
RAW1394_IOC_ALLOC_MMAP_BUFFER, that would allocate a dma_region of a
given size. The regular mmap() operation will map this buffer. Then,
libraw1394 can use the buffer memory for whatever it wants. We should
be careful though about re-sizing the buffer, which will be necessary
since rawiso sometimes, but not always, wants huge buffer sizes. I
suggest that we allow libraw1394 to increase the size of the buffer
but not decrease it. (I have some experience here with dv1394 - it is
OK to enlarge the DMA buffer even after the first call to mmp(), but
you can never shrink it, since there is no easy way to get rid of all
possible mappings of the pages that will be freed).

Regards,
Dan



