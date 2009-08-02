From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908020414.n724EPxb013290@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Sun, 2 Aug 2009 13:44:25 +0930 (CST)
In-Reply-To: <391991933.3458011249177318950.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 02, 2009 03:41:58 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> ----- "Stefan Richter" <stefanr@s5r6.in-berlin.de> a =C3=A9crit :=20
> > They write that it is bundled with a 13' (4m) long cable. While this is
> > still within the limits of the 1394 specification, it could make
> > problems. ...
> 
> I know about it. However, it has never failed when it was plugged alone,
> it's working too when I replace the PCILynx by the OHCI card (between
> audio device and other PC host), and the problem doesn't change if I
> invert the two cables (on the other side, it's about 60cm long). I will
> try with 2 small cables as soon as I can.=20

That certainly makes it seem like it's not the cables, but to be doubly sure
it would be good to test with the smaller cables as you propose.

> > Are you running the newer firewire-core and firewire-ohci drivers instead 
> > of raw1394 + ieee1394 + ohci1394? ...
>
> It is the old layer, with raw1394. I haven't try the new core yet.

That sounds good - stick with this as stefan suggested.

Regards
  jonathan



