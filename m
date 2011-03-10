From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
Date: Thu, 10 Mar 2011 22:31:28 +0100
References: <20110224180418.GE31519@redhat.com> <4D779567.6090608@ladisch.de>
	<20110310202517.GA24949@redhat.com>
In-Reply-To: <20110310202517.GA24949@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2039373.zBTDHLo6NY";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201103102231.33800.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--nextPart2039373.zBTDHLo6NY
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Thursday 10 March 2011 21:25:17 Jay Fenlason wrote:
> Once it went all static-y nothing could output coherent sound to my
> FireWave, not even my gstreamer plugin.  My guess is that the firmware
> on the device decided that it was time to take a breather.
> Power-cycling the FireWave made it start working again.
>=20
> I'm going to chalk this up as a hardware glitch.

Is there any number-size correlating with the usage time? Like running fine=
 for=20
UINT32_MAX seconds but then fail on wrap-around?

Have fun,

Arnold

--nextPart2039373.zBTDHLo6NY
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAk15QzEACgkQuYLL1cDjHx0USQCfQwE9+ZZ3ZNYN6VOfmRl9qVJ+
NsEAnAqby24dfXxX7SnTOp4p2qIuKo6i
=NBQ2
-----END PGP SIGNATURE-----

--nextPart2039373.zBTDHLo6NY--



