Message-ID: <4A756532.1050903@s5r6.in-berlin.de>
Date: Sun, 02 Aug 2009 12:06:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <200908020414.n724EPxb013290@mercury.physics.adelaide.edu.au>
In-Reply-To: <200908020414.n724EPxb013290@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
>> ----- "Stefan Richter" <stefanr@s5r6.in-berlin.de> a =E9crit :
>>> They write that it is bundled with a 13' (4m) long cable. While this is
>>> still within the limits of the 1394 specification, it could make
>>> problems. ...
>> I know about it. However, it has never failed when it was plugged alone,
>> it's working too when I replace the PCILynx by the OHCI card (between
>> audio device and other PC host), and the problem doesn't change if I
>> invert the two cables (on the other side, it's about 60cm long). I will
>> try with 2 small cables as soon as I can.
>=20
> That certainly makes it seem like it's not the cables, but to be doubly s=
ure
> it would be good to test with the smaller cables as you propose.

Best would be if both cables had moderate length and were constructed=20
similarly ore better yet equally.

After all, this PCILynx card certainly has got a PHY which is from the=20
very first generation of 1394 hardware; it is not at all unlikely to=20
feature some hardware bugs, for example ones related to unbalanced cables.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- ---=3D-
http://arcgraph.de/sr/



