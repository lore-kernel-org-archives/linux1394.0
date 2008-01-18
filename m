Message-ID: <47911218.2000404@redhat.com>
Date: Fri, 18 Jan 2008 15:54:48 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] increase management orb reply timeout value
References: <479110E1.3090406@redhat.com>
In-Reply-To: <479110E1.3090406@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig6473B59CB2E00C747375E8E9"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6473B59CB2E00C747375E8E9
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Jarod Wilson wrote:
> The old ieee1394 stack had a management orb reply timeout value of 20s. T=
he
> new stack has a value of 2s. The short timeout doesn't leave time for a f=
air
> number of devices to reply to login requests, particularly when plugged in
> before they're powered up. Simply increasing the limit in the new firewire
> stack gets a fair number of devices working much more reliably.
>=20
> Note that per the spb2 spec, section 7.4.8, its possible for a device's c=
onfig
>  rom to specify a timeout value, but upon inspection, most devices don't,=
 so
> we won't really buy much by spending the cycles to look for it and valida=
te it
> versus having a reasonable timeout we specify ourselves. If anyone comes =
up
> with a device that takes longer than 20 seconds for login, and it says to
> expect that in its config rom, we should definitely revisit, but until th=
en,
> probably not worth the effort.

Self-NAK. As Stefan pointed out, we'll needlessly spend 20s waiting to deli=
ver
logout orbs to devices that might not be present anymore. Gotta split things
up and only do the 20s timeout for logins.

--=20
Jarod Wilson
jwilson@redhat.com



--------------enig6473B59CB2E00C747375E8E9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHkRIYtO+bni+75QMRAs+2AJ4nTpmQjdk70buDN7RSWbS/rg2qIQCeK0eh
peGJfsbE3/mDVs0QI3aU8h8=
=N9u0
-----END PGP SIGNATURE-----

--------------enig6473B59CB2E00C747375E8E9--



