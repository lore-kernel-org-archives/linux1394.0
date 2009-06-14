Date: Sun, 14 Jun 2009 13:16:10 +0200
From: Guus Sliepen <guus@sliepen.org>
Subject: Re: [PATCH] firewire: core: use more outbound tlabels
Message-ID: <20090614111610.GU6540@sliepen.org>
References: <tkrat.e2bb42d0db655b15@s5r6.in-berlin.de>
	<20090614103656.GT6540@sliepen.org>
	<4A34D871.7030708@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="TG7lY2/6mW/akb80"
Content-Disposition: inline
In-Reply-To: <4A34D871.7030708@s5r6.in-berlin.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--TG7lY2/6mW/akb80
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Jun 14, 2009 at 01:01:05PM +0200, Stefan Richter wrote:

> > But tlabel_mask is an int, so it can only hold 32 bits. Shouldn't it be
> > uint64_t then?
>=20
> Argh, you are right.  Thanks for checking.
>=20
> I totally missed that since I currently only run x86-64 after my x86-32=20
> box died.  I will set up a 32 bit box again but this may take a while...

Ints are 32 bit on both x86_64 and ia32. Only long ints differ in size betw=
een
those two architectures.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--TG7lY2/6mW/akb80
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAko02/oACgkQAxLow12M2ns/BQCgj2NxCttXNt9Nl0DFVBjsp1Eh
+IQAnjQA3im0+4aZ6Ym+/QE7mAKY7b0F
=1d8R
-----END PGP SIGNATURE-----

--TG7lY2/6mW/akb80--



