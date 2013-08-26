Date: Tue, 27 Aug 2013 09:15:28 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: [FFADO-devel] jackd+ffado causes kernel lock ups
Message-ID: <20130826234528.GD13779@marvin.atrad.com.au>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
	<20130824111228.1cb13f06@stein>
	<20130825130525.GA10673@marvin.atrad.com.au>
	<521B6420.70502@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <521B6420.70502@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: ffado-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, jwoithe@just42.net

On Mon, Aug 26, 2013 at 04:20:16PM +0200, Clemens Ladisch wrote:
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

If FFADO were to overrun the end of the buffers though I expect it could
stomp on other memory used either by itself or libraw1394.  It shouldn't
affect the kernel directly, but if libraw1394 goes off the rails because of
this the kernel could be told incorrect things.

Having said that, my latest checks indicate that we're not writing beyond
the end of the buffer, so that's unlikely to be an issue.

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

We only ever submit one packet per iso cycle so I don't think we could end
up submitting too many (unless libraw1394 is calling us too often for some
other reason).

What sort of things would cause the DMA context to stop within the kernel
driver without such a request from libraw1394/ffado?  Is it possible that
the DMA context could stop but libraw1394 continue to request tx packets via
callback?

When libraw1394 is involved, what is responsible for reading the completion
events?  I think it's libraw1394 itself.  If ffado gets hung up and somehow
fails to give libraw1394 a chance to read these I guess there's a potential
mechanism there, but it seems unlikely.

> > Next up (possibly tomorrow) I'll try to understand what precisely triggers
> > the CTR discrepancy message to see if that sheds any light on things.
> 
> This happened before the lockups, and I suspect it's an independent
> problem.

Yes, could be.  However, I note that when the CTR discrepancy error is not
seen then everything works just fine.  For example, FFADO r2375 last night
worked perfectly for me and there was no sign of the CTR error.  Switching
back to r2383 and the CTR error - and freeze - returned.  There is clearly
something in the last few FFADO commits which is not right and is causing
the kernel some distress.  Whether the CTR messages are illustrative of the
fundamental problem or are just collateral damage remains to be seen.

Regards
  jonathan



