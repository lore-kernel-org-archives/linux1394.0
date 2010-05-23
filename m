From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201005231157.o4NBvdtc023416@mercury.physics.adelaide.edu.au>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Sun, 23 May 2010 21:27:39 +0930 (CST)
In-Reply-To: <4BF7DE66.7000702@s5r6.in-berlin.de> from "Stefan Richter" at May
	22, 2010 03:38:46 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

> [The big issue with FFADO is that there are still too many variables in
> the equation/ too many weak links in the chain of which each one can
> destroy reliability, and it is often hard or impossible to tell which
> one it was.

This appears to be true, although quite a few of these "weak links" are in
fact hardware related issues. :-(

> Last time I checked, FFADO was unusable on a stock Linux

<shrug> I guess it depends what is meant by "stock Linux".  To me this means
lernel.org tarballs.  I don't think I've run ffado on anything except these
kernels, at least over the last 12-18 months.  True, I compile it as a "low
latency desktop", but it's still stock Linux IMHO.

> > In addition, recent posts on the ffado website basically say that the new
> > stack still doesn't work with ffado (or at the very least gives an ambigious
> > answer for new users):
> > 
> >   Is ffado running with the new firewire stack?
> > 
> >   The answer is kind of yes. ... The other answer is still no.
> 
> Actually, an announcement of a concrete removal schedule is among else
> meant to help reduce confusion of that sort.

For sure.  I guess my point is that to me 2.6.36 seems just a touch early
given the issues which still seem to be floating around.  Doing the
removal in 2.6.36 means the feature removal notice only appears in one
release (2.6.35).  I would have thought that targetting 2.6.37 for the
removal and having the removal notice appear with 2.6.35 would be a better
option.

> If your distributor ships libraw1394 v2.0.[0-4], then kindly ask him to
> update to v2.0.5.  This is an update that can be pushed out as a bug fix
> at any time during the lifetime of a supported distro version, without
> the need to rebuild any dependent packages.

It's not my distributor that I have in mind here, which doesn't give me (or
anyone else on the FFADO team) much leverage to force the issue.

> > Now arguably this isn't a major issue
> > - if you have the knowledge and need to upgrade the kernel a userspace
> > library upgrade shouldn't be an issue.  But it still makes me a little
> > uncomfortable - I can see numeous support issues cropping up as a result of
> > this if the removal is done as soon as 2.6.36.
> 
> If a user receives kernel 2.6.36 (Q4/2010) from his distributor, isn't
> there some hope that this distribution also contains libraw1394 v2.0.5
> (Q4/20009) or later?  If not, see above; file a bug with the distributor.

Yes, in an ideal world that would be done.  But unfortunately I don't have
the time to file and track such bugs in distributions I don't even run. 
Heck, over the past few months I've had little time just for FFADO
base-level work.  This could certainly be pushed by us onto actual users,
but telling a prospective first-time user that their first task is to file a
bug against their distro might well be a touch intimidating.  There's
obviously no clear solution to this.

> So how do we get such a generation of distributions?  Clearly only if we
> very clearly communicate that the ieee1394 stack is going to be removed
> _at a defined point in time_, and that now is the time to ship the
> firewire stack as the default.

No arguments with me on this one.  Obviously for this to occur we need to
work out which kernel the next round of distros will be based on and make
sure the old stack isn't removed before then.

> Also remember that among the goals of this rewrite of Linux' IEEE 1394
> subsystem is to get to a more robust stack, including more robust
> FireWire audio.  To proceed at this path, the new stack must become the
> default in distributions _now_, with the old one installed as a fallback
> for 1:1 comparisons (or disabled if a distributor dislikes a dual stack
> installation).

Again, I don't object to any of this - in fact I agree that the new stack
should become the default now (so long as libraw1394 is upgraded
accordingly).  It's just the proposed timing of the removal of the old stack
that I'm questioning.

> >> Is there any big TODO that should be resolved before removal of the old
> >> stack?  I don't think so.
> > 
> > The situation of FFADO's behaviour needs to be unambiguously determined and
> > any issues which are identified need to be addressed.  Admittedly this isn't
> > directly related to the kernel driver itself, but while there is
> > demonstrated need for the old stack to remain in order to support an
> > important part of userspace infrastructure I don't think its removal should
> > be scheduled.
> 
> Again, IMO we need a target removal date (or, as proposed, a target
> release) in order to get there.

Indeed we do.  All I'm doing here is questioning whether 2.6.36 is too early
for the removal to happen.  IMHO 2.6.37 is probably the earliest it should
happen for reasons outlined previously.

> Note that if something really serious happens in the meantime, nobody
> would prevent us from letting the removal slip past the planned time.

For sure - but we ought to set a realistic time frame from the outset.

> >> PS:  It is too late to remove it in 2.6.35 already, as 2.6.35's merge
> >> window is already open since last weekend.
> > 
> > For the reasons stated above I think 2.6.35 would have been *way* too early,
> > especially since there's been no formal warning about it.
> 
> (Sure, the removal cannot be done without a prior announced schedule
> with suitable lead time.)

So given this is 2.6.36 too early for the removal to take place?  I think it
is.  If we can get the removal schedule into 2.6.35 then 2.6.37 is probably
a realistic starting point as to when the removal can be targetted.

Regards
  jonathan



