From: "James Goodwin" <jamesg@filanet.com>
Subject: RE: Problem with SBP2 driver and Nikon LS-4000
Message-ID: <OLEAJILPACPICKCLJJHCCEODDFAA.jamesg@filanet.com>
MIME-Version: 1.0
In-Reply-To: <200212042136.gB4LaRZo008956@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  4 13:52:01 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: pikus@pikus.net

Hi,

I missed that it was a device-specific inquiry command which was sent by
VueScan, and think it will be fairly safe to only muck with the returned
data for standard inquiries.     =)

I'll make this change shortly.

Cheers,
--James

> On  4 Dec, Fedor G. Pikus wrote:
> > Looks like Vuescan author disagrees with you.
> > If you believe that for those "some linux devices" you
> mentioned the 0x02
> > ORing is needed even in the device inquiry command, may be you
> could make
> > a module option to turn it off?
>
> Or better yet, if scanners are a special case indeed, is there a
> way to make the OR conditional?
>
> And then I wonder what would be sbp2's view, and vuescan's view,
> of a true SCSI scanner attached via a SCSI-FireWire converter.
>
> >> From: EdHamrick@aol.com
> [...]
> >> Note that Windows, Mac OS 9, and Mac OS X have no problem
> >> with the device-specific inquiry command.
>
> But then again all these 1394 stacks have their own special
> problems with several SBP-2 devices that deviate from the normal.
> So this is not the strongest argument against the Linux' sbp2
> behaviour.
>
> Fedor, what about SANE? They say their support for LS 4000 ED is
> in beta status.
> --
> Stefan Richter
> -=====-=--=- ==-- --=--
> http://arcgraph.de/sr/





