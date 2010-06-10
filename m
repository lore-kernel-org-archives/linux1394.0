From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: [PATCH 08/16] firewire: add CSR CYCLE_TIME write support
Date: Thu, 10 Jun 2010 20:51:35 +0200
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-9-git-send-email-clemens@ladisch.de>
	<4C112D0A.3010905@s5r6.in-berlin.de>
In-Reply-To: <4C112D0A.3010905@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3220063.oMqUgu9AUl";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201006102051.42364.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

--nextPart3220063.oMqUgu9AUl
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Thursday 10 June 2010 20:20:58 Stefan Richter wrote:
> Clemens Ladisch wrote:
> > The specification requires that CYCLE_TIME is writable so that it can be
> > initialized, so we better implement it.
>=20
> Looks OK.
>=20
> There is a certain danger here with malicious remote nodes though.  Any
> opinions on that?  (Malicious nodes could simply reset the bus all the
> time if they are on an evil trip.  So, maybe an assumption that write
> accesses to CYCLE_TIME are not malicious is acceptable.)

How do you want to stop any remote bus from doing bus resets all the time?=
=20
Probably the only sane (and working) way would be to cut the devices power.=
..

Arnold

--nextPart3220063.oMqUgu9AUl
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkwRNDoACgkQuYLL1cDjHx0l/QCfeEIhoIfI/DmbI6RbKyXUs/zu
UGQAniY+SU2QP6nkWyxALW7FVDGK1jHF
=RDZo
-----END PGP SIGNATURE-----

--nextPart3220063.oMqUgu9AUl--



