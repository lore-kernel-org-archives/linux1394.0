Date: Tue, 10 May 2011 20:38:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings
	for iso packets
Message-ID: <20110510203826.17d1ad91@stein>
In-Reply-To: <4DC960B2.40406@ladisch.de>
References: <4DC960B2.40406@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 10 Clemens Ladisch wrote:
> The isochronous packet buffers use streaming DMA mappings, so on non-
> coherent architectures (see the list below), we have to call the
> dma_sync_* functions at the proper time to ensure that the packet data
> does not get corrupted.  (Apparently, there was not much testing on
> those architectures.)

Yes, appears so.  Generally, I for one only tested PPC32 as the only
non-X86 architecture, and only briefly to a very limited extent a long
time ago.  That Juju's isochronous I/O relies on cache-coherent buffer
memory was on my radar but somehow :-) there never was a need to do
anything about it.

> This patch set adds these calls.
> 
> I'm not quite sure how to handle this in the cdev API: adding an ioctl
> for synchronizing would extend the API (and it would be easy to forget
> the call because nobody tests outside of x86 anyway), but using coherent
> mappings would disable caching on non-coherent arches and thus kill the
> performance.  There are two alternative patches, 3a and 3b.  :)
[...]

  - Are there any other kernel--userspace ABIs with zero copy DMA?  If
    yes, how do they do it?  (Cc of the patch series to lkml would have
    been good.)

  - Without having thought deeply about it:  Can't we sync in dequeue_event
    (IR) and queue_iso (IT)?

On patch 1/3:  Ideal would be an implementation that is recognizable as
dead code to the compiler on cache-coherent architectures.  This may be
impossible to achieve though, hence we should consider some ugly
#if/#else/#endif blocks to make it dead code on a few selected (widely
deployed) cache-coherent architectures.

On patch 3b/3:  (a) The ABI version increment is not strictly necessary.
(b) One downside of this approach is that firewire-core cannot propagate a
dead-code implementation into userspace drivers.
-- 
Stefan Richter
-=====-==-== -=-= -=-=-
http://arcgraph.de/sr/



