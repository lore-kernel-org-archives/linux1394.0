From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030305001830.A7323@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se> <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net> <20030302202712.A2204@morpheus> <1046692568.10526.58.camel@insanity.tek.net> <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net> <20030304141059.A6407@morpheus> <1046816608.8609.157.camel@insanity.tek.net>
Mime-Version: 1.0
In-Reply-To: <1046816608.8609.157.camel@insanity.tek.net>; from rah@bash.sh on Tue, Mar 04, 2003 at 10:23:29PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 21:19:29 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Bob Ham (rah@bash.sh) wrote:
> I've been thinking about how to deal with this.  Generally with jack,
> which aims to provide a highly reliable RT environment, when something
> like this happens it means the whole system has failed.  With the jack
> driver, it'll probably mean shutting down jackd.  With the iec61883
> stuff acting as a normal jack client (which I'm also going to do) it
> would probably mean dropping it from jack's processing graph. 

OK, that's reasonable. Most of my current 61883 tools treat bus resets
and buffer underflows as error conditions too. Some applications need
to be able to recover smoothly, which is one of our goals for
libiec61883. But it's perfectly acceptable to shut down the connection
and start back up again. (note that a bus reset will almost always
cause buffer underflow and/or dropped packets, so it's never a good
idea to plug or unplug equipment during a critical transmission :)

> As for whether or not to have libiec61883 deal with the threads, I'd
> much rather that wasn't the case.  Having the housekeeping check
> function sounds like a better idea, with another function to do the
> actual housekeeping that can get called from elsewhere.

Sounds good. I'd definitely prefer to avoid multiple threads/processes
if possible.

> > The amdtp callback will say "hey, here is X new audio samples."
> > However X cannot be known ahead of time - you can put an upper bound
> > on X, but any given callback could supply anywhere from 1 to the
> > maximum number of samples. (this is because the 1394 card operates
> > asynchronously; we won't know how many packets it has received until
> > libraw asks it).
> 
> This could be a problem.  The jack driver will need to wait until it can
> take X frames (or a multiple of, afaict) and also transmit X frames at
> the same time.  It would mean copying the frames out of the buffer when
> they arrive and waiting until the transmit callback.  (If there's a
> buffer underrun or overrun, it's a similar situation as a bus reset.)  I
> assume this could be useful to other clients tho, so it might be an idea
> to put it in libiec61883.

Now that I think about it, it should be pretty easy to make X a fixed
value, or at least a multiple of a fixed value. e.g. you could specify
a "block size" of N samples. The card would only interrupt on every
block of packets. Most of the time you'd get exactly N samples, but if
the interrupt got delayed for some reason you might get 2*N or
3*N. How does that sound?

> I was intending to sit on the amdtp's equivalent of raw1394_get_fd with
> poll() and then send the engine off to do its stuff.  However, if the
> amdtp layer makes it such that poll() returning doesn't necessarily mean
> that there will be a callback in amdtp_loop_iterate, this isn't going to
> work.  This is why I reckoned it would be a better idea to let the amdtp
> stuff deal only with packets in themselves (ie, the chunks of memory)
> rather than actually dealing with the raw1394 layer.

In general you would not be able to rely on poll() to indicate whether
packets are pending or not. poll() only tells you whether any events
are pending or not, and raw1394 handles many kinds of events other
than isochronous packets. Also, poll() might return for other reasons
(e.g. a UNIX signal was received).

The "manual streaming" API I envisioned might help out, because it
lets you decide when to process and queue packets, rather than being
forced to do so from a callback. (personally I don't like callback
APIs very much, but I wanted to stay consistent with the rest of
libraw, which is mostly callback-based).

When iec61883 gets up and running I'll have to take a look at the Jack
code. I am suspicious of relying on poll() as a deterministic event
delivery mechanism (which it's not), so I'd like to see what's going
on.

One idea I just had was to use SIGIO rather than poll() - raw1394
doesn't use SIGIO for anything right now; we could dedicate SIGIO for
delivering isochronous status indications, if that would help.

On the other hand, remember that there isn't a one-to-one mapping
between raw1394 events and amdtp events. e.g. if the block size is 256
samples, we might get one packet with 127 samples and one packet with
129 samples, which would be two raw1394 callbacks, but only one amdtp
callback.

You asked about code for packetizing the AMDTP audio samples. The
amdtp.o kernel module includes this already - you can find it in our
ieee1394 SVN repository (it might be in Linus' main kernel already
also). The code from amdtp.o will form the core of libiec61883's AMDTP
support. However, keep in mind that libiec61883 will need to do
housekeeping work above and beyond basic
packetization... Specifically, IEC 61883 requires that transmitters
and receivers communicate with an isochronous resource manager - one
of the 1394 bus nodes - to set up a channel for transmission. Also,
libiec61883 will include code to advertise AMDTP support in the PC's
1394 ConfigROM (which is essentially a database of 1394 capabilities
that other nodes can query via the bus). We are planning to implement
channel allocation and ConfigROM support in a background
daemon. libiec61883 will transparently communicate with this daemon
(over a UNIX socket) behind the scenes when you call
iec61883_amdtp_xmit_init().

Regards,
Dan



