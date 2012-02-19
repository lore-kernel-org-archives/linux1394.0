Date: Sun, 19 Feb 2012 19:00:50 +0100
From: Guus Sliepen <guus@debian.org>
Subject: Small fixes, take two.
Message-ID: <20120219180050.GJ8347@sliepen.org>
References: <20120219161451.26391422@stein> <20120219165722.GH1261@sliepen.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="L+ofChggJdETEG3Y"
Content-Disposition: inline
In-Reply-To: <20120219165722.GH1261@sliepen.org>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

--L+ofChggJdETEG3Y
Content-Type: multipart/mixed; boundary="rWhLK7VZz0iBluhq"
Content-Disposition: inline

--rWhLK7VZz0iBluhq
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Feb 19, 2012 at 05:57:22PM +0100, Guus Sliepen wrote:

> > after needless delay, the next stable version 2.0.8 of libraw1394
> > (the Linux legacy programming interface to low-level IEEE 1394 I/O)
> > is out there.
>=20
> Great! When I compiled it I got two warnings, and both warranted a small =
fix.

One of them (unchecked return value of read()) was already fixed. Here are =
new
patches that should apply cleanly to the latest git.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--rWhLK7VZz0iBluhq
Content-Type: text/x-diff; charset=iso-8859-1
Content-Disposition: attachment; filename="0001-Remove-UTF-8-whitespace.patch"
Content-Transfer-Encoding: quoted-printable

=46rom 15fc7175ab173b94dbd8f5f6e1300300e4b4433f Mon Sep 17 00:00:00 2001
=46rom: Guus Sliepen <guus@sliepen.eu.org>
Date: Sun, 19 Feb 2012 19:02:40 +0100
Subject: [PATCH 1/2] Remove UTF-8 whitespace.

Found by cppcheck.
---
 src/readwrite.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/readwrite.c b/src/readwrite.c
index e86f70b..003d280 100644
--- a/src/readwrite.c
+++ b/src/readwrite.c
@@ -33,7 +33,7 @@
 #if HAVE_VALGRIND_VALGRIND_H
 # include <valgrind/memcheck.h>
 # ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
-# =A0define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
+#  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
 # endif
 #else
 # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
--=20
1.7.9


--rWhLK7VZz0iBluhq
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment;
	filename="0002-Fix-incorrect-use-of-instead-of.patch"
Content-Transfer-Encoding: quoted-printable

=46rom 969657885f0505de28df3e49fa5463d585884387 Mon Sep 17 00:00:00 2001
=46rom: Guus Sliepen <guus@sliepen.eu.org>
Date: Sun, 19 Feb 2012 19:04:16 +0100
Subject: [PATCH 2/2] Fix incorrect use of =3D=3D instead of =3D.

---
 src/fw.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 1131d23..03fae66 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -851,7 +851,7 @@ handle_arm_request(raw1394handle_t handle, struct addre=
ss_closure *ac,
=20
 	rrb =3D malloc(sizeof *rrb + in_length + response.length);
 	if (rrb =3D=3D NULL) {
-		errno =3D=3D ENOMEM;
+		errno =3D ENOMEM;
 		return -1;
 	}
=20
--=20
1.7.9


--rWhLK7VZz0iBluhq--

--L+ofChggJdETEG3Y
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAk9BONIACgkQAxLow12M2nup+ACfQjP/t/70yZzHaZFItlNnHpvk
JLkAoLMod0AtBD3KgYv+VB2+iY9u+YUL
=GMj1
-----END PGP SIGNATURE-----

--L+ofChggJdETEG3Y--



