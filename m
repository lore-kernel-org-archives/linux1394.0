Message-ID: <4DCAAEFF.8060907@ladisch.de>
Date: Wed, 11 May 2011 17:45:03 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings
	for iso packets
References: <4DC960B2.40406@ladisch.de> <20110510203826.17d1ad91@stein>
In-Reply-To: <20110510203826.17d1ad91@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On May 10 Clemens Ladisch wrote:
> >  This patch set adds these calls.

This is actually not true, the _sync_for_device(..., DMA_FROM_DEVICE)
and _sync_for_cpu(..., DMA_TO_DEVICE) calls are missing.  I'm not sure
what their effects are on the architectures where they are needed (if
there are any), but the Linux DMA API requires them.

> > I'm not quite sure how to handle this in the cdev API: adding an ioctl
> > for synchronizing would extend the API (and it would be easy to forget
> > the call because nobody tests outside of x86 anyway), but using coherent
> > mappings would disable caching on non-coherent arches and thus kill the
> > performance.  There are two alternative patches, 3a and 3b.  :)
> 
>   - Are there any other kernel--userspace ABIs with zero copy DMA?  If
>     yes, how do they do it?

The only one I have experience with is ALSA, which always uses coherent
mappings.

>   - Without having thought deeply about it:  Can't we sync in dequeue_event
>     (IR) and queue_iso (IT)?

dequeue_event should be possible, but as for queue_iso, the API allows
filling the payoad buffer after queueing the packet.  (I don't know if
anybody does this, though.)

> On patch 3b/3:
> (b) One downside of this approach is that firewire-core cannot propagate a
> dead-code implementation into userspace drivers.

The best one could do would be to copy the #ifdefs to firewire-cdev.h,
or to add an ioctl to ask the kernel about it.

B.J. Buchalter wrote:
| On May 10, 2011, at 11:58 AM, Clemens Ladisch wrote:
| > Does your arch define CONFIG_ARM_DMA_MEM_BUFFERABLE?
| 
| Yes.

Okay, so this problem is not urgent.



Hmm, after looking at some arch implementations, I think that adding
more mappings for streaming mappings is not possible at all on most non-
coherent arches, because on those with virtually-tagged caches (like
ARM), flushing the cache would require knowing all virtual address
aliases of the page, but the current DMA code does not handle that, it
flushes just the known kernel virtual address.  This implies that
patches 1,2,3b are useless, and that core-iso.c should be changed to use
dma_alloc_coherent.


Regards,
Clemens



