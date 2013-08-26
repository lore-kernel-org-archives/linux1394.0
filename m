Date: Tue, 27 Aug 2013 00:23:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [FFADO-devel] jackd+ffado causes kernel lock ups
Message-ID: <20130827002332.613a4c94@stein>
In-Reply-To: <521B6420.70502@ladisch.de>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
	<20130824111228.1cb13f06@stein>
	<20130825130525.GA10673@marvin.atrad.com.au>
	<521B6420.70502@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ffado-devel@lists.sourceforge.net
Cc: =?UTF-8?B?0JjQu9GM0Y8=?= <ilia_2s@mail.ru>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@just42.net>, Andreas Hehn <ffado@noiseload.de>

On Aug 26 Clemens Ladisch wrote:
> Jonathan Woithe wrote:
> > I have had a chance to look into this.  As far as I can tell the transmit
> > packets are not being over run.  The expected packet size is requested when
> > iso transmit is being set up, and data is not written beyond the expected
> > end point when filling the buffer in the callback.
> 
> In any case, the kernel checks that packet buffers never go outside the
> iso buffer, and that buffer is independent of any other buffers, so if
> FFADO were to do anything weird with its packets, the only possible
> corruption would be in the packets' contents.
> 
> > I'm now wondering whether there is something about the data pattern when a
> > Fireface is in use which is triggering this problem.
> 
> The pattern in the kernel's memory allocations is quite simple: some
> memory (for an entry in the DMA descriptor queue) gets allocated when
> a packet is submitted.  When that packet is actually transmitted on the
> bus, the DMA entry is freed, and a little bit of memory for the
> completion event is allocated.  That event memory gets freed when
> userspace reads the event.
> 
> To exhaust kernel memory, FFADO could either submit too many packets, or
> continue to submit packets even though the DMA context is stopped, or it
> could never read the completion events from the device.

Indeed; I too expect such an issue to be caused by an imbalance between
the application's queuing of new buffers to transmit (or to receive into)
versus the application's reading of buffer completion events.

But FFADO uses libraw1394, and libraw1394 transparently bundles a
read() to consume FW_CDEV_EVENT_ISO_INTERRUPT and an ioctl() to produce
FW_CDEV_IOC_QUEUE_ISO, in lockstep.

Could the 3.4...3.10 kernel habit to split up large
FW_CDEV_EVENT_ISO_INTERRUPT arrays (rather than to drop the overhang of
large FW_CDEV_EVENT_ISO_INTERRUPT arrays) have an effect here?  I somehow
doubt that FFADO's IRQ intervals are that large /and/ that libraw1394's
read--ioctl pair ever queues more than what was completed.

However, to be sure, Jonathan could update his mainline kernel to 3.10.9,
and Ilia and Andreas could watch for a Ubuntu kernel update which
incorporates 3.8.13.7 and update to that one (3.8.0-30.44 doesn't contain
3.8.13.7 yet; I don't know which one will), or install Ubuntu's currently
available 3.8.13.7-raring or 3.10.9-saucy package from the Ubuntu mainline
kernel PPA.

> > Next up (possibly tomorrow) I'll try to understand what precisely triggers
> > the CTR discrepancy message to see if that sheds any light on things.
> 
> This happened before the lockups, and I suspect it's an independent
> problem.
> 
> 
> Regards,
> Clemens

-- 
Stefan Richter
-=====-===-= =--- ==-==
http://arcgraph.de/sr/



