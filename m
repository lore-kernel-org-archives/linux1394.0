Subject: Re: Can't get dv1394 to work on 2.6
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <BAY9-F9hdtT8esYrJeu000120d8@hotmail.com>
References: <BAY9-F9hdtT8esYrJeu000120d8@hotmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-x+UMjus4brItr0PZru6s"
Message-Id: <1076513592.2420.7.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 11 07:35:04 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: sean darcy <seandarcy@hotmail.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-x+UMjus4brItr0PZru6s
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2004-02-11 at 10:03, sean darcy wrote:
> >You can tell
> >dvgrab the device file name by supplying an argument: --dv1394
> >/dev/dv1394.
> >
> OK, did that:
>=20
> dvgrab --dv1394 /dev/dv1394 --autosplit --frames 8000  jan2004
>=20
> but now it does this  ( on 2.4.22 )
>=20
> Capture Started
> "": buffer underrun near: timecode 45:85:85.45 date 2065.25.45 45:85:85
> This error means that the frames could not be written fast enough.
> "": buffer underrun near: timecode 45:85:85.45 date 2065.25.45 45:85:85
> This error means that the frames could not be written fast enough.

Is DMA enabled on the IDE hard drive?

> which is weird. This an amd3000 machine, 512m ram, and udma5 disks.=20
> Following an earlier post, I even reformatted a 32g partition from ext3 t=
o=20
> ext2. Here's top output while dvgrab was running:
>=20
> top - 19:49:23 up 16 min,  7 users,  load average: 0.31, 0.11, 0.05
> Tasks:  77 total,   1 running,  76 sleeping,   0 stopped,   0 zombie
> Cpu(s):   2.7% user,   4.7% system,   0.0% nice,  92.7% idle
> Mem:    514620k total,   210764k used,   303856k free,    15856k buffers
> Swap:  1534196k total,        0k used,  1534196k free,    77280k cached

It is not very dependent upon cpu and memory as much as I/O throughput
and interrupt handling. So, also check to see if the ohci adapter is
sharing IRQs with another.



--=-x+UMjus4brItr0PZru6s
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAKks4RYZi/OsSN+sRAiefAJ9hbrPUISOIISdzDhIyBaBj3sMdnwCgwp0s
539HkSO7V8b9SK/TcjMsycc=
=4IAo
-----END PGP SIGNATURE-----

--=-x+UMjus4brItr0PZru6s--




