Date: Sun, 19 Feb 2012 20:59:28 +0100
From: Guus Sliepen <guus@debian.org>
Subject: Re: Small fixes, take two.
Message-ID: <20120219195928.GJ1261@sliepen.org>
References: <20120219161451.26391422@stein> <20120219165722.GH1261@sliepen.org>
	<20120219180050.GJ8347@sliepen.org> <20120219201156.5e24687c@stein>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="v+Mbu5iuT/5Blw/K"
Content-Disposition: inline
In-Reply-To: <20120219201156.5e24687c@stein>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--v+Mbu5iuT/5Blw/K
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Feb 19, 2012 at 08:11:56PM +0100, Stefan Richter wrote:

> > One of them (unchecked return value of read()) was already fixed.
>=20
> Shouldn't an if (len < 0) return -1; still be added?

I don't know. handle_inotify() calls process_inotify_event(), which returns=
 0
in some error conditions. I guess it depends on what errors can happen...
EAGAIN/EINTR can be ignored perhaps, others could be considered fatal. But
would it ever happen that the inotify fd itself goes bad?

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--v+Mbu5iuT/5Blw/K
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAk9BVJ8ACgkQAxLow12M2ns52wCeO61xCbCqK4felLpfHrNv5Vj1
/0QAoJjpvD8bN+RGVPbGbcYUKjI0wLdD
=nPx1
-----END PGP SIGNATURE-----

--v+Mbu5iuT/5Blw/K--



