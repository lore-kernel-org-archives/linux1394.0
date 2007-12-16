Message-ID: <47658DCE.5090706@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 21:42:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate	buffers	for	DMA
	descriptors
References: <1197665906.27951.26.camel@aries.csail.mit.edu>	<476463F9.2050902@s5r6.in-berlin.de>	<1197778578.27414.63.camel@pisces.mit.edu>	<47652316.1090905@s5r6.in-berlin.de>	<1197825693.27414.71.camel@pisces.mit.edu>	<4765690D.50308@s5r6.in-berlin.de>
	<1197834949.27414.92.camel@pisces.mit.edu>
In-Reply-To: <1197834949.27414.92.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sun, 2007-12-16 at 19:06 +0100, Stefan Richter wrote:
>>> Once this is done, we can actually remove the dual-buffer support from
>>> juju and use packet-per-buffer for everything.
>> There have been concerns raised whether this can be done with a
>> comparably low overhead as dual-buffer, which might be relevant in
>> embedded applications or to people who want to capture many simultaneous
>> streams on a single box.
> 
> Well, if dual-buffer truly provides a performance advantage, you're
> right, we should keep it.
> 
> Looking at the code, however, I think the current packet-per-buffer
> support should be just as fast as the dual buffer support.  Both are
> zero-copy.  Is the larger number of descriptors required for the
> packet-per-buffer program the concern?

According to what Jarod got with the 1 GHz C3, CPU utilization doesn't
seem to be an issue in his current packet-per-buffer code anymore.

I have no idea whether the footprint of the descriptors and their DMA
mappings could approach any critical point.

If it is like you wrote in the other mail --- dual-buffer insufficiently
specified in OHCI 1.1, slightly differing implementations exist, and we
might end up with per-chip workarounds or whitelists --- then we should
rather drop dual-buffer even if it had a small performance bonus on the
few chips where it works like we expect it to work.  If we can have only
either simplicity or the very last bit of performance optimization but
not both, I for one gladly prefer simplicity.
-- 
Stefan Richter
-=====-=-=== ==-- =----
http://arcgraph.de/sr/



