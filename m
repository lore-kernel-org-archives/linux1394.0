From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
Date: Sun, 6 Jun 2010 11:09:28 +0200
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
	<20100605202901.24218.qmail@stuge.se>
In-Reply-To: <20100605202901.24218.qmail@stuge.se>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart6226310.mWJs3jZgJM";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201006061109.34853.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Peter Stuge <peter@stuge.se>

--nextPart6226310.mWJs3jZgJM
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,

On Saturday 05 June 2010 22:29:00 Peter Stuge wrote:
> Stefan Richter wrote:
> > Alas, after the above commits, I still get one of the following types
> > of crashes at jackd shutdown when running on firewire-core and
> > -ohci:
> Does valgrind help if jack and ffado are built with debug symbols?

Valgrind gives jack a very hard time, because inside valgrind there is not=
=20
enough speed to run realtime. (But its possible to run jack+ffado in=20
valgrind/callgrind :-)

You probably mean running inside gdb to get nice backtraces...

Have fun,

Arnold

--nextPart6226310.mWJs3jZgJM
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkwLZcsACgkQuYLL1cDjHx1tegCcCTVdKG34oJk5vurdDNAK0p6f
9+wAn0pdQgoOI4I5yzpz5GF5LZAEf93r
=XM8a
-----END PGP SIGNATURE-----

--nextPart6226310.mWJs3jZgJM--



