From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200712062233.lB6MX8of026683@turbo.physics.adelaide.edu.au>
Subject: Re: bandwidth (de-)allocation in driver ?
Date: Fri, 7 Dec 2007 09:03:08 +1030 (CST)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@MIT.EDU
Cc: linux1394-devel@lists.sourceforge.net, phdm@localhost, Jonathan Woithe <jwoithe@localhost>

> > I would like to know if the Juju driver is aware of the bandwidth allocation
> > for e.g. dc1394 cameras, so that for processes that for any reason would not
> > release the bandwidth they allocated, the driver could do that himself,
> > juste like Linux does for everything else : memory, sockets, file
> > descriptors etc. are freed when a process dies.
> > 
> > If not, would that be doable or is there any reason preventing that ?
> 
> At present, the Juju driver does no bandwidth allocation at all.  Nobody
> has gotten around to adding that feature yet.
> 
> However, when it gets added, the plan is to do it exactly the way you
> describe, so that it can be freed automatically if there is a failure.
> I'm not sure who's todo list the feature is on, but I may end up doing
> it at some point if I have some free time.

If bandwidth allocation is handled like this then I would suggest that iso
channel allocation should also be tracked by the kernel - for similar
reasons.  In FFADO we currently keep track of allocations ourselves.  While
things are good if the application exits cleanly (allowing the cleanup
handlers to deal with deallocations), a crash leaves the allocations in
place until the next bus reset.  It would be nice if (at least in the case
of an application crash) the kernel could handle these deallocations
itself in some way just as it does for other system resources - even if
that "some way" was to generate a bus reset (which of course resets all
allocations and forces running applications to re-apply).

Regards
  jonathan



