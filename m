From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908040021.n740LxVV023596@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Tue, 4 Aug 2009 09:51:59 +0930 (CST)
In-Reply-To: <59ad55d30908031435j49ca8ca8iff2796bb5f1f4c6a@mail.gmail.com>
	from "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" at Aug 03,
	2009 05:35:27 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, Jonathan Woithe <jwoithe@localhost>

Hi

> > From my experience something just doesn't seem right here. That's not the
> > behaviour I would normally expect. I think it's well worth trying things
> > with two short, identical cables as Stefan suggested. If that doesn't work
> > I would start to ponder whether there was a hardware issue on the PCILynx
> > card.
> 
> The pcilynx card should always look like a phy with no link layer
> (that is, like a hub) to the other nodes on the bus, whether the
> driver is loaded or not and whether nosy-dump runs or not.  That means
> that it shouldn't affect any other nodes on the bus and the details of
> how the nodes are connected shouldn't matter either.

Yep, that's consistent with what I've seen.

> Of course, that's the theory.  In practice there's a lot that can go
> wrong.  Faulty cables are more common than you'd think.

:-) Indeed.  I had a cable a few years ago which appeared at first glance to
work, but if you drilled down into the dmesg output you discovered it only
allowed the bus to run at S200.  So one had the curious situation of devices
being detected and *appearing* to work, but then having everything fall over
once high-rate streaming was started.

> In this case I have a hunch that the audio device isn't written to support
> more than itself and a PC on the bus. ... One thing to try out is to put a
> regular hub between the PC and the soundcard and see if that breaks it
> too.

That's a good suggestion.  The above test would certainly prove the point,
but unfortunately firewire hubs aren't all that easy to come by.

> Or it could be the windows software to discover the device gets confused.

It's not just the windoze software which fails to find the device - even
simple bus probing under Linux through an OHCI card fails in the same way.

> Or you could try connecting both your camcorder and the soundcard and see
> if windows detects the soundcard in that case.

That's another good suggestion.  Actually, another idea would be to connect
a camcorder to your OHCI box via the PCILynx card and see what happens. 
That is, use the camcorder in place of the audio device.  If software can
find the camcorder and drive it then Kristian's suggestion that audio device
can't handle the complex bus would seem to be the situation.

> I've always only used pcilynx2 cards but I've not heard of problems
> with pcilynx (however, I'm not sure I've ever heard from people using
> nosy with a pcilynx card...).

PCI cards with the original PCILynx version are certainly rather rare.

Regards
  jonathan



