Message-Id: <200402291346.i1TDkB79014191@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: trunk drivers freeze during/after init
In-Reply-To: <20040229032652.GC11537@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 05:58:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 28 Feb, Ben Collins wrote:
> How about this, in the kmem_cache_create, change the SLAB_HWCACHE_ALIGN
> to 0, and see if that fixes it for you.

The rev 1166 has 0 there anyway. SLAB_HWCACHE_ALIGN got in there
at rev 1168. I tested 1172 and 1166 and both behave the same.
I tested also SLAB_HWCACHE_ALIGN|SLAB_MUST_HWCACHE_ALIGN out of
curiosity; doesn't change it either.

Then I added another printk at the beginning of
hpsb_free_packet(). Result:
_alloc_packet enter
_alloc_packet mid
_free_packet enter
ieee1394: unsolicited response packet received - tcode mismatch
Unable to handle kernel paging request at virtual address 00100104
[...]
 <0>Kernel panic: Fatal exception in interrupt
In interrupt handler - not syncing

And with more printks around kfree(data) in hpsb_send_packet():
ohci1394: fwhost0: Packet sent to node 63...
_free_packet enter
_alloc_packet enter
_alloc_packet mid
_free_packet enter
_alloc_packet enter
_alloc_packet mid
_free_packet enter
ieee1394: unsolicited response packet received - tcode mismatch
_send_packet before kfree(data)
_send_packet after kfree(data)
_send_packet before kfree(data)
_send_packet after kfree(data)

Then it hangs but the panic message does not show up.
Another two times it did not panic immediately but only after I
entered shutdown -r now or modprobe -r ohci1394 shortly after the
above kernel messages.

(This is all still rev 1166.)

But I wonder about the constructor callback. The initialization
done in the ctor since rev 1166 was done in hpsb_alloc_packet()
in rev 1165 and before, that is on a per packet basis. But the
ctor callback is only used "when new pages are allocated by the
cache". As far as I understand slab.c, the callback is called in
cache_grow() only. Does that mean that packet->header/list/state/
generation/refcnt are not initialized per packet anymore? Don't
they need to be?
-- 
Stefan Richter
-=====-=-=-- --=- ===-=
http://arcgraph.de/sr/




