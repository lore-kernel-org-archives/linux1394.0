From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso 2.4 backport / ioctl stuff
Message-ID: <NDBBLGIKBJENLAMOLFHGKEOJBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-reply-to: <20030311180923.C6441@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 15:44:05 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

Bob,
   To add Steve Harris's perspective to Dan's packet picture below, let's
consider the idea that you need to send 48000 samples per second, and that
Jack gives them to you 256 at a time. You could send a mostly even, low band
width stream (I.e. - 5,6,5,5,6,6,5,5) like Dan shows in his example below,
or you could do something like sending (21,0,0,0,22,0,0,0,0). All that
matters is that over time the right number of bytes are sent, and that the
receiver gets them.

   You could even send (256,0,0,0,0,0,0,0,........256,0,0,0,0,0,0,0...) as
Steve suggests.

   The advantage of Dan's proposal over Steve's is that in Dan's you only
allocate bandwidth to cover 6 samples, while in Steve's you have to allocate
enough bandwidth to cover sending 256 samples. If your only sending a single
Iso channel, then Steve's way is just fine. However, if you imagine getting
into many PCs transmitting and receiving, then Dan's way preserves bandwidth
since However, all of these are legal.

   In my mind, none of this need be handled directly by you. I think it
should really have the underlying 61883 handle how it goes across the bus,
and then just let it tell you when the next block of Jack stuff is needed or
has arrived. that would be my preference. I don't know if Dan Mass and Dan
Dennedy can make that happen, but I think it would be preferable in the long
run if it worked that way.

Cheers,
Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Tuesday, March 11, 2003 3:09 PM
> To: Bob Ham
> Cc: Linux 1394 Mailing List
> Subject: Re: rawiso 2.4 backport / ioctl stuff
>
>
> * Bob Ham (rah@bash.sh) wrote:
> > I'm confused by the packet business.  How much data can a packet
> > contain?  I was working on the assumption that a packet would contain
> > either a single frame (one sample for each audio channel going over the
> > iso channel) or a whole period.  Above, you say "If you set up a block
> > size (irq_interval) of 80 cycles, you could send precisely 441 samples
> > on every callback".  I'm assuming you mean we can send 441 packets per
> > callback, with the packets containing a single frame each.  That would
> > make the period size 441, and the size of each packet would be
> > sizeof(sample_t) * number_of_audio_channels_per_frame.  Is this correct,
> > or am I hoping for too much? :)
>
> Isochronous packets will NOT necessarily all contain the same amount
> of data. At 48KHz they will, but only by coincidence - 48000/8000 = 6,
> so each isochronous packet will contain 6 samples of audio per
> channel, so you could use a "frame size" of 6 samples.
>
> But at 44.1KHz, each isochronous packet needs to contain, on average,
> 5.5125 (44100/8000) samples per channel.  Since you must send a whole
> number of samples, the way you achieve this is to send some packets
> with 5 samples and some packets with 6 channels.
>
> e.g. 5, 6, 5, 5, 6, 6, 5, 5, ...
>
> The packet sizes will form a repeating sequence that, over a long
> period of time, averages out to exactly 5.5125 samples per packet. The
> minimum length of this sequence is 80 packets (containing a total of
> 441 samples per channel). So, if you want to send fixed-size frames of
> audio, you have to send 441 samples at a time. Each frame, containing
> 441 samples, will be distributed among 80 isochronous packets, each
> containing either 5 or 6 samples. The exact distribution is controlled
> by a numerator/denominator algorithm (see "struct fraction" in
> amdtp.c).
>
> Note that this only works if you are transmitting. If you are
> receiving, there is no guarantee that the incoming stream will have
> samples distributed among packets in such an ideal way. It MAY be that
> a 48KHz transmitter will always send 6 samples per channel in each
> isochronous packet, but it also would be perfectly legal to send 5
> samples in half of the packets and 7 samples in the other half. There
> is no way to predict the incoming distribution, except to say that
> over a long period of time (many tens of packets), the transmission
> rate will average out to the audio sampling rate divided by 8000.
>
> To make a long story short:
>
> transmitter - any sampling rate that is evenly divisible by 8000 will
> allow you to send packets that all contain an even number of samples
> per channel. A sampling rate that is not divisible by 8000 will
> require the samples to be distributed non-uniformly among packets.
>
> receiver - no guarantee about the distribution, other than the
> long-term average. You have to use a buffer to smooth out the incoming
> stream.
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





