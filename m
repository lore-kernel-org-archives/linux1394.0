From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908040123.n741N6KE023781@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Tue, 4 Aug 2009 10:53:06 +0930 (CST)
In-Reply-To: <1698208281.3695001249348257273.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 04, 2009 03:10:57 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> > > About the sound device, it really works good with the current cables and 
> > > the following topography: 
> > > OHCI PC1 -- OHCI PC2 -- Audio device 
> > > where PC1 is running a windows OS with the drivers working as with a direct 
> > > connection. 
> > 
> > That's interesting but I'm not sure what the second OHCI card looks like on 
> > the bus though so I don't know how similar this would be to the bus 
> > topography when the PCILynx card is in use. Kristian would know.
>
> I'd be also interested in knowing how the audio device sees the bus with
> OHCI -- PCILynx (nosy module) -- Audio.

We know this - the PCILynx card looks like a firewire hub.  I'm just not
completely sure whether the same can be said about an OHCI card when used in
the middle of the bus.  Logic says that it should be, but logic has been
known to be wrong before. :-)

> I guess it's not totally transparent since OHCI card detects 2 nodes, is
> it?

As Kristian said, the PCILynx card shows up as a hub, so the OHCI card will
detect 2 nodes (a hub is a node).

> If the audio device detects more than one node and fails on getting infos
> (e.g. ROM?) on one of them, perhaps it doesn't init right...

In theory the failure to read the configROM from one device on the bus
shouldn't cause a failure.  However, if the firmware in the audio device is
buggy in regard to the firewire portion then perhaps it would give trouble.

> > The interface in question isn't all that old though, is it? That of course 
> > doesn't rule out poorly written firmware.
> I have it since 3-4 years but I think it came in 2004.

That's relatively recent in the scheme of things - I'd be surprised if it
couldn't cope with a more complex bus.  Stranger things have happened
though.  Out of interest, is the device's firmware upgradeable?  If so, are
you running the latest firmware?  If not, a firmware upgrade might be
another thing to consider.

> > Ok, so the next test is probably to try the camcorder-PCILynx-OHCI 
> > configuration and see if that works. If it doesn't then the fault would 
> > appear to to be either the cables or the card (and obviously the cable 
> > question will be eliminated with your soon-to-be-done tests). If however 
> > the camcorder does work (and the shorter cables don't have any effect) then 
> > we'd probably have to fact the prospect that the audio device for some 
> > reason can't cope with a PCILynx in the bus path. I've certainly never 
> > heard of an audio device which suffered from this problem but there's always 
> > a first.
>
> Actually, it is part of my first tests (I think I talked about it in my
> first mail on the list):

Oh ok, sorry, I missed that detail.

> Camcorder -- PCILynx -- OHCI with the same cables and a adapter 6-->4. It
> works well, Windows OS detects it and can works with it; Nosy can grab a
> lot of traffic. That's why I wonder about the audio device.

Hmm, this would appear to clear everything on the bus.  However, it would be
worth at least trying the other cables since maybe the audio interface has
lower tolerances than the camcorder.  If that doesn't change things then
maybe there really is something funny with the audio device which is
stopping it working through a bus hub (or at least one provided by a PCILynx
card).  In this case you could try a PCILynx2-based but there's obviously no
guarantee that it would work.

It's certainly an interesting situation we have here, that's for sure.

Regards
  jonathan



