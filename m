Subject: Re: [Linux1394-cvslog] rev 623 - trunk
References: <20021020170611.GG696@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021020170611.GG696@phunnypharm.org>
Message-ID: <m3smyzwwsl.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:03:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

> On Sun, Oct 20, 2002 at 06:18:15PM +0200, Kristian Hogsberg wrote:

[...]

> > > What we should set can_queue to now then? I've set it to the default of
> > > 1, aswell as commands per lun. Seems to be what the usb driver does
> > > aswell.
> > 
> > It a boolean variable - it says wether or not the driver can queue
> > commands.  Dunno why sbp2.c initialized it to the value of
> > sbp2_max_outstanding_cmds...
> 
> I don't think that's true. Some places in the scsi subsystem check
> whether the value is greater than the outstanding commands for the host.
> So it seems that values other than 1 or 0 do have affect. Also, other
> real scsi drivers set it to things like 32, 24, 16, etc.

You're probably right... the comment in hosts.h says

  This determines if we will use a non-interrupt driven or an
  interrupt driven scheme, It is set to the maximum number of
  simultaneous commands a given host adapter will accept.

but the *core* scsi stack only accesses this field as boolean
field... I dunno, I think I'll give up trying to understand the scsi
stack.

[...]

> > The previous scheme provided a fair bit of flexibility though... you
> > could allocate a packet as part of a larger struct, and thus avoid
> > seperately allocating a packet.
> 
> If our lowlevel subsystem does not allocate packets efficiently enough,
> then something is wrong with our lowlevel subsystem, don't you think?
> 
> I don't want packet allocation optimizations to be in the highlevel
> drivers. Speed improvements should be realized throughout the system.

I wasn't worried about speed issues, it was more a matter of having
fewer possible failures... if you have to allocate a request you could
either do:

        request = kmalloc(sizeof *request, GFP_KERNEL);
        if (request == NULL)
                return NULL;
        hpsb_packet_init(&request->packet);
        [rest of initialization]

where the packet is embedded in the request struct and
hpsb_packet_init() can't fail, or

        request = kmalloc(sizeof *request, GFP_KERNEL);
        if (request == NULL)
                return NULL;
        request->packet = hpsb_packet_alloc(20);
        if (request->packet == NULL) {
                kfree(request);
                return NULL;
        }
        [rest of initialization]

I think the first case is simpler to work with - fewer error paths,
less stuff to remember to clean up.

> So if we hide packets from the highlevel system, it becomes easier for
> the lowlevel to implement it's own packet pool schemes.
> 
> Most of the time the things that had to be allocated with a packet was
> for cleanup. Sbp2 was a perfect example of this. The only place I know
> of (and I don't know dv1394 and amdtp too well) where we need real post
> transmission cleanup is raw1394, and I bet that can be cleaned up quite
> a bit.

As Dan already mentioned, none of the ohci streaming drivers use the
subsystem packets at all, so that wont be a problem.

> If I could someway have sbp2 say "send the packet, and you clean it up
> when it's done", then I could remove that callback from sbp2. Right now,
> that's not possible unless you can call hpsb_read()/hpsb_write() which
> can't be done from interrupt, which kills most cases.
> 
> This brings up a seperate point about being able to have one call to
> send a packet. Currently, packets are sent in two ways. Things like
> nodemgr can call hpsb_write/hpsb_read, because it runs in process
> context always. Things like sbp2 do not. So it does
> hpsb_make_writepacket/hpsb_send_packet.
> 
> This is a waste for two reason. 1) We have two ways to send a packet so
> we have two mechanisms that can break, 2) the most commonly used way
> requires the highlevel drivers to do too much work on their own.

[...]

I think it's worse trying to fit to different methods of doing IO into
one multi-argument function.  You have blocking IO (like hpsb_read())
which should be used in process context and you have asynchronous IO
with a callback, which could be used in interrupts or the like.
Having a function where half the arguments are unused if you're doing
blocking IO and the other half if you're doing asynchronous IO is
confusing.

Furthermore, it's not two different mechanisms that can break: you
have asynchronous io as the fundamental mechanisms and blocking is
implemented on top of that using a struct completion.  I think an
interface with hpsb_start_read() (asynchronous, args such as callback
etc.)  and hpsb_read() (blocking, implemented using hpsb_start_read())
is quite acceptable.

> I would like to see something like this instead:
> 
> 	hpsb_write(<normal hpsb_write args>, <queue type>, my_handle_func, mydata);
> 
> Queue type would be one of QUEUE_ALWAYS, QUEUE_NEVER or QUEUE_NOCARE
> (I'm not stuck on the types, but you get the idea of the functionality).
> 
> If QUEUE_ALWAYS, then lowlevel would always queue the packet (IOW, send
> it and not wait for it to complete) and schedule it's completion task to
> be my_handle_func(mydata).
> 
> If QUEUE_NEVER, the lowlevel will always send immediate and not return
> till completion. If my_handle_func() is set, then it too will always be
> called when the packet is sent.
> 
> If QUEUE_NOCARE, then the lowlevel will attempt to send it "now", unless
> some state keeps it from doing so. Something like in_interrupt().

What's the purpose of QUEUE_NOCARE?  Couldn't you use QUEUE_ALWAYS in
interrupts?

[...]

> > Dont know what your exact plans are, but I think you should retain the
> > possibility of providing the data buffer manually... i.e. for eth1394,
> > it should be possible to allocate a packet and set the data pointer to
> > the contents of the skbuff.  hpsb_alloc_packet shouldn't allocate a
> > buffer for the packet data and copy the skbuff there.
> 
> Then we can make it a flag in the packet sending. Something like a
> "nocopy" flag. The lowlevel could then either copy the data, or reuse
> the pointer that the highlevel driver passed it.
> 
> Either way, we can still hide it, and reduce the amount of knowledge the
> highlevel has to have about the underlying packet.

It already works as described, no need to introduce flags:
packet->header points to the packet header and packet->data points to
the data.  The ohci driver sets up a streaming dma mapping for the
data and sends it without copying anything.  If a lowlevel driver does
not support scather-gather dma, it can concatenate the header and
payload before sending.

Kristian




