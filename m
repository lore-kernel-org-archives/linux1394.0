From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso 2.4 backport / ioctl stuff
Message-ID: <NDBBLGIKBJENLAMOLFHGKEOFBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-reply-to: <1047418641.10181.327.camel@insanity.tek.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 14:26:04 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>, Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

> > > I think this is a great way to get started, but it will fall flat very
> > > quickly in the studio. I already run 100's of audio channels
> in Jack. We
> > > cannot put a single audio channel on a single Iso channel.
> More likely we
> > > need a mechanism for connection management that says each PC
> on the 1394
> > > network transmits on a single Iso channel, and packs it's
> audio data into
> > > the same channel. On the receiving end we need to pull out
> the pieces of
> > > audio that go to our applications and ignore the rest.
> >
> > That would be a neat approach. Do the AMDTP or mLAN specs allow things
> > like this? I have been assuming that only one stream of audio would be
> > transmitted on each isochronous channel. If you wanted to invent your
> > own protocol, you could of course do that also.
>
> OK, this has got me even more confused now :)  Could you clarify my
> understanding of what's going on on the 1394 bus?  From what I can tell,
> there are 8000 iso "cycles" per second, the start of which is signified
> by a specific packet from a specific host.

The 'Cycle Master' sends the 'Cycle Start' packet, which informs all 1394
devices that Iso time is starting.

> During a cycle, a number of
> packets may be transmitted over the bus.  What are the limits on the
> number and sizes of packets that may be transmitted?

There is a 'bandwidth allocation' process where each transmitting device
asks for a certain amount of bandwidth. There is also a 'channel allocation'
process to decide which of the 64 channels you get. If they are granted,
then you use them any way you want.

> By whom can they
> be transmitted?

To anyone with the rights to use them. (Probably the device that requested
them, but that's absolutely not required.

> I also understand that there are 64 isochronous
> "channels" that a packet can (or must) be designated as being sent on
> after doing some 1394 magic with some resource manager.  Do the channels
> have any significance other than to distinguish packets destined for one
> reciever from packets destined for another reciever?

No, they are just numbers, but listeners have to know what channel to listen
to receive certain data.

> Eg, are there
> bandwidth limits on single channels or on all isochronous channels
> together?

Technically, both, but it's only allocated. It's not checked.

>
> Also, I'm confused as to when the interrupt occurs from the card.  You
> said before that I could get an interrupt (or a callback I think; I
> assume the callback originates from the interrupt handler) when there is
> space in the transmit buffer for a lower bound X packets.  Is the
> interrupt based on the card's clock?  Ie, is it at all possible to get a
> periodic interrupt for sending packets?

Out of my area how the card provides the interrupts.

>
> Cheers,
>
> Bob
>
> --
> Bob Ham <rah@bash.sh>
>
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





