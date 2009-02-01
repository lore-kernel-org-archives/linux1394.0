Date: Sun, 1 Feb 2009 14:46:58 +0100
From: Guus Sliepen <guus@debian.org>
Subject: GPLed code found in LGPL libraw1394 library
Message-ID: <20090201134658.GR3665@sliepen.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="Sr/1Pkwuhjf1+ztR"
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Kristian Hoegsberg <krh@bitplanet.net>, Dan Dennedy <dan@dennedy.org>

--Sr/1Pkwuhjf1+ztR
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello,

I am the Debian maintainer for the libraw1394 packages. During a routine ch=
eck
performed by Frank Lichtenheld it was found that although the file COPYING.=
LIB
claims the library is LGPL v2.1, some new source files were introduced in
libraw1394 2.0.0 that contain a header claiming the files are GPL v2. The f=
iles
in question are:

src/fw.c
src/fw.h
src/fw-iso.c

According to the header these three files were written by Kristian Hoegsberg
<krh@bitplanet.net>.

If the license of the mentioned file is in error, then Kristian should chan=
ge
the copyright header.  If the license is correct, then the the library as a
whole can only be redistributed under the terms of the GPL v2.  The file
COPYING.LIB should then be updated, and it is possible that some software
previously depending on libraw1394 is not allowed to link to it anymore.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--Sr/1Pkwuhjf1+ztR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkmFp9IACgkQAxLow12M2nuQqgCeI7forpxUkCj8i9Nk7FpjY9Sh
8WEAn1E+v3Uk1zyiwNn+ifuL0grKX3ac
=Wfk2
-----END PGP SIGNATURE-----

--Sr/1Pkwuhjf1+ztR--



