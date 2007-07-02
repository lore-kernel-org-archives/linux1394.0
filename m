Message-ID: <46893D66.1090001@s5r6.in-berlin.de>
Date: Mon, 02 Jul 2007 20:01:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 6/6] firewire: fw-sbp2: preallocate command ORB and page
	table
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>	
	<tkrat.d38eecdf453c8f84@s5r6.in-berlin.de>	
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>	
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>	
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>	
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>	
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
In-Reply-To: <59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> I'm not a big fan of this.  It's going to be harder to implement the
> multiple command orb/doorbell scheme,

That remains to be seen.  Of course if we want potentially very long
lists of pending ORBs, then dynamic allocation would be preferrable.

It may quite likely happen that short lists give same throughput as long
lists, because the Linux I/O schedulers are better than firmwares.

Might even turn out that appended lists don't offer any measurable
performance benefit at all.  My last tests with the old sbp2 driver
actually hinted just that; however these findings are not conclusive
because sbp2's handling of dynamically appended lists is known buggy.

BTW, if we unscientifically predict future developments in (fw-)sbp2
based on how sbp2's development history went on, ORB lists will be
implemented in fw-sbp2 or fixed in sbp2 right after hell froze over.
;-)

> and I don't really think that
> the kmalloc is a performance problem.  Best case, it will lower the
> cpu load a little bit during high volume IO but not affect throughput,
> worst case it won't be noticeable at all.

Well, I should have mentioned in my post that I did a few tests on a PC
with relatively much horsepower.  I could *not* determine any change
from before and after my patch in CPU utilization.  If there was any, it
went under in the usual noise and imprecision of measurement.  I didn't
test it yet on a lesser CPU where I perhaps might get a bigger signal to
noise ratio regarding CPU utilization.

I/O bandwidth is of course entirely unaffected by the patch.

> Also, reusing the orb is more messier compared to just allocating
> a new one.

No, the statically allocated ORB is simpler as long as there is only
0...1 pending ORB.  You may be right though if dynamically appended ORB
lists are going to be implemented.

> And if the
> kmalloc really is a performance problem, we should look into using a
> circular buffer of orbs allocated out of a page,

It isn't a performance problem, at least not on the test machine.

> permanently mapped
> for outgoing dma, much like how we do the dma handling for ohci.

Well, after the patch it /is/ permanently mapped for DMA, of course.  I
still allow non-coherent DMA, hence dma_sync_single_for_{cpu,device}.  I
thought about switching to coherent DMA.

Anyway, I will put this patch aside until I feel like doing CPU
utilization measurements on an older PC.  If results on that CPU are the
same as on the beefy one, I'll drop the patch even though I like the
pre-allocated ORB better.

For the meantime I will post a tiny patch which corrects the mentioned
dma_unmap_single bug.
-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/



