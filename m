From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908031242.n73CgogR019659@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Mon, 3 Aug 2009 22:12:50 +0930 (CST)
In-Reply-To: <1300307403.3597801249299321570.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 03, 2009 01:35:21 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> > Sorry, I'm a bit confused here. From what I understand from the previous 
> > comments, situations (1) and (2) did in fact work (in that the software 
> > running the OHCI was able to see the audio device) while (3) did not. But 
> > now you're saying that all 3 have the same behaviour. I don't have time to 
> > look at the outputs in detail yet - I might get to that this evening. 
> > Perhaps that provides the clarification that I'm missing. 
>
> Sorry, I wasn't clear enough. (1) and (2) _are not_ really working (the
> same as with nosy module), but 2 nodes are detected (which are PCILynx and
> Audio device) even PCILynx is unpowered (unplugged from PCI) or powered
> but without module loaded. So there is indeed kind of dry joints which
> makes ieee1394 discovering right the whole bus. Also, running nosy module
> without nosy-dump gives the same output.

So, even with the PCILynx board unpowered things are still not working
correctly?  That doesn't seem right to me.  To summarise my understanding of
the audiodev - PCILynx - OHCI bus:

 - behaviour is the same when the PCILynx is not powered, is powered without
   the nosy kernel module loaded and when powered with the nosy kernel
   module loaded.

 - things then change (for the worse) when nosy-dump is started.

>>>From my experience something just doesn't seem right here.  That's not the
behaviour I would normally expect.  I think it's well worth trying things
with two short, identical cables as Stefan suggested.  If that doesn't work
I would start to ponder whether there was a hardware issue on the PCILynx
card.

> If I well understand the nosy logs (given in (3)), a line like:

> 337158  dest=0xffc1, tl=0x3d, read_quadlet_request, src=0xffc2,
> offs=0xfffff0000400, no ack
> means that audio device (0XFFC1) doesn't even ack at the read request of 
> OHCI board (0XFFC2)

Pretty much, yes.  The ack would normally be piggybacked on the
read_quadlet_response packet sent by the target node.  "no ack" here implies
that nothing was ever received back.  That could be due to the audio
interface never receiving the packet (thus never knowing that it needed to
respond) or the PCILynx card (and hense the OHCI host) never seeing the
corresponding read_quadlet_response packet.  Either way, it smells of a
hardware problem.

> > One other thing - when you talk about OHCI "on the same host" what do you 
> > mean? Do you have the OHCI and PCILynx fitted to the same physical PC? I 
> > don't know how that might go - it's not something I've tried.
>
> Yes, that is on the same physical PC when I use linux tools, because the
> other OHCI (PCMCIA) adapter is on a Windows only PC :(

Right.  I must admit that I've never tried that (mostly because I never had
a PC I could fit both the OHCI and PCILynx cards into at the same time -
yes, I had a lot of PCI cards).  That's changed recently but I still find it
convenient to stick with separate OHCI and PCILynx hosts when sniffing.

I don't think this is your problem though since you mentioned that the
separate non-Linux PC also had trouble with this bus topography.

> > > If I do a test like Audio -- OHCI -- PCILynx, I get a merge of (4) and
> > > (3)
> > 
> > I don't know what this means but I suspect the debug messages might shed 
> > more light on this.
>
> I mean, it discovers the audio device and the PCILynx board and it
> succeeds reading audio device ROM (but not for PCILynx, which is globally
> the same as (1), (2) or (3) )

Right.  So it *could* be due to the total cable length when both cables are
between the OHCI and audio device.  Similarly there could be some hardware
issue with the PCILynx card which is preventing proper two-way communication.
Maybe one of the ports on the PCILynx card is faulty.

Regards
  jonathan



