From: Ben Collins <bcollins@debian.org>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
Message-ID: <20021020170611.GG696@phunnypharm.org>
References: <E1839rI-0003q9-00@zachery.phunnypharm.org> <m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk> <20021020160401.GF696@phunnypharm.org> <m3fzv1hyns.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m3fzv1hyns.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 10:07:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 20, 2002 at 06:18:15PM +0200, Kristian Hogsberg wrote:
> Ben Collins <bcollins@debian.org> writes:
> 
> > > Nice job, it's good to see some cleanup going on.  It doesn't compile
> > > though:
> > > 
> > > +	static quadlet_t data = ntohl(SBP2_AGENT_RESET_DATA)
> > > 
> > > ... missing semicolon.  Why is it static btw?  We only need this
> > > variable when sending resets, no need to have the mem allocated all
> > > the time.  Also, I think we should use cpu_to_be32() instead of
> > > ntohl() - ntohl() is ethernet specific, even though it does the same.
> > 
> > Good point. The reason I had it static is so it only had to be assigned
> > once. I wish there was a way to send a virtual pointer.
> > 
> > > Further cleanup suggestions:
> > > 
> > >  - kill off the sbp2_max_outstanding_cmds module option entirely, now
> > >    the pool is gone.
> > 
> > What we should set can_queue to now then? I've set it to the default of
> > 1, aswell as commands per lun. Seems to be what the usb driver does
> > aswell.
> 
> It a boolean variable - it says wether or not the driver can queue
> commands.  Dunno why sbp2.c initialized it to the value of
> sbp2_max_outstanding_cmds...

I don't think that's true. Some places in the scsi subsystem check
whether the value is greater than the outstanding commands for the host.
So it seems that values other than 1 or 0 do have affect. Also, other
real scsi drivers set it to things like 32, 24, 16, etc.

> > >  - alloc_hpsb_packet() and free_hpsb_packet() should be
> > >    hpsb_alloc_packet() and hpsb_free_packet().
> > 
> > That always plucked my nerves too. Moot, though, since my soon to be
> > proposed abstraction will remove every bit of packet allocation/freeing
> > from the drivers, to the lowlevel. Too much duplicated packet cleanup is
> > in the highlevel drivers. They should only be marking when they are done
> > with a transaction (using some sort of transaction handle) and letting
> > the lowlevel do garbage collection.
> 
> The previous scheme provided a fair bit of flexibility though... you
> could allocate a packet as part of a larger struct, and thus avoid
> seperately allocating a packet.

If our lowlevel subsystem does not allocate packets efficiently enough,
then something is wrong with our lowlevel subsystem, don't you think?

I don't want packet allocation optimizations to be in the highlevel
drivers. Speed improvements should be realized throughout the system.

So if we hide packets from the highlevel system, it becomes easier for
the lowlevel to implement it's own packet pool schemes.

Most of the time the things that had to be allocated with a packet was
for cleanup. Sbp2 was a perfect example of this. The only place I know
of (and I don't know dv1394 and amdtp too well) where we need real post
transmission cleanup is raw1394, and I bet that can be cleaned up quite
a bit.

If I could someway have sbp2 say "send the packet, and you clean it up
when it's done", then I could remove that callback from sbp2. Right now,
that's not possible unless you can call hpsb_read()/hpsb_write() which
can't be done from interrupt, which kills most cases.

This brings up a seperate point about being able to have one call to
send a packet. Currently, packets are sent in two ways. Things like
nodemgr can call hpsb_write/hpsb_read, because it runs in process
context always. Things like sbp2 do not. So it does
hpsb_make_writepacket/hpsb_send_packet.

This is a waste for two reason. 1) We have two ways to send a packet so
we have two mechanisms that can break, 2) the most commonly used way
requires the highlevel drivers to do too much work on their own.

I would like to see something like this instead:

	hpsb_write(<normal hpsb_write args>, <queue type>, my_handle_func, mydata);

Queue type would be one of QUEUE_ALWAYS, QUEUE_NEVER or QUEUE_NOCARE
(I'm not stuck on the types, but you get the idea of the functionality).

If QUEUE_ALWAYS, then lowlevel would always queue the packet (IOW, send
it and not wait for it to complete) and schedule it's completion task to
be my_handle_func(mydata).

If QUEUE_NEVER, the lowlevel will always send immediate and not return
till completion. If my_handle_func() is set, then it too will always be
called when the packet is sent.

If QUEUE_NOCARE, then the lowlevel will attempt to send it "now", unless
some state keeps it from doing so. Something like in_interrupt().

Hpsb_read would be similar, but requires a little more thought. For the
write case, the handler would simply be to check for success. I need to
figure out the best way to pass transmission status back to the handler.
Maybe it's prototype should be:

	void *(myhandler) (hpsb_request_t request, void *);

Then it can use the opaque request handle to callback to level for
request status, like:

	hpsb_status_t status = hpsb_get_request_status(req);

	if (status == HPSB_REQ_SUCCESS))
		/* sent correctly */
	else
		/* error */


The main thing is that the highlevel would not have to change how it
works depending on whether the packet is queued or sent immediate. It
would all work the same. Which gives us plenty of room to optimize the
lowlevel.

> > In fact, I'd wager that we can hide the entire packet struct from
> > everything but ieee1394.o, but ohci1394 and pcilynx may prove me wrong
> > on that. At the very least, sbp2, dv1394, eth1394, et al, should not
> > know what a packet is.
> 
> Dont know what your exact plans are, but I think you should retain the
> possibility of providing the data buffer manually... i.e. for eth1394,
> it should be possible to allocate a packet and set the data pointer to
> the contents of the skbuff.  hpsb_alloc_packet shouldn't allocate a
> buffer for the packet data and copy the skbuff there.
> 

Then we can make it a flag in the packet sending. Something like a
"nocopy" flag. The lowlevel could then either copy the data, or reuse
the pointer that the highlevel driver passed it.

Either way, we can still hide it, and reduce the amount of knowledge the
highlevel has to have about the underlying packet.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



