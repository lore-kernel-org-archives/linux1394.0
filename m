Message-ID: <4758179C.90706@redhat.com>
Date: Thu, 06 Dec 2007 10:39:08 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com>
	<4754741F.50505@s5r6.in-berlin.de>	<4755C9F7.6090700@s5r6.in-berlin.de>
	<47560512.3030203@redhat.com>	<1196821290.16766.5.camel@pisces.mit.edu>
	<4756DCB1.8010908@redhat.com> <1196904949.7108.10.camel@spiff>
In-Reply-To: <1196904949.7108.10.camel@spiff>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigB84BAB42514134781EA86494"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <ddouxcha@is.naist.jp>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB84BAB42514134781EA86494
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Damien Douxchamps wrote:
>>> If you are getting segfaults, backtraces would be greatly appreciated.
>> I'll get one together sometime today. Guess its time I join up w/the
>> libdc1394 and coriander mailing lists...
>=20
> Please do. ;) It's a very good time to debug since we'll have the code
> freeze of libdc1394 next Monday.

As it turns out, my segfault on x86_64 is probably less interesting now,
as updating both coriander and libdc1394 from two days ago to yesterday
eliminated the segfault, and I was able to use coriander on the x86_64
box. Still no luck yet with any ohci 1.0 cards though. Getting on lists
is on my todo list for today.

Btw, you missed some fixups in dc1394/juju/control.c for the new
dc1394_log_* functions. Passing NULL for the second param gets things
compiling for juju again. Of course, coriander now doesn't like me:
"symbol lookup error: coriander: undefined symbol: dc1394_new". Okay,
I'll take this over to the right lists now... :)

--=20
Jarod Wilson
jwilson@redhat.com



--------------enigB84BAB42514134781EA86494
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHWBegtO+bni+75QMRAnKsAJ92IsflLIv1G0PIH/hn10Tc3J0trQCgj28B
CAUaZxisIvAlTr/jVsYHEa0=
=UYHi
-----END PGP SIGNATURE-----

--------------enigB84BAB42514134781EA86494--



