Message-ID: <4A77E4CB.3080208@s5r6.in-berlin.de>
Date: Tue, 04 Aug 2009 09:35:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <1698208281.3695001249348257273.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1698208281.3695001249348257273.JavaMail.root@zimbra1-e1.priv.proxad.net>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Olivier Cloirec wrote:
> ----- "Jonathan Woithe" <jwoithe@localhost> a =E9crit :=20
>> Ok, so the next test is probably to try the camcorder-PCILynx-OHCI=20
>> configuration and see if that works. If it doesn't then the fault would=
=20
>> appear to to be either the cables or the card (and obviously the cable=20
>> question will be eliminated with your soon-to-be-done tests). If however=
=20
>> the camcorder does work (and the shorter cables don't have any effect) t=
hen=20
>> we'd probably have to fact the prospect that the audio device for some=20
>> reason can't cope with a PCILynx in the bus path. I've certainly never=20
>> heard of an audio device which suffered from this problem but there's al=
ways=20
>> a first.
> Actually, it is part of my first tests (I think I talked about it in my
> first mail on the list): Camcorder -- PCILynx -- OHCI with the same cables
> and a adapter 6-->4. It works well, Windows OS detects it and can works
> with it; Nosy can grab a lot of traffic. That's why I wonder about the
> audio device.

Most camcorders are S100 (100 Mb/s) devices.  Due to this slow speed,=20
bad cables or other PHY level problems have less effect on traffic from/=20
to S100 nodes compared to S400 nodes.

You could manipulate the ieee1394 driver to limit itself to S100 or S200=20
too for tests with the audio device.  In=20
drivers/ieee1394/ieee1394_core.c, replace the line
			speedcap[n] =3D sid->speed;
by
			speedcap[n] =3D IEEE1394_SPEED_100;

I have no idea though how the speed could be limited on Windows.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- --=3D--
http://arcgraph.de/sr/



