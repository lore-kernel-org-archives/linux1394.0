Date: Sun, 19 Feb 2012 18:05:32 +0100
From: Guus Sliepen <guus@debian.org>
Subject: Re: libraw1394 v2.0.8 released
Message-ID: <20120219170532.GI8347@sliepen.org>
References: <20120219161451.26391422@stein> <20120219165722.GH1261@sliepen.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="HeFlAV5LIbMFYYuh"
Content-Disposition: inline
In-Reply-To: <20120219165722.GH1261@sliepen.org>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

--HeFlAV5LIbMFYYuh
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Feb 19, 2012 at 05:57:22PM +0100, Guus Sliepen wrote:

> > after needless delay, the next stable version 2.0.8 of libraw1394
> > (the Linux legacy programming interface to low-level IEEE 1394 I/O)
> > is out there.
>=20
> Great! When I compiled it I got two warnings, and both warranted a small =
fix. I
> also ran it through cppcheck just to be sure, it found an UTF-8 whitespace
> character where it didn't belong. Patches are attached.

Oops, I seem to have checked the wrong git repository. The patches are agai=
nst
2.0.7, I will prepare new ones that work on 2.0.8.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--HeFlAV5LIbMFYYuh
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAk9BK9wACgkQAxLow12M2nsENACgqJkzV2RG5cUD+Bf+xt+092Et
9w0AnjnFiTZwgBz8Ou6yvmaAXLqn34T4
=TSTN
-----END PGP SIGNATURE-----

--HeFlAV5LIbMFYYuh--



