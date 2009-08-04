Date: Tue, 4 Aug 2009 03:10:57 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1698208281.3695001249348257273.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <249527785.3694771249346784617.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Jonathan,

----- "Jonathan Woithe" <jwoithe@localhost> a =C3=A9crit :=20
> Hi Olivier=20
>=20
> > About the sound device, it really works good with the current cables an=
d=20
> > the following topography:=20
> > OHCI PC1 -- OHCI PC2 -- Audio device=20
> > where PC1 is running a windows OS with the drivers working as with a di=
rect=20
> > connection.=20
>=20
> That's interesting but I'm not sure what the second OHCI card looks like =
on=20
> the bus though so I don't know how similar this would be to the bus=20
> topography when the PCILynx card is in use. Kristian would know.
I'd be also interested in knowing how the audio device sees the bus with OH=
CI -- PCILynx (nosy module) -- Audio.
I guess it's not totally transparent since OHCI card detects 2 nodes, is it?
If the audio device detects more than one node and fails on getting infos (=
e.g. ROM?) on one of them, perhaps it doesn't init right...

> The interface in question isn't all that old though, is it? That of cours=
e=20
> doesn't rule out poorly written firmware.
I have it since 3-4 years but I think it came in 2004.

> Ok, so the next test is probably to try the camcorder-PCILynx-OHCI=20
> configuration and see if that works. If it doesn't then the fault would=20
> appear to to be either the cables or the card (and obviously the cable=20
> question will be eliminated with your soon-to-be-done tests). If however=
=20
> the camcorder does work (and the shorter cables don't have any effect) th=
en=20
> we'd probably have to fact the prospect that the audio device for some=20
> reason can't cope with a PCILynx in the bus path. I've certainly never=20
> heard of an audio device which suffered from this problem but there's alw=
ays=20
> a first.
Actually, it is part of my first tests (I think I talked about it in my fir=
st mail on the list):
Camcorder -- PCILynx -- OHCI with the same cables and a adapter 6-->4. It w=
orks well, Windows OS detects it and can works with it; Nosy can grab a lot=
 of traffic. That's why I wonder about the audio device.

Regards,
Olivier



