Subject: Re: [Linux1394-cvslog] rev 623 - trunk
References: <E1839rI-0003q9-00@zachery.phunnypharm.org>
	<m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk>
	<20021020160401.GF696@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021020160401.GF696@phunnypharm.org>
Message-ID: <m3fzv1hyns.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 09:19:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

> > Nice job, it's good to see some cleanup going on.  It doesn't compile
> > though:
> > 
> > +	static quadlet_t data = ntohl(SBP2_AGENT_RESET_DATA)
> > 
> > ... missing semicolon.  Why is it static btw?  We only need this
> > variable when sending resets, no need to have the mem allocated all
> > the time.  Also, I think we should use cpu_to_be32() instead of
> > ntohl() - ntohl() is ethernet specific, even though it does the same.
> 
> Good point. The reason I had it static is so it only had to be assigned
> once. I wish there was a way to send a virtual pointer.
> 
> > Further cleanup suggestions:
> > 
> >  - kill off the sbp2_max_outstanding_cmds module option entirely, now
> >    the pool is gone.
> 
> What we should set can_queue to now then? I've set it to the default of
> 1, aswell as commands per lun. Seems to be what the usb driver does
> aswell.

It a boolean variable - it says wether or not the driver can queue
commands.  Dunno why sbp2.c initialized it to the value of
sbp2_max_outstanding_cmds...

> Can anyone think of a better default?
> 
> >  - alloc_hpsb_packet() and free_hpsb_packet() should be
> >    hpsb_alloc_packet() and hpsb_free_packet().
> 
> That always plucked my nerves too. Moot, though, since my soon to be
> proposed abstraction will remove every bit of packet allocation/freeing
> from the drivers, to the lowlevel. Too much duplicated packet cleanup is
> in the highlevel drivers. They should only be marking when they are done
> with a transaction (using some sort of transaction handle) and letting
> the lowlevel do garbage collection.

The previous scheme provided a fair bit of flexibility though... you
could allocate a packet as part of a larger struct, and thus avoid
seperately allocating a packet.

> In fact, I'd wager that we can hide the entire packet struct from
> everything but ieee1394.o, but ohci1394 and pcilynx may prove me wrong
> on that. At the very least, sbp2, dv1394, eth1394, et al, should not
> know what a packet is.

Dont know what your exact plans are, but I think you should retain the
possibility of providing the data buffer manually... i.e. for eth1394,
it should be possible to allocate a packet and set the data pointer to
the contents of the skbuff.  hpsb_alloc_packet shouldn't allocate a
buffer for the packet data and copy the skbuff there.

Kristian




