Subject: Re: bandwidth (de-)allocation in driver ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <475841BB.3040201@s5r6.in-berlin.de>
References: <20071206112820.GA15057@ingate.macqel>
	<1196960109.28500.18.camel@pisces.mit.edu>
	<475841BB.3040201@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 14:12:11 -0500
Message-Id: <1196968331.18606.23.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

On Thu, 2007-12-06 at 19:38 +0100, Stefan Richter wrote:
> David Moore wrote:
> > On Thu, 2007-12-06 at 12:28 +0100, Philippe De Muyter wrote:
> >> I would like to know if the Juju driver is aware of the bandwidth allocation
> >> for e.g. dc1394 cameras, so that for processes that for any reason would not
> >> release the bandwidth they allocated, the driver could do that himself,
> >> juste like Linux does for everything else : memory, sockets, file
> >> descriptors etc. are freed when a process dies.
> 
> There is a small difference:  There is nowhere a rule that the same
> process which allocated an isochronous resource is also the one which
> will/ has to de-allocate it.  But it is of course by far the most common
> case and could therefore be supported by a dedicated API.
> 

Yes, I should have been more clear:  We should allow both cases with the
API.  We can just provide a flag for the app to indicate whether
automatic de-allocation should be attempted for this particular
allocation.

> 
> BTW, if iso resource de-allocation is automated (IOW iso resource usage
> is optionally tracked by the kernel), what implications are there for
> iso resource re-allocation?  If re-allocation is left to the process to
> do, what if re-allocation fails?  De-allocation must be prevented then.
> Vice versa, if re-allocation is automatically done by the kernel, what
> if re-allocation fails?  Does the userspace process need to be notified?

Yes, these are good questions.  I think it should definitely do
automatic re-allocation on its own, but I'm not sure what the best way
to handle the failure case is.  I should look at what Mac OS X does.

By the way, on Mac OS X, the way it handles automatic de-allocation is
that if your app dies while still holding a context, the kernel just
generates a bus reset.  We could do the same thing, or we could
explicitly de-allocate when the app shuts down.

-David




