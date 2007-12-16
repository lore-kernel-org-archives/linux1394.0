Message-ID: <4765690D.50308@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 19:06:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers	for	DMA
	descriptors
References: <1197665906.27951.26.camel@aries.csail.mit.edu>	<476463F9.2050902@s5r6.in-berlin.de>	<1197778578.27414.63.camel@pisces.mit.edu>	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
In-Reply-To: <1197825693.27414.71.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> For the OHCI 1.0 controllers, the problem is that Kristian originally
> assumed dual-buffer would be available when he wrote the juju patch for
> libdc1394.

It's sad that there are still so many OHCI 1.0 cards sold, and moreover,
that all these cards (except VT6306 based ones) are actually OHCI 1.1
implementations, programmed by EEPROM to dumb themselves down to OHCI
1.0 mode.  Even Apple manages to program the FW323s they use as OHCI 1.0
chips.  (Picture me throwing myself down and damning humanity like
Charlton Heston's character did after catching sight of the half-sunken
Statue of Liberty.)

> Once this is done, we can actually remove the dual-buffer support from
> juju and use packet-per-buffer for everything.

There have been concerns raised whether this can be done with a
comparably low overhead as dual-buffer, which might be relevant in
embedded applications or to people who want to capture many simultaneous
streams on a single box.
-- 
Stefan Richter
-=====-=-=== ==-- =----
http://arcgraph.de/sr/



