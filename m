From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: isochronous bandwith
Message-ID: <NDBBLGIKBJENLAMOLFHGMEJKBPAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030502164113.B14367@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 14:16:04 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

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





