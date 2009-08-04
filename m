From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908040030.n740UcUR023626@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Tue, 4 Aug 2009 10:00:38 +0930 (CST)
In-Reply-To: <1385779292.3688601249336411421.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 03, 2009 11:53:31 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> About the sound device, it really works good with the current cables and
> the following topography:
> OHCI PC1 -- OHCI PC2 -- Audio device
> where PC1 is running a windows OS with the drivers working as with a direct
> connection.

That's interesting but I'm not sure what the second OHCI card looks like on
the bus though so I don't know how similar this would be to the bus
topography when the PCILynx card is in use.  Kristian would know.

I should also add, further to my previous email, that if the camcorder -
PCILynx - OHCI topography does not work then one would be tempted to
conclude that the problem with the audio device is not the complex bus.

The interface in question isn't all that old though, is it?  That of course
doesn't rule out poorly written firmware.

> PC2 is running a linux OS and I am even able to view isosynchronous
> packets transmitted by audio device to PC1 (of course, async is working if
> the device is well initiated).

Agreed.

> As far as I remember, I also test this audio device with a camcorder
> simultaneously on the same OHCI PCMCIA card and it works great too
> (perhaps some frames lost when I plug the audio device, due to a bus
> reset).

Ok, so the next test is probably to try the camcorder-PCILynx-OHCI
configuration and see if that works.  If it doesn't then the fault would
appear to to be either the cables or the card (and obviously the cable
question will be eliminated with your soon-to-be-done tests).  If however
the camcorder does work (and the shorter cables don't have any effect) then
we'd probably have to fact the prospect that the audio device for some
reason can't cope with a PCILynx in the bus path.  I've certainly never
heard of an audio device which suffered from this problem but there's always
a first.

> So I will soon try with other cables and a PCILynx-2 if it can make things
> better.

Go with the cable test first.  If that doesn't improve thens the go with the
above camcorder test - at least that could give you some confidence that the
new card has a fighting chance of working.

Regards
  jonathan



