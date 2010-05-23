From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201005232348.o4NNm5kK024726@turbo.physics.adelaide.edu.au>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Mon, 24 May 2010 09:18:05 +0930 (CST)
In-Reply-To: <4BF93F10.5070903@s5r6.in-berlin.de> from "Stefan Richter" at May
	23, 2010 04:43:28 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Stefan Richter wrote:
> Jonathan Woithe wrote:
> (I wrote)
> >> [The big issue with FFADO is that there are still too many variables in
> >> the equation/ too many weak links in the chain ...
> > 
> > This appears to be true, although quite a few of these "weak links" are in
> > fact hardware related issues. :-(
> 
> True, but I was also thinking about badly behaving kernel subsystems,
> e.g. WLAN or graphics drivers.

Oh yes, there are those too.

> > I don't think I've run ffado on anything except these
> > kernels, at least over the last 12-18 months.  True, I compile it as a "low
> > latency desktop", but it's still stock Linux IMHO.
> 
> Oh, good to hear that -rt kernels aren't that hard of a requirement
> anymore.

I suspect for slower CPUs and/or really small buffer sizes (say, 128 or
there abouts) it might be a requirement for some people.  I tend to run with
buffers of 1024 though, so I never see those issues.

> (Another small annoyance which still persists is the need to switch off
> ntpd when running FFADO.  My RTC is so bad that ntpd jumps more than 2
> seconds forward every 15 minutes, causing ffado-backed jackd to die. 
> FFADO ticket 242.)

Is this a ffado-specific thing for you?  I would have thought that jumps of
2 seconds in the time would upset the underlying jack subsystem regardless
of which backend was in place.  I must say though that you seem to have one
really bad RTC.

Out of interest, have you experimented with alternative kernel clock
sources?  I'll follow this up in the ticket since it's OT for this thread.

> > All I'm doing here is questioning whether 2.6.36 is too early
> > for the removal to happen.  IMHO 2.6.37 is probably the earliest it should
> > happen for reasons outlined previously.
> 
> Hard to tell.  I on the other hand am a bit worried that 2.6.37
> (probably to be released in Q1/2011) sets it too far off.

We are a bit hamstrung on this given the time between kernel releases.

> Setting the removal to a point in time (11/2010 or whatever) instead of
> a kernel version would be another option but could make things even more
> difficult to handle.

I think triggering on a date will be too confusing - I agree that aligning
it to a particular kernel release is the way to go.

> At least, the announcement of the removal schedule wouldn't be the
> release of 2.6.35 but that of whichever 2.6.35-rcX or, in fact, my pull
> request before the respective -rcX.

Of course.  But to the majority of people who don't look at rc kernels it'll
appear in 2.6.35.

> 1. FFADO i.e. FireWire audio is not the only usage area of
> FireWire-on-Linux.  For FireWire storage, professional FireWire video,
> and consumer FireWire video, the new stack brings very noticeable and
> important improvements that have been on the wish list for literally
> years already.

For sure - and I'm not saying that juju shouldn't have become the default
stack ages ago since clearly lots of people will benefit.  What this whole
discussion shows is that there really ought to be a way of kicking the
distros into enabling the new stack by default without having to remove the
old stack first in order to force their hand.  In fact, if the new stack is
as good as it sounds for most people I'm rather surprised that the distros
haven't moved on this earlier.  Perhaps their maintainers are just as
confused about the userspace situation as everyone else seems to be.

> 2. Having a generation of distributions which provide both stacks (new
> one per default) would be very nice to get linux1394-to-juju regressions
> diagnosed, debugged, and fixed.  But it is not actually required in many
> of such cases. ...

Sure.  It may be that only certain FFADO users still need the fallback
option.  If this turns out to be needed and ieee1394 has been removed it
will cause pain in the short term for affected FFADO users.

Regards
  jonathan



