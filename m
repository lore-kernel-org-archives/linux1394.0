Message-ID: <419CC333.8090200@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Problem solved. Was: IRM on Sony/Samsung Notebook not usable
 from remote
References: <41948BB3.4050407@mpifr-bonn.mpg.de> <4199F856.C730AB74@mpifr-bonn.mpg.de> <20041116134838.GA9886@localhost>
In-Reply-To: <20041116134838.GA9886@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 18 08:06:02 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Arne Caspari wrote:
> Reply to the mail from Edmund Nu=DFbaum:
>> the problem is solved. For allocating isoc channels, I was=20
>> getting the contents of the two channel available registers=20
>> by reading a block of two quadlets.
...
> Note: You should not access these registers with normal read/write reques=
ts.=20
>=20
> You should issue a compare and swap command instead.=20

No. You have to read the channel and bandwidth registers first. After
that, use compare & swap lock transactions for resource allocation and
deallocation.

http://marc.theaimsgroup.com/?l=3Dlinux1394-devel&m=3D109979055921850

I think the specification even mentions that (apart from lock
transactions) only *quadlet* read transactions are supported on
CHANNELS_AVAILABLE and BANDWIDTH_AVAILABLE, which is what Edmund just
found out the hard way.

It is however true that you must not access these registers by write
transactions.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- =3D-=3D=3D =3D--=3D-
http://arcgraph.de/sr/



