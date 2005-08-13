Message-ID: <42FE7E03.1090804@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394 and gap count
References: <B24387D33D980A478A2BE113479D3D4644D206@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D4644D206@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 13 16:12:12 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Matthias_H=E4nel?= <mhaenel@baumeroptronic.de>

Matthias H=E4nel wrote on 2005-08-05:
> Hello Stefan,
>>The 1394b hardware I have here, if operating in 1394(a) mode,
>>requires a minimum gap count that is higher than given in the
>>table in IEEE 1394a. I have not yet figured out why.
>=20
> That's pretty weird. I couldn't find a difference between a and b=20
> nodes at this time.
[...]
>>This additional bus reset after sending the PHY packet has to be
>>integrated well with the IRM and node/driver management functions
>>of ieee1394's nodemgr.
>=20
> Yes, that will be the hardest thing to do.

But don't let this stop you from submitting a first implementation when=20
you have time for this. Optimization and adjustments to flaky hardware=20
can be done afterwards.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D =3D--- -=3D=3D=3D-
http://arcgraph.de/sr/



