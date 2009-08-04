From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908040008.n7408IF6023508@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Tue, 4 Aug 2009 09:38:18 +0930 (CST)
In-Reply-To: <1435390437.3614491249304729094.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 03, 2009 03:05:29 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> > - things then change (for the worse) when nosy-dump is started. 
>
> Actually, it is the same when nosy-dump is started, but I am able to see
> packets sent from OHCI card.

Oh, ok.

> > From my experience something just doesn't seem right here. That's not the 
> > behaviour I would normally expect. I think it's well worth trying things 
> > with two short, identical cables as Stefan suggested. If that doesn't work 
> > I would start to ponder whether there was a hardware issue on the PCILynx 
> > card.
>
> OK, I'll test with 2 short cables as soon as possible.

I think that would be worthwhile.

> I'm also looking to buy IOI-1394TT card if it could make things better...

That's the card I use and I've had no problemw with it at all.  It is a
PCILynx2-based card, but I don't really think your problem is due to the
existing card being the first-generation PCILynx chip, as explained earlier/

> > Right. So it *could* be due to the total cable length when both cables are 
> > between the OHCI and audio device. Similarly there could be some hardware 
> > issue with the PCILynx card which is preventing proper two-way communication. 
> > Maybe one of the ports on the PCILynx card is faulty.
>
> I don't know about the ports. I tried with each combination of 2 ports of 3.

Hmm, ok, that would tend to suggest that any hardware fault is not due to a
simple dry-joint on one of the ports (unless of course the sockets for
multiple ports are suffering a similar problem).

> I keep you informed if I got another behaviour (cable or card change)
> Thanks for your help

No problem - glad to have helped.

Regards
  jonathan



