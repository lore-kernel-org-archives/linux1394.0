From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: isochronous bandwith
Message-Id: <LCEIIHMNDMMNBIKJGOEKGENMDKAA.matt.pujol@lsil.com>
MIME-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEJKBPAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  5 07:55:07 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>, Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

FYI,

This is from one of the 1394 OHCI hardware gurus over at TI:

<<
1.  It is not a limitation of the 1394 standard.  It's only limitation is
that the total amount of isoc bandwidth not exceed 100us of the 125us total
isoc cycle time.  You can not send a single packet longer than the MAX size
since the PHY might over-run or under-run.

2.  OHCI sort of works this way.  The FIFO can be configured to be "store &
forward", ie copy the entire packet from memory into the FIFO then go get
the 1394 bus then transmit it.  Or by changing the DMA thresholds, the OHCI
can go get the bus when it has a certain amount of data in the FIFO, start
transmitting on the 1394 bus the same time it is still copying data from the
PCI bus.  But now there is a risk that if the OHCI can not get data from
memory as fast as it is being sent out 1394 that there will be an underrun
of the FIFO.

They may be able to improve performance by tweaking the DMA thresholds on
transmit and receive, but they need to trap the overflow and underrun flags
to see if there is an error.

The older OHCI's will release the bus between packets.  I think the newest
ones (the integrated PHY+Link devices) will concatenate one onto the other.
>>

It sounds to me like it's a DMA descriptor issue in the driver as opposed to
a "hard" hardware issue with the OHCI controller.

Matt

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Mark
Knecht
Sent: Friday, May 02, 2003 3:15 PM
To: Dan Maas
Cc: Linux1394dev
Subject: RE: isochronous bandwith


>
>
> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> > This is purely speculation, so take this posting with an adequate sized
> > grain of salt....
>
> Makes a lot of sense to me!
>
> I wish someone could point to a part of the OHCI spec that discusses
> this limit.

Dan,
   Part of it is section 9.3.2 - Prefetching IT packets. (OHCI 1.1) You can
see form the text in this section that the spec is recommending (well
'allowing') the OHCI controller to fetch up to two cycles of data into the
internal IT Transmit FIFO. this way the FIFO is full and ready to go as soon
as the cycle starts. It's a physical requirement of 1394a Phys that they
have in indication from the Link BEFORE the Iso Cycle starts that their Link
wants to transmit. If they don't, they might miss their opportunity to
transmit on that cycle.

   I think the other key will be the depth of a IT FIFO on a certain OHCI
controller. The OHCI spec probably sets a minimum size, but I am pretty sure
it doesn't set a maximum size. It would be fine for a manufacturer to make a
device that has a really deep FIFO to handle two complete cycles like
Matthias wants to transmit. (I.e. 2* 80% or even 2* 100%) It wouldn't be
illegal.

   I cannot find out yet how you determine the depth of the FIFO you have in
a specific controller yet, but it must be in there somewhere...

Cheers,
Mark

>




-------------------------------------------------------
This sf.net email is sponsored by:ThinkGeek
Welcome to geek heaven.
http://thinkgeek.com/sf
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




