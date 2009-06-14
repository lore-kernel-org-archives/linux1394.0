Date: Sun, 14 Jun 2009 13:28:17 +0200
From: Guus Sliepen <guus@sliepen.org>
Subject: Re: [PATCH] firewire: core: use more outbound tlabels
Message-ID: <20090614112817.GV6540@sliepen.org>
References: <tkrat.e2bb42d0db655b15@s5r6.in-berlin.de>
	<20090614103656.GT6540@sliepen.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="kjzasy1UhXmRStS5"
Content-Disposition: inline
In-Reply-To: <20090614103656.GT6540@sliepen.org>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--kjzasy1UhXmRStS5
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Jun 14, 2009 at 12:36:56PM +0200, Guus Sliepen wrote:

> >  	card->tlabel_mask |=3D (1 << tlabel);
>=20
> But tlabel_mask is an int, so it can only hold 32 bits. Shouldn't it be
> uint64_t then?

Another subtle problem is that the constant 1 is of type int itself, the re=
sult
after the shift operator still has type int. To get correct behaviour, you
should use a 64 bit constant:

	card->tlabel_mask |=3D (1UL << tlabel);

I see a lot of shift operations in the firewire code, there could be other
places where similar problems occur.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--kjzasy1UhXmRStS5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAko03tEACgkQAxLow12M2nuVyQCfXRetAEGsNKeWrkWoqrAaJVD0
oy4AnjYUWoBeGot2Gbe94+qrXIMR65lt
=eJyX
-----END PGP SIGNATURE-----

--kjzasy1UhXmRStS5--



