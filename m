From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311120226.A5821@morpheus>
References: <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net> <20030302202712.A2204@morpheus> <1046692568.10526.58.camel@insanity.tek.net> <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net> <20030304141059.A6407@morpheus> <1046816608.8609.157.camel@insanity.tek.net> <20030305001830.A7323@morpheus> <1047399839.10181.204.camel@insanity.tek.net>
Mime-Version: 1.0
In-Reply-To: <1047399839.10181.204.camel@insanity.tek.net>; from rah@bash.sh on Tue, Mar 11, 2003 at 04:23:59PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 09:03:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Bob Ham (rah@bash.sh) wrote:
> I'm still a bit confused as to what the jack driver's wait call is
> waiting for; if it can wait for multiples of X or not.  I don't think it
> can, and if it can, I'm sure it'll have to be both X*N frames being
> recieved and X*N frames being able to be transmitted.  I'll have to
> speak to Those In The Know.

Please do check on this. I think you are saying that Jack wants to run
all of the input and output buffers in perfect synch, i.e. on every
call into Jack, it expects to receive precisely N samples and transmit
precisely N samples. It is going to be difficult to achieve those
tolerances with AMDTP. Unlike a sound card, AMDTP does not play sound
directly from the DMA buffer. The DMA buffer is merely a staging area
where samples are packetized and sent out to the receiving device. In
fact there is no guaranteed relationship between DMA buffer space and
audio samples (given an open space of N bytes in the DMA buffer, I can
only tell you *approximately* how many audio samples that represents,
it cannot be exact due to the AMDTP packetization and throttling
mechanisms). AMDTP assumes that the device on the other end of the bus
has its own buffer, to smooth over fluctuations in the data rate
(perhaps a small one, maybe a few hundred samples, but there
definitely needs to be a buffer).

The cleanest way to get this working, from AMDTP's point of view,
would be to call Jack to request N samples of audio (where N is not
necessarily predictable). AMDTP would ideally call Jack like this:

"Give me the next 1024 samples to transmit"
"Give me the next 1053 samples to transmit"
"Give me the next  988 samples to transmit"
...

And the receiver would look like this:

"Here are the next 1038 samples"
"Here are the next  935 samples"
"Here are the next 1026 samples"
...

If Jack requires N to be the same all of the time, then you will have
to introduce an internal buffer between AMDTP and Jack, to smooth over
the fluctuations in block size. (e.g. if Jack wants exactly 1024
samples every time, you'll need to buffer any extra samples beyond
1024, and make them up later when fewer than 1024 samples arrive).

> What I've got going now is a number of playback handles (one for each
> iso xmit channel) and one capture handle.

Sounds good, and that is the correct way to do multi-channel operations.

> If the event was a transmit event, it removes the handle from the
> poll's pfds and waits for the rest.  If it wasn't a transmit event,
> it just calls raw1394_loop_complete.  When all of the transmit
> handles are waiting for packets (and the capture handle has recieved
> all of its packets) the wait function returns.

Ouch. That's the problem. As I explained above, you won't be able to
count on each handle operating in perfect synch... I can understand
why Jack works this way - when you're dealing with several PCI sound
cards all on the same computer, it's possible to operate the DMA
buffers in perfect synch. But that is not possible with AMDTP. Any of
those handles could be ahead or behind by an unknown number of
samples. (they won't get *too* far out of sync - the average
transmission rate, over a long period of time, will always equal
44.1KHz or 48KHz or whatever your sampling rate is - but if you look
at a very small window of time, the transmission isn't smooth - each
callback will ask for N plus or minus some small number samples).

Anyway, I have a feeling it's a lost cause to connect Jack and AMDTP
without using some kind of internal buffer. The easiest way to do this
is just memcpy() samples in or out of a buffer when Jack needs them,
and have the rawiso callbacks copy in or out of the buffer when they
execute. (you can do this in a single thread). A more efficient but
also more complex approach would be to use the rawiso DMA buffer
itself as your "internal buffer." In order to do this you will need
the ability to queue and de-queue isochronous packets at will, which
is not currently supported in rawiso but is planned for the future.

> IEC61883: buffer overrun on playback handle 0; frames left: 511
> 
> I was under the impression that the xmit callback would only get called
> if it could buffer up to buf_packets packets (where buf_packets is the
> argument to raw1394_iso_xmit_init.)  Obviously, this isn't the case, but
> it's what needs to be the case and I'm not sure how to make it be the
> case.

buf_packets is the *total* number of packets in the DMA buffer. If you
wait until buf_packets are available then you'll have drained the
buffer completely, so obviously it will underflow!

The xmit callback will come every irq_interval packets. (irq_interval
is the last parameter to raw1394_iso_xmit_init()). You can set
irq_interval anywhere from 1 packet up to half the size of the entire
buffer (half of buf_packets, which is the default value). Lower values
will give you less latency, at the cost of increased CPU usage.

Note that irq_interval is a lower bound - you'll never see an xmit
callback with fewer than irq_interval packets available, but you may
see a callback with more than irq_interval packets. (this can happen
if the IRQ handler is delayed for some reason, such as interrupts
being disabled for too long by the kernel)

> I'll have a look at the OHCI specs and see if what I want is even
> possible :)

You should also look at IEC 61883 - that is where AMDTP's
packetization and buffering are specified. I haven't looked at the
AMDTP spec myself - but it should tell you things like the minimum
buffer size an AMDTP device should contain, and how tightly the
samples need to be synched.

Regards,
Dan



