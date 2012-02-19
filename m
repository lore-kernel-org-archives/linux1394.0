Date: Sun, 19 Feb 2012 20:11:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Small fixes, take two.
Message-ID: <20120219201156.5e24687c@stein>
In-Reply-To: <20120219180050.GJ8347@sliepen.org>
References: <20120219161451.26391422@stein> <20120219165722.GH1261@sliepen.org>
	<20120219180050.GJ8347@sliepen.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/86tuPig5lwEpaLQ1B3DD6f2";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Guus Sliepen <guus@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--Sig_/86tuPig5lwEpaLQ1B3DD6f2
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

On Feb 19 Guus Sliepen wrote:
> On Sun, Feb 19, 2012 at 05:57:22PM +0100, Guus Sliepen wrote:
> > When I compiled it I got two warnings, and both warranted a small fix.
>=20
> One of them (unchecked return value of read()) was already fixed.

Shouldn't an if (len < 0) return -1; still be added?

> Here are new
> patches that should apply cleanly to the latest git.

Committed and pushed out, thanks.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- --=3D- =3D--=3D=3D
http://arcgraph.de/sr/

--Sig_/86tuPig5lwEpaLQ1B3DD6f2
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAEBAgAGBQJPQUmDAAoJEHnzb7JUXXnQG6EQAJY0P9DmbWbgQMn+45zFPW5R
6eYHY3S1bLqcPBIzBZoKql7ZBSlTmFH/vyJUmbBrdscOmR7NrDMSNy4KuCZo314R
fb6sDLMNRvIK9n3NlSAKbAgY4JiXeoY5w4MXv1yWOoTdj8Cd3fqGcugrS8T0CjM8
5SSHjrAQaoXGvTK3pkeD4xPgvoEq4Wkd/LQDHJ68eEDueRIONJPxYYgCVvFgYOMU
L5aUieUdUbYZa2TVb/tdC7ba5kHEzzRMnGjsspPU4ms/N3poDL53N49e98tsM8Iv
v7p2cuP7e+DEW4C0EURr8lH2FwxdXksBtyYH+aGV17YQeRPRe10fi/pHmxrNr58p
b05DcUIB5CBT5s4w7o8wY/ly8RzQlNO4Haehr/ZbQgbNvfnJGZrjcJ4Sr/dGy7qb
Ru8x/gn9YRWwV0LJYJA1Dq5E+YyU7OUO7esDx6Yl52kfQxtEyDcGMrhHisvvFIrY
UcmdyGahUUq6ryr1ljDXEz96xwFLN0emPzrsXaKVVMu2DoNZtB/jDXFRCdyAbFng
f5SyPk94wGl4pSutzHnxPolhRQs1qaAPsdeRz+ZpO05Bsjcr/VY3BlTTvAZWFv6A
r7PIZC6yyYz/3bqtA68qRKEYXixm1Q5JWM0I5Y3LId1W0MhIvGGDgWpdhT9sas+w
9VRUwnu1mXhoOBC2HvtG
=gbwb
-----END PGP SIGNATURE-----

--Sig_/86tuPig5lwEpaLQ1B3DD6f2--



