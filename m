Date: Tue, 4 Aug 2009 13:13:02 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1677976527.3755141249384382573.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1964071102.3754811249384205265.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Stephan,=20

----- "Stefan Richter" <stefanr@s5r6.in-berlin.de> a =C3=A9crit :=20
> Most camcorders are S100 (100 Mb/s) devices. Due to this slow speed,=20
> bad cables or other PHY level problems have less effect on traffic from/=
=20
> to S100 nodes compared to S400 nodes.=20
>=20
> You could manipulate the ieee1394 driver to limit itself to S100 or S200=
=20
> too for tests with the audio device. In=20
> drivers/ieee1394/ieee1394_core.c, replace the line=20
> speedcap[n] =3D sid->speed;=20
> by=20
> speedcap[n] =3D IEEE1394_SPEED_100;=20
>=20
> I have no idea though how the speed could be limited on Windows.=20
That was a great idea and I have just tried it but the behavior is still th=
e same i.e.:=20
OHCI (linux) -- Audio device gives the same infos with ffado-test (read con=
figrom) at S100 or S200
OHCI (linux) -- PCILynx -- Audio device doesn't work better (no pending ack=
 from the audio device at S100 or S200)

Regards,
Olivier



