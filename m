Subject: Re: Finding nodes on Bus
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1076601288.3848.10.camel@dell.kberg.us>
References: <200402120902.00486.alois.flamme@gmx.de>
	 <21242.1076575089@www51.gmx.net>  <200402121003.44766.alois.flamme@gmx.de>
	 <1076601288.3848.10.camel@dell.kberg.us>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-G7V3he5OYRanaMWCPU8P"
Message-Id: <1076630366.2897.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 16:02:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-G7V3he5OYRanaMWCPU8P
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2004-02-12 at 10:54, Steve Kinneberg wrote:
> On Thu, 2004-02-12 at 01:03, Alois Flammensboeck wrote:
> > > Try raw1394_get_port_info(), and then for every port
> > > raw_1394_get_nodecount().
> >=20
> > That is clear but where can I find Vendor-Id's and the Node-Names from =
these=20
> > nodes like I can get it from config rom for the local node and like i c=
an see=20
> > it on /proc/bus/ieee1394/devices ?
>=20
> If you look for a set of messages from Ben and myself sent on February
> 2, with the subject "Re: libraw1394 config rom update patches - take 2",
> you will find that 2 of them have a file attached called csr_dump.c.  It
> will dump the complete ConfigROM contents of all attached nodes.  I
> recommend using the version in Ben's email.  To build it, you will need
> a copy of csr1212.c and csr1212.h from the trunk line of the kernel code
> and link it against libraw1394 version 0.10.0.

Just in case this approach is too bleeding edge for you, also try
librom1394 from the libavc1394 package at
http://sf.net/projects/libavc1394/
It contains example programs that scan the bus.


--=-G7V3he5OYRanaMWCPU8P
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBALBNeRYZi/OsSN+sRAh2ZAKCZE4pVx+SsgEwVZ0qn+IxWvUFIRwCcDb3u
/D1cnpDWXI/wPT2Wp4YlQhE=
=wxqh
-----END PGP SIGNATURE-----

--=-G7V3he5OYRanaMWCPU8P--




