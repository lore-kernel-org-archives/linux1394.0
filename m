From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso 2.4 backport / ioctl stuff
Message-ID: <NDBBLGIKBJENLAMOLFHGOENFBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-reply-to: <20030311120226.A5821@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 10:11:16 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

> * Bob Ham (rah@bash.sh) wrote:
> > I'm still a bit confused as to what the jack driver's wait call is
> > waiting for; if it can wait for multiples of X or not.  I don't think it
> > can, and if it can, I'm sure it'll have to be both X*N frames being
> > recieved and X*N frames being able to be transmitted.  I'll have to
> > speak to Those In The Know.
>
> Please do check on this. I think you are saying that Jack wants to run
> all of the input and output buffers in perfect synch, i.e. on every
> call into Jack, it expects to receive precisely N samples and transmit
> precisely N samples.

Jack does assume/require that every period the same number of bytes/samples
are sent or received. It's just the way Jack and it's apps work. I am not
clear at all about how jack uses its 'periods' and 'buffers', but in
discussions offline with Paul Davis I have a pretty clear picture that every
so often Jack moves a known number of bytes between applications, including
sound card drivers.

> It is going to be difficult to achieve those
> tolerances with AMDTP. Unlike a sound card, AMDTP does not play sound
> directly from the DMA buffer. The DMA buffer is merely a staging area
> where samples are packetized and sent out to the receiving device. In
> fact there is no guaranteed relationship between DMA buffer space and
> audio samples (given an open space of N bytes in the DMA buffer, I can
> only tell you *approximately* how many audio samples that represents,
> it cannot be exact due to the AMDTP packetization and throttling
> mechanisms). AMDTP assumes that the device on the other end of the bus
> has its own buffer, to smooth over fluctuations in the data rate
> (perhaps a small one, maybe a few hundred samples, but there
> definitely needs to be a buffer).

I agree there needs to be a buffer, but I don't beleive anythign I've heard
(so far) should hinder Jack data from being sent over the 1394 cable. The
Jack data needs to be view as something similar to MPEG data. MPEG-TS is 184
(can't remember exactly how many) bytes of data. It appears at a known rate
to the MPEG decoders, but that rate has nothing to do with the rate it moves
over the cable. Those data blocks need to be buffered also, before they are
sent, and buffered again upon reception. At a minimum, they have to be
buffered to make sure you get the whole packet, incase there is a bit of one
packet lost. It will be no different for Jack data, which is just
uncompressed audio, placed into a 61883 format.


>
> The cleanest way to get this working, from AMDTP's point of view,
> would be to call Jack to request N samples of audio (where N is not
> necessarily predictable). AMDTP would ideally call Jack like this:
>
> "Give me the next 1024 samples to transmit"
> "Give me the next 1053 samples to transmit"
> "Give me the next  988 samples to transmit"
> ...

I think this will work, but it's likely to cause extra latency, isn't it?
(Assuming N>1)

Assume for simplicities sake, and for arguments sake (making a simple
argument?) ;-) that the audio subsystem is running at the default sample
rate for Jack - 48KHz. 1394 Iso cycles are running at 8KHz, which means that
for each Iso cycle we expect to send something close to 6 bytes of data.
However, Jack is not passing data between applications 1 byte, or even one
sample, at a time, but it's passing something larger. (My understand of
Jack, which could certainly be wrong.) I believe we must:

1) Receive a block from Jack, whatever size it happens to be. (It _IS_ a
known size, and a fixed size, unless Jack is restarted.)

2) Hand that block to AMDTP, or whatever the correct underlying unit is for
sendign this.

3) How it gets sent can be, for now, just magic.

while on the receiving end we:

1) Wait for a block of a know size to arrive

2) AMPTP gives use that block

3) We hand it to the appropriate Jack client that is supposed to receive it.

My question, not being a coder, is what size is that block? Jack latencies
are set by the 'period' and 'buffer' parameters that Jack is given when it
starts. If I run at 44.1KHz, period of 256, and buffers of 2, then I believe
I get a 3mS latency, and I believe this is the quanta that needs to be
delivered over the bus. Jack itself doesn't deal with anything smaller..


>
> And the receiver would look like this:
>
> "Here are the next 1038 samples"
> "Here are the next  935 samples"
> "Here are the next 1026 samples"
> ...
>
> If Jack requires N to be the same all of the time, then you will have
> to introduce an internal buffer between AMDTP and Jack, to smooth over
> the fluctuations in block size. (e.g. if Jack wants exactly 1024
> samples every time, you'll need to buffer any extra samples beyond
> 1024, and make them up later when fewer than 1024 samples arrive).
>
> > What I've got going now is a number of playback handles (one for each
> > iso xmit channel) and one capture handle.
>
> Sounds good, and that is the correct way to do multi-channel operations.

I think this is a great way to get started, but it will fall flat very
quickly in the studio. I already run 100's of audio channels in Jack. We
cannot put a single audio channel on a single Iso channel. More likely we
need a mechanism for connection management that says each PC on the 1394
network transmits on a single Iso channel, and packs it's audio data into
the same channel. On the receiving end we need to pull out the pieces of
audio that go to our applications and ignore the rest.

I thought this was why everyone was using the mLAN word earlier...

>
> > If the event was a transmit event, it removes the handle from the
> > poll's pfds and waits for the rest.  If it wasn't a transmit event,
> > it just calls raw1394_loop_complete.  When all of the transmit
> > handles are waiting for packets (and the capture handle has recieved
> > all of its packets) the wait function returns.
>
> Ouch. That's the problem. As I explained above, you won't be able to
> count on each handle operating in perfect synch... I can understand
> why Jack works this way - when you're dealing with several PCI sound
> cards all on the same computer, it's possible to operate the DMA
> buffers in perfect synch.

Actually, no, the hardware for each sound card is not synched unless the
sound cards us another mechanism, like a Word Clock.

Actually, Jack derives its clock from a single sound card. People have tried
to use multiple sound cards on the same machine but you get clicks and pops
due to the fact that no two sound card's 48KHz clock is _EXACTLY_ the same
frequency. See an emaill I wrote a couple of weeks ago for more info on
that.

> But that is not possible with AMDTP. Any of
> those handles could be ahead or behind by an unknown number of
> samples. (they won't get *too* far out of sync - the average
> transmission rate, over a long period of time, will always equal
> 44.1KHz or 48KHz or whatever your sampling rate is - but if you look
> at a very small window of time, the transmission isn't smooth - each
> callback will ask for N plus or minus some small number samples).

OK, but Jack latencies are on the order of 3mS on my machine, and maybe 26mS
on most machines, since Jack buffers up a number of samples any way. What I
think we're trying to do is take 3mS worth of samples and move that as a
block over the 1394 cable, and reassemble it corrrectly. The individual
packet sizes as you movve it are not improtant to Jack, only that the 3mS
worth of data gets reassembled correctly.

>
> Anyway, I have a feeling it's a lost cause to connect Jack and AMDTP
> without using some kind of internal buffer. The easiest way to do this
> is just memcpy() samples in or out of a buffer when Jack needs them,
> and have the rawiso callbacks copy in or out of the buffer when they
> execute. (you can do this in a single thread). A more efficient but
> also more complex approach would be to use the rawiso DMA buffer
> itself as your "internal buffer." In order to do this you will need
> the ability to queue and de-queue isochronous packets at will, which
> is not currently supported in rawiso but is planned for the future.
>
> > IEC61883: buffer overrun on playback handle 0; frames left: 511
> >
> > I was under the impression that the xmit callback would only get called
> > if it could buffer up to buf_packets packets (where buf_packets is the
> > argument to raw1394_iso_xmit_init.)  Obviously, this isn't the case, but
> > it's what needs to be the case and I'm not sure how to make it be the
> > case.
>
> buf_packets is the *total* number of packets in the DMA buffer. If you
> wait until buf_packets are available then you'll have drained the
> buffer completely, so obviously it will underflow!
>
> The xmit callback will come every irq_interval packets. (irq_interval
> is the last parameter to raw1394_iso_xmit_init()). You can set
> irq_interval anywhere from 1 packet up to half the size of the entire
> buffer (half of buf_packets, which is the default value). Lower values
> will give you less latency, at the cost of increased CPU usage.
>
> Note that irq_interval is a lower bound - you'll never see an xmit
> callback with fewer than irq_interval packets available, but you may
> see a callback with more than irq_interval packets. (this can happen
> if the IRQ handler is delayed for some reason, such as interrupts
> being disabled for too long by the kernel)
>
> > I'll have a look at the OHCI specs and see if what I want is even
> > possible :)
>
> You should also look at IEC 61883 - that is where AMDTP's
> packetization and buffering are specified. I haven't looked at the
> AMDTP spec myself - but it should tell you things like the minimum
> buffer size an AMDTP device should contain, and how tightly the
> samples need to be synched.
>
> Regards,
> Dan
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open!
> Get cracking and register here for some mind boggling fun and
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





