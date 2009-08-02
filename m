Date: Sun, 2 Aug 2009 19:09:32 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <303601818.3510541249232972411.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <923465878.3509941249232613194.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Some tests with debug info:=20
For each test, I did a ffado-test ListDevices ; ffado-test Discover ; ffado=
-test --verbose=3D8 Discover and I add a nosy dump if possible.
(1) Audio -- PCILynx -- OHCI (PCILynx unpowered)=20
(2) Audio -- PCILynx -- OHCI (on the same host / no module for PCILynx)
(3) Audio -- PCILynx -- OHCI (on the same host / nosy module for PCILynx)
(4) Audio -- OHCI

(1), (2), (3) seems to have the same behavior.
If I do a test like Audio -- OHCI -- PCILynx, I get a merge of (4) and (3)
I can't test OHCI -- Audio -- PCILynx since my audio device only has 1 port.

Hope that helps somewhat. Since I'm more a IEEE1394 "user" than developer, =
perhaps, I could move to a ffado subject as suggested?

--
Olivier

----- "Olivier Cloirec" <olivier.cloirec@free.fr> a =C3=A9crit :=20
> Hi Jonathan,=20
>=20
> Actually, it's likely to be a init issue in my ohci1394 module.=20
> When I unload and reload it, it's OK, I will confirm later that it works =
too with libraw1394 2.x=20
> For now, I'm grabbing more debug info from "ffado-test" and I will post i=
t when done.=20
>=20
> The powered off PCILynx adapter (or without nosy module) works as expecte=
d: OHCI sees 2 nodes that seems to be PCILynx adapter itself and the audio =
device.=20
> However, when nosy is started, it only gets request packets from OHCI (wh=
en I do a ffado-test, or when I power on the audio device), not from the au=
dio device so perhaps Hercules 16/12 fw devices doesn't deals great with PC=
ILynx (cable or power problem as suggested earlier)?=20
>=20
> Regards,=20
> Olivier=20

>



