Message-ID: <47656CAA.4020804@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 19:21:30 +0100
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
> On Sun, 2007-12-16 at 14:07 +0100, Stefan Richter wrote:
>> And in case anyone wonders:  Of the 5 controllers which I currently have
>> in active duty (3 different OHCI 1.0 ones, 1 TI OHCI 1.1, 1 VIA OHCI
>> 1.1), there is still only the TI controller working with coriander.
> 
> I think I know what the problems are here.  For your non-working OHCI
> 1.1 controller, could you comment out this line near line 69 of
> dc1394/juju/capture.c and see if it makes it work:
> 
>     f->packets[0].control |= FW_CDEV_ISO_SKIP;

Yes, this makes coriander work with VT6307/OHCI-1.1 and, according to a
quick test, doesn't affect the already working TSB82AA2.
-- 
Stefan Richter
-=====-=-=== ==-- =----
http://arcgraph.de/sr/



