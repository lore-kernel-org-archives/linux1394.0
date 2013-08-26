Message-ID: <521B6420.70502@ladisch.de>
Date: Mon, 26 Aug 2013 16:20:16 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] jackd+ffado causes kernel lock ups
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
	<20130824111228.1cb13f06@stein>
	<20130825130525.GA10673@marvin.atrad.com.au>
In-Reply-To: <20130825130525.GA10673@marvin.atrad.com.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@just42.net>
Cc: ffado-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> I have had a chance to look into this.  As far as I can tell the transmit
> packets are not being over run.  The expected packet size is requested when
> iso transmit is being set up, and data is not written beyond the expected
> end point when filling the buffer in the callback.

In any case, the kernel checks that packet buffers never go outside the
iso buffer, and that buffer is independent of any other buffers, so if
FFADO were to do anything weird with its packets, the only possible
corruption would be in the packets' contents.

> I'm now wondering whether there is something about the data pattern when a
> Fireface is in use which is triggering this problem.

The pattern in the kernel's memory allocations is quite simple: some
memory (for an entry in the DMA descriptor queue) gets allocated when
a packet is submitted.  When that packet is actually transmitted on the
bus, the DMA entry is freed, and a little bit of memory for the
completion event is allocated.  That event memory gets freed when
userspace reads the event.

To exhaust kernel memory, FFADO could either submit too many packets, or
continue to submit packets even though the DMA context is stopped, or it
could never read the completion events from the device.

> Next up (possibly tomorrow) I'll try to understand what precisely triggers
> the CTR discrepancy message to see if that sheds any light on things.

This happened before the lockups, and I suspect it's an independent
problem.


Regards,
Clemens



