From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Firewire
Message-ID: <NDBBLGIKBJENLAMOLFHGCEDICNAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030725142907.GI23196@ruvolo.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 08:05:06 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Ruvolo <chris+lkml@ruvolo.net>
Cc: linux firewire devel <linux1394-devel@lists.sourceforge.net>


> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Chris
> Ruvolo
> Sent: Friday, July 25, 2003 7:29 AM
> To: Ben Collins
> Cc: Sam Bromley; Torrey Hoffman; gaxt; Linux Kernel; linux firewire
> devel
> Subject: Re: Firewire
>
>
> On Fri, Jul 25, 2003 at 09:34:38AM -0400, Ben Collins wrote:
> > > The list looks empty.
> >
> > Indeed. Please apply this patch aswell.
>
> What does no_waiter indicate?  That a packet should not have a response?
>

Probably, as Ben said in another response.

In the 1394 spec, if a Write Request packet is sent and the target responds
with an ACK_COMPLETE, then the transaction is done.

In the OHCI spec, if a Write Request is sent to an address that is marked
for physical DMA, then the target is supposed to send an ACK_COMPLETE. Much
of SBP-2 is s_supposed_ to work this way to speed things up.

<SNIP>

> ieee1394: Initiating ConfigROM request for node 00:1023
> ieee1394: send packet local: ffc00140 ffc0ffff f0000400
> ieee1394: TLABEL: appending packet to pending list
> ieee1394: received packet: ffc00140 ffc0ffff f0000400
> ieee1394: send packet local: ffc00160 ffc00000 00000000 60f30404
> ieee1394: TLABEL: no_waiter, returning

As an alternative view, what if the above message was wrong, the software
assumes no reponse packet is coming, but one is actually required. The
hardware on both ends would do it's work and a response packet would get
sent later.

> ieee1394: received packet: ffc00160 ffc00000 00000000 60f30404
> ieee1394: TLABEL: Checking for tlabel 0
> ieee1394: unsolicited response packet received - np

In the above idea, this response packet could be associated with the
'no_waiter' if that part of the code is mixoperating.

> ieee1394: contents: ffc00160 ffc00000 00000000 60f30404

Since all of this data seems to match the send above...

Just a thought. Excuse me for jumping in. No direct response necessary. I'll
just read the list.

Cheers,
Mark





