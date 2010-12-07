From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: Issue with firewire from 2.6.35.9 to 2.6.36.1
Date: Tue, 7 Dec 2010 09:50:11 +0100
References: <1291592226.7134.1.camel@pheuri.wyrms.net>
	<1291673087.4022.2.camel@pheuri.wyrms.net>
	<20101207092735.48b82c40@stein>
In-Reply-To: <20101207092735.48b82c40@stein>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1335574.htun2Rqrpx";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201012070950.15866.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--nextPart1335574.htun2Rqrpx
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Tuesday 07 December 2010 09:27:35 Stefan Richter wrote:
> On Dec 06 Robin Cook wrote:
> > 07:00.0 FireWire (IEEE 1394) [0c00]: VIA Technologies, Inc. VT6315 Seri=
es
> > Firewire Controller [1106:3403]
> >=20
> > The modprobe firewire-ohci quirks=3D17 worked to get the devices being
> > created again.
>=20
> I wonder which of our options is preferable:
>   - Change fw-ohci from MSI blacklisting to whitelisting.  Agere FW643
>     rev 07 is the only chip that can be whitelisted.
>   - Simply drop MSI support altogether.

If it enhances performance on the agere and maybe some future chips too, go=
=20
for white-listing.

Have fun,

Arnold

--nextPart1335574.htun2Rqrpx
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkz99UQACgkQuYLL1cDjHx3qKwCePv8ehL3MePndxMahWXjdXe8J
xjUAnjwAhBB5/sbK8ovMGegMbLwxfHlb
=X348
-----END PGP SIGNATURE-----

--nextPart1335574.htun2Rqrpx--



