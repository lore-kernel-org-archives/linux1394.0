From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: isochronous bandwith
Message-ID: <NDBBLGIKBJENLAMOLFHGOEJDBPAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030502153422.A14163@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 13:09:39 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

>
> * Matt Pujol (mattp@lsil.com) wrote:
> > You could design your app to use more than one isoc channel.  It
> > wouldn't even have to be non-compliant.
>
> On the OHCI card, the maximum iso packet size when using two channels
> is less than half of the maximum iso packet size with one channel. (I
> guess there is some kind of per-channel overhead). I'm not sure
> whether this is a limitation of the 1394 bus or an internal limitation
> in the OHCI card. But, you might not achieve higher bandwidth with
> more channels.
>
> Regards,
> Dan

Dan,
   I'm confused. The 'Maximum Iso Packet Size' is set by the 1394 spec, and
it isn't (to the best of my knowledge) changed by the OHCI spec. What do you
mean 'less than half of the maximum iso packet size with one channel'?

   I might be persuaded that the amount of data any specific OHCI controller
can actually transmit on a single ISO channel could go down if you use more
than one channel. An OHCI controller has to prefetch some amount of ISO data
before the Iso cycle starts, so that it knows it needs to request the bus.
If the Iso transmit FIFOs aren't large enough to hold enough data, then they
might not get all the channels transferred that cycle, or they might start
limiting packet sizes (in the driver?) or something like that. This would
vary, however, from OHCI controller design to OHCI controller design.
(I.e. - TI could be different than Via or Sony)

   Can you clarify a bit more of your thoughts?

   Matt, being the smart guy he is, is actually suggesting a method to
transmit more than 80% and stay compliant with the spec. Keeping the packet
sizes below 4K is in spec. Transferring two channels is in spec. Allocating
more than 80% is in spec IF you are the IRM and you decide you want to do
that. It would not be in spec if you wee not the IRM and transferred more
than you were allocated. As I said earlier, 80% is informative, not
normative.

Thanks,
Mark





