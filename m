Date: Mon, 23 Nov 2009 21:07:13 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH firewire libraw1394 ffado] make ffado work with the new
	firewire stack
In-Reply-To: <tkrat.506133e507d60f84@s5r6.in-berlin.de>
Message-ID: <tkrat.91539e2a9ba6dded@s5r6.in-berlin.de>
References: <20091119200002.GA15244@redhat.com>
	<tkrat.a35e0ba1ab62b090@s5r6.in-berlin.de>
	<tkrat.506133e507d60f84@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> [on a TSB82AA2]
>> When I start jackd, it reports xruns at a frequency of an order of
>> magnitude of one per second.  Playback is therefore very choppy.  Soon,
>> jackd dies.  IOW sound gets through but it is unusable.
> 
> Same on an OHCI 1.0 NEC card and an OHCI 1.0 VIA VT6306 card

...and a TSB43AB22(A) card.

Things improved when I let jackd run in the FIFO scheduling class like
it is intended, and chose a smaller buffer size.  So, playback does run
pretty stable now, considering that this is a vanilla kernel, not an -rt
one.

For the record, I also tried the patch below which lets firewire-ohci
emulate rawiso's start-on-cycle behaviour (client only sets cycleCount
of the cycleMatch field, kernel picks a cycleSecond).  I also tried this
with a cycle reserve of 100 instead of 1000 and with an unconditional
cycle_seconds++.  This did not help at all, which makes sense if we
assume for a moment that ffado starts the transmission once rather than
many times over.
---
 drivers/firewire/ohci.c |   24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

Index: linux-2.6.32-rc7/drivers/firewire/ohci.c
===================================================================
--- linux-2.6.32-rc7.orig/drivers/firewire/ohci.c
+++ linux-2.6.32-rc7/drivers/firewire/ohci.c
@@ -2005,6 +2005,28 @@ static struct fw_iso_context *ohci_alloc
 	return ERR_PTR(ret);
 }
 
+static u32 match_cycle(struct fw_ohci *ohci, s32 cycle)
+{
+	u32 cycle_time, cycle_seconds;
+	s32 cycle_count;
+
+	/* Only accept the subseconds part */
+	cycle &= 0x1fff;
+
+	/* Choose a next-best seconds part */
+	cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
+	cycle_seconds = cycle_time >> 25;
+	cycle_count = (cycle_time >> 12) & 0x1fff;
+	/*
+	 * If the next start cycle is less than 1000*125us away,
+	 * defer to next second
+	 */
+	if (cycle_count - cycle < 1000)
+		cycle_seconds++;
+
+	return (cycle_seconds & 3) << 13 | cycle;
+}
+
 static int ohci_start_iso(struct fw_iso_context *base,
 			  s32 cycle, u32 sync, u32 tags)
 {
@@ -2018,7 +2040,7 @@ static int ohci_start_iso(struct fw_iso_
 		match = 0;
 		if (cycle >= 0)
 			match = IT_CONTEXT_CYCLE_MATCH_ENABLE |
-				(cycle & 0x7fff) << 16;
+				match_cycle(ohci, cycle) << 16;
 
 		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 1 << index);
 		reg_write(ohci, OHCI1394_IsoXmitIntMaskSet, 1 << index);
-- 
Stefan Richter
-=====-==--= =-== =-===
http://arcgraph.de/sr/




