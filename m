Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030305001830.A7323@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus>
	 <1046692568.10526.58.camel@insanity.tek.net>
	 <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net>
	 <20030304141059.A6407@morpheus>
	 <1046816608.8609.157.camel@insanity.tek.net>
	 <20030305001830.A7323@morpheus>
Message-Id: <1047399839.10181.204.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 08:25:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-03-05 at 05:18, Dan Maas wrote:

(long reply time I know.. been getting stuck in :)

> > > The amdtp callback will say "hey, here is X new audio samples."
> > > However X cannot be known ahead of time - you can put an upper bound
> > > on X, but any given callback could supply anywhere from 1 to the
> > > maximum number of samples. (this is because the 1394 card operates
> > > asynchronously; we won't know how many packets it has received until
> > > libraw asks it).
> > 
> > This could be a problem.  The jack driver will need to wait until it can
> > take X frames (or a multiple of, afaict) and also transmit X frames at
> > the same time.  It would mean copying the frames out of the buffer when
> > they arrive and waiting until the transmit callback.  (If there's a
> > buffer underrun or overrun, it's a similar situation as a bus reset.)  I
> > assume this could be useful to other clients tho, so it might be an idea
> > to put it in libiec61883.
> 
> Now that I think about it, it should be pretty easy to make X a fixed
> value, or at least a multiple of a fixed value. e.g. you could specify
> a "block size" of N samples. The card would only interrupt on every
> block of packets. Most of the time you'd get exactly N samples, but if
> the interrupt got delayed for some reason you might get 2*N or
> 3*N. How does that sound?

I'm still a bit confused as to what the jack driver's wait call is
waiting for; if it can wait for multiples of X or not.  I don't think it
can, and if it can, I'm sure it'll have to be both X*N frames being
recieved and X*N frames being able to be transmitted.  I'll have to
speak to Those In The Know.

> > I was intending to sit on the amdtp's equivalent of raw1394_get_fd with
> > poll() and then send the engine off to do its stuff.  However, if the
> > amdtp layer makes it such that poll() returning doesn't necessarily mean
> > that there will be a callback in amdtp_loop_iterate, this isn't going to
> > work.  This is why I reckoned it would be a better idea to let the amdtp
> > stuff deal only with packets in themselves (ie, the chunks of memory)
> > rather than actually dealing with the raw1394 layer.
> 
> In general you would not be able to rely on poll() to indicate whether
> packets are pending or not. poll() only tells you whether any events
> are pending or not, and raw1394 handles many kinds of events other
> than isochronous packets. Also, poll() might return for other reasons
> (e.g. a UNIX signal was received).

What I've got going now is a number of playback handles (one for each
iso xmit channel) and one capture handle.  I'm using the patch that I
sent a couple of days ago.  The wait function poll()s all the handles'
file descriptors and then calls raw1394_loop_begin.  If the event was a
transmit event, it removes the handle from the poll's pfds and waits for
the rest.  If it wasn't a transmit event, it just calls
raw1394_loop_complete.  When all of the transmit handles are waiting for
packets (and the capture handle has recieved all of its packets) the
wait function returns.  The engine then goes off and does some stuff (no
idea what) and comes back to call the driver's process function.  This
then calls raw1394_loop_complete on all of the transmit handles which
calls the xmit callback.

Unfortunately, it doesn't seem to be working as planned:

IEC61883: buffer overrun on playback handle 0; frames left: 511
IEC61883: buffer overrun on playback handle 0; frames left: 648
IEC61883: buffer overrun on playback handle 0; frames left: 989
IEC61883: buffer overrun on playback handle 0; frames left: 511

I was under the impression that the xmit callback would only get called
if it could buffer up to buf_packets packets (where buf_packets is the
argument to raw1394_iso_xmit_init.)  Obviously, this isn't the case, but
it's what needs to be the case and I'm not sure how to make it be the
case.

> The "manual streaming" API I envisioned might help out, because it
> lets you decide when to process and queue packets, rather than being
> forced to do so from a callback. (personally I don't like callback
> APIs very much, but I wanted to stay consistent with the rest of
> libraw, which is mostly callback-based).

The callback API fits with the jack way of doing things, so I'd much
rather use that if possible.  I'm not sure if it's possible for the
lower levels to provide the behaviour that jack needs and if it can't it
doesn't really matter what the upper levels do as it's going to mean
buffering and another context switch and all manner of horribleness. 
I'll have a look at the OHCI specs and see if what I want is even
possible :)

> When iec61883 gets up and running I'll have to take a look at the Jack
> code. I am suspicious of relying on poll() as a deterministic event
> delivery mechanism (which it's not), so I'd like to see what's going
> on.
> 
> One idea I just had was to use SIGIO rather than poll() - raw1394
> doesn't use SIGIO for anything right now; we could dedicate SIGIO for
> delivering isochronous status indications, if that would help.

*shudder* I don't like the sound of that :)


> You asked about code for packetizing the AMDTP audio samples. The
> amdtp.o kernel module includes this already - you can find it in our
> ieee1394 SVN repository (it might be in Linus' main kernel already
> also). The code from amdtp.o will form the core of libiec61883's AMDTP
> support.

Aye, I've been having a look at that.  Still a bit lost tho :)

Bob

-- 
Bob Ham <rah@bash.sh>




