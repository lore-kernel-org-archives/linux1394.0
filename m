Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030304141059.A6407@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus>
	 <1046692568.10526.58.camel@insanity.tek.net>
	 <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net>
	 <20030304141059.A6407@morpheus>
Message-Id: <1046816608.8609.157.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 14:24:12 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-04 at 19:10, Dan Maas wrote:
> * Bob Ham (rah@bash.sh) wrote:
> > Just to let you know, in a jack driver's wait function (which will
> > just call amdtp_loop_iterate or whatever,) you can't call malloc, or
> > any other function that may block for a long time
> 
> We can probably handle that. On the basic rawiso code path, there is
> one malloc(), but that can easily be removed.

Excellent.

> However, the amdtp code may periodically need to do a bit of
> housekeeping - e.g. if there has been a 1394 bus reset (which happens
> any time you plug or un-plug a piece of equipment), amdtp will need to
> communicate with other nodes on the 1394 bus to re-establish its
> isochronous channel allocation. (definitely requiring blocking read(),
> write(), and possibly socket communication with a background daemon).
>
> With your concern in mind, I could try to separate the common path
> from everything else... e.g. I could have a function that tells you
> whether or not the "housekeeping" work is needed - 99.9% of the time
> it would return "false" and you can use the malloc-free code path. But
> 0.1% of the time amdtp will have to do some non-realtime work.
> 
> Alternatively we could split the common path from the housekeeping
> into separate threads or processes, but that would complicate
> libiec61883 quite a bit.

I've been thinking about how to deal with this.  Generally with jack,
which aims to provide a highly reliable RT environment, when something
like this happens it means the whole system has failed.  With the jack
driver, it'll probably mean shutting down jackd.  With the iec61883
stuff acting as a normal jack client (which I'm also going to do) it
would probably mean dropping it from jack's processing graph. 
Alternatively, it could just freewheel for a while (producing silence)
and delegate the housekeeping out to a non-RT thread.  I'll have to see
what the jack gurus think about this.

As for whether or not to have libiec61883 deal with the threads, I'd
much rather that wasn't the case.  Having the housekeeping check
function sounds like a better idea, with another function to do the
actual housekeeping that can get called from elsewhere.

> > How do you go about recieving packets?  Ideally for jack, it will be
> > told "hey, please give me the next X samples, and take the X samples
> > that I've got for you," where X is some constant value that has been
> > provided before hand.
> 
> The reception side is similar - you register a callback, and the
> callback will be executed for every isochronous packet that comes in.
> 
> The amdtp callback will say "hey, here is X new audio samples."
> However X cannot be known ahead of time - you can put an upper bound
> on X, but any given callback could supply anywhere from 1 to the
> maximum number of samples. (this is because the 1394 card operates
> asynchronously; we won't know how many packets it has received until
> libraw asks it).

This could be a problem.  The jack driver will need to wait until it can
take X frames (or a multiple of, afaict) and also transmit X frames at
the same time.  It would mean copying the frames out of the buffer when
they arrive and waiting until the transmit callback.  (If there's a
buffer underrun or overrun, it's a similar situation as a bus reset.)  I
assume this could be useful to other clients tho, so it might be an idea
to put it in libiec61883.

And I've just realised that there could be another problem.  The jack
driver has a wait function which needs to wait until the appropriate
number of frames can be sent and recieved.  It then sends the engine off
to tell all the clients in the processing graph to do their stuff.  This
will eventually call the process function of the driver which will call
amdtp_loop_iterate and deal with the frames to be sent and recieved.  I
was intending to sit on the amdtp's equivalent of raw1394_get_fd with
poll() and then send the engine off to do its stuff.  However, if the
amdtp layer makes it such that poll() returning doesn't necessarily mean
that there will be a callback in amdtp_loop_iterate, this isn't going to
work.  This is why I reckoned it would be a better idea to let the amdtp
stuff deal only with packets in themselves (ie, the chunks of memory)
rather than actually dealing with the raw1394 layer.

It's entirely possible to wrap this up in the jack driver and just
provide a lock-free fifo to ferry the data to and from a libiec61883
thread and the jack driver thread.  But that means an extra context
switch, another layer between jack and the hardware, and is generally
not the best way to go IMHO.

I'm not sure how useful the jack approach would be to other clients, so
it might be that it isn't worth the extra hastle in libiec61883.  In
that case, I would probably want to make the jack driver use libraw1394
and deal with iec61883 by itself.  However, if there's already code
around that can deal with getting audio frames in and out of iso packets
(which there would be in libiec61883,) it would be much better for me to
use this than replicate the effort.  Would it be possible to expose the
parts of libiec61883 that do this?  Or perhaps put them in their own
library which both the jack driver and libiec61883 can use?

Bob

-- 
Bob Ham <rah@bash.sh>




