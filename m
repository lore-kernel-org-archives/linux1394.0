Message-Id: <200402291411.i1TEBh79015761@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: trunk drivers freeze during/after init
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 06:24:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 29 Feb, I wrote:
> But I wonder about the constructor callback. The initialization
> done in the ctor since rev 1166 was done in hpsb_alloc_packet()
> in rev 1165 and before, that is on a per packet basis. But the
> ctor callback is only used "when new pages are allocated by the
> cache". As far as I understand slab.c, the callback is called in
> cache_grow() only. Does that mean that packet->header/list/state/
> generation/refcnt are not initialized per packet anymore? Don't
> they need to be?

I fetched rev 1175 now and put the whole functionality from
hpsb_packet_ctor() back into hpsb_alloc_packet(). Looks like it
works again.
-- 
Stefan Richter
-=====-=-=-- --=- ===-=
http://arcgraph.de/sr/




