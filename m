From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: isochronous bandwith
Message-ID: <NDBBLGIKBJENLAMOLFHGKEJJBPAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1051907223.1903.3499.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 14:00:01 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Well, gee Steve, I wish I would have received your note before I wrote
mine!! ;-)

The intention of your description is dead on. The only difference I know of
is that the buffering happens 1 cycle before transmit since the OHCI
controller cannot guarantee it will get the PCI bus AT ALL during the cycle
it needs to transmit in.

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Steve
> Kinneberg
> Sent: Friday, May 02, 2003 1:27 PM
> To: Dan Maas
> Cc: Matt Pujol; Matthias Wenzel; Linux1394dev
> Subject: Re: isochronous bandwith
>
>
> On Fri, 2003-05-02 at 12:34, Dan Maas wrote:
> > * Matt Pujol (mattp@lsil.com) wrote:
> > > You could design your app to use more than one isoc channel.  It
> > > wouldn't even have to be non-compliant.
> >
> > On the OHCI card, the maximum iso packet size when using two channels
> > is less than half of the maximum iso packet size with one channel. (I
> > guess there is some kind of per-channel overhead). I'm not sure
> > whether this is a limitation of the 1394 bus or an internal limitation
> > in the OHCI card. But, you might not achieve higher bandwidth with
> > more channels.
>
> This is purely speculation, so take this posting with an adequate sized
> grain of salt.  Anyways, my guess would be that this is related to the
> internal FIFO size in the OHCI chip.  If you think about it, it even
> makes some sense.  The OHCI chip essentially needs to arbitrate for
> access on 2 different busses that are, otherwise, unrelated.  Because
> the 2 busses are not synchronous to each other, the OHCI chip must copy
> the data to some internal memory (in this case a FIFO) so that it will
> be ready when its turn on the 1394 bus arrives.  When the OHCI chip
> gains control of the PCI bus to read data from system memory, it cannot
> hold control of that bus until it gets control of the 1394 bus, so it
> must copy the data.  After it is done copying data from the PCI bus, the
> OHCI chip releases control of the PCI bus and waits for its turn on the
> 1394 bus.
>
> Now if the OHCI chip uses a single transmit FIFO for all isochronous DMA
> contexts (which I believe is allowed by the OHCI spec.), then that would
> explain why one channel of data can send more data than 2 channels.
> Remember that the internal FIFO not only holds the data, but also, the
> header, header CRC, and data CRC, which for stream data adds up to 3
> quadlets or 12 bytes of overhead per packet.
>
> If this internal FIFO is only 4K deep, then that would prevent anyone
> from sending a packet larger than 4K.
>
> Assuming, my speculation is true, then my suggestion to Matthias would
> to look for an OHCI chip that has an internal FIFO that is larger than
> 4K.  I would expect that 1394b chips that do 800 Mbps would have a
> deeper FIFO as the iso stream packets can be up to 8K is size.  However,
> if I were able to use an S800 connection end to end, I'd suggest just
> doing that rather than trying to go beyond the 80% usage and stay
> completely compliant with the 1394 spec.  But that's just me.
>
>
> --
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve at acmsystems dot com
>
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





