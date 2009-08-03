Date: Mon, 3 Aug 2009 15:05:29 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1435390437.3614491249304729094.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <192535358.3612801249304225998.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Jonathan

----- "Jonathan Woithe" <jwoithe@localhost> a =C3=A9crit :=20
> So, even with the PCILynx board unpowered things are still not working=20
> correctly? That doesn't seem right to me. To summarise my understanding o=
f=20
> the audiodev - PCILynx - OHCI bus:=20
>=20
> - behaviour is the same when the PCILynx is not powered, is powered witho=
ut=20
> the nosy kernel module loaded and when powered with the nosy kernel=20
> module loaded.
Exactly.
>=20
> - things then change (for the worse) when nosy-dump is started.=20
Actually, it is the same when nosy-dump is started, but I am able to see pa=
ckets sent from OHCI card.
>=20
> From my experience something just doesn't seem right here. That's not the=
=20
> behaviour I would normally expect. I think it's well worth trying things=
=20
> with two short, identical cables as Stefan suggested. If that doesn't wor=
k=20
> I would start to ponder whether there was a hardware issue on the PCILynx=
=20
> card.
OK, I'll test with 2 short cables as soon as possible.
I'm also looking to buy IOI-1394TT card if it could make things better...

> > > One other thing - when you talk about OHCI "on the same host" what do=
 you=20
> > > mean? Do you have the OHCI and PCILynx fitted to the same physical PC=
? I=20
> > > don't know how that might go - it's not something I've tried.=20
> >=20
> > Yes, that is on the same physical PC when I use linux tools, because th=
e=20
> > other OHCI (PCMCIA) adapter is on a Windows only PC :(=20
>=20
> Right. I must admit that I've never tried that (mostly because I never ha=
d=20
> a PC I could fit both the OHCI and PCILynx cards into at the same time -=
=20
> yes, I had a lot of PCI cards). That's changed recently but I still find =
it=20
> convenient to stick with separate OHCI and PCILynx hosts when sniffing.=20
>=20
> I don't think this is your problem though since you mentioned that the=20
> separate non-Linux PC also had trouble with this bus topography.=20
So don't I. I will try with another linux box for OHCI card when possible t=
hough.


> Right. So it *could* be due to the total cable length when both cables ar=
e=20
> between the OHCI and audio device. Similarly there could be some hardware=
=20
> issue with the PCILynx card which is preventing proper two-way communicat=
ion.=20
> Maybe one of the ports on the PCILynx card is faulty.
I don't know about the ports. I tried with each combination of 2 ports of 3.
I keep you informed if I got another behaviour (cable or card change)

Thanks for your help

Regards,
Olivier
>=20
> Regards=20
> jonathan=20
>



