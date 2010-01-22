Message-ID: <4B5976DF.4020301@ladisch.de>
Date: Fri, 22 Jan 2010 10:58:55 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de>
In-Reply-To: <4B595BEB.7000700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> One other thing:  ohci->bus_seconds is incremented every 64 seconds, but
> prepended to cycle_time which contains 7 bits of cycleSeconds.  Don't we
> have one bit duplicated here?

irq_handler() does:
	if (event & OHCI1394_cycle64Seconds) {
		cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
		if ((cycle_time & 0x80000000) == 0)
			atomic_inc(&ohci->bus_seconds);
	}

A better name would be bus_128_seconds.


Best regards,
Clemens



