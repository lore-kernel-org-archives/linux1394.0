Subject: Re: Additional issues with libraw1394 & juju
From: Peter Hurley <phurley@charter.net>
In-Reply-To: <4BD0A277.9050707@s5r6.in-berlin.de>
References: <1271959569.3190.377.camel@thor>
	<4BD0A277.9050707@s5r6.in-berlin.de>
Date: Thu, 22 Apr 2010 17:39:55 -0400
Message-ID: <1271972395.3190.741.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Could you give Clemens' recent patch a try?
> http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commitdiff;h=7906054f0d597246178b3154adca76de29913aa5

I intend to.

> > I'd propose at least 4x that number.
> 
> With Clemens' patch, the only remaining way to get more tlabels is to
> manage the bitmap of free/used tlabels per node (like the old ieee1394
> driver does) rather than per bus.  This wouldn't help you though if you
> see tlabel exhaustion already in traffic between only two nodes.

I forgot the labels are in the header which limits the # of bits
available for tlabel values.

> > Third:	When the kernel driver "rediscovers" a device (see trace log
> > below), it doesn't reset the transaction label mask. Unfortunately, a
> > user-mode client has no way of knowing this sequence has taken place.
> > So, for example, if the client continues to re-transact after an
> > RCODE_SEND_ERROR, the flush timer will continually get pushed up which
> > stalemates the client (no transaction will ever be possible until the
> > client gives up).
> 
> IIRC, the flush timer update issue has been pointed out as a
> theoretically possible one a while ago.  Until now it wasn't reported to
> show up in real world usage.
> 
> (Could be that there was a posting from somebody who had difficulties
> sending lots of requests in non-blocking fashion but didn't trace it
> down to a tlabel recycling related problem.)
> 
> I don't see any connection to device rediscovery though.
> 
> > I'm not sure what the fix is here: should the flush
> > timer reset happen *after* determining if a transaction label is
> > available (in core-transaction.c/fw_send_request()) or should the label
> > mask be cleared (in core-device.c/lookup_existing_device())?
> 
> Definitely not the latter.  Transaction layer and node management layer
> are not at all connected like that.

My understanding of the overall juju architecture is limited. I assumed
that transactions would be aborted for deleted nodes, and remote replies
to dead nodes would be ignored. My intention is to first instrument the
driver and confirm that tlabel exhaustion is the source of these
troubles (and try to more fully understand why tlabel exhaustion is
happening during bus resets). Then, I will try Clemens' patch.

> This seems very much to be an issue that is local to
> core-transaction.c's flush timer handling.
> 
> [...]
> > Fourth and last: ....
> 
> AFAICT this is just one of the possible symptoms that follow from
> problem #3, not a separate bug.

That's my hope.




