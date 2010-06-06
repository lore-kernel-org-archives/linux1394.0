Message-ID: <20100606091343.24876.qmail@stuge.se>
Date: Sun, 6 Jun 2010 11:13:43 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
	<20100605202901.24218.qmail@stuge.se>
	<201006061109.34853.arnold@arnoldarts.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="ZGiS0Q5IWpPtfppv"
Content-Disposition: inline
In-Reply-To: <201006061109.34853.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--ZGiS0Q5IWpPtfppv
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Arnold Krille wrote:
> > > Alas, after the above commits, I still get one of the following types
> > > of crashes at jackd shutdown when running on firewire-core and
> > > -ohci:
> > Does valgrind help if jack and ffado are built with debug symbols?
>=20
> Valgrind gives jack a very hard time, because inside valgrind there
> is not enough speed to run realtime.

Since the error happens on shutdown, maybe that does not matter.


> (But its possible to run jack+ffado in valgrind/callgrind :-)
>=20
> You probably mean running inside gdb to get nice backtraces...

No, I mean valgrind/memcheck, in order to get information about what
is actually located at the memory addresses.


//Peter

--ZGiS0Q5IWpPtfppv
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)

iD8DBQFMC2bHhR3Q0dhIfEgRAnGEAKDAEZ8RTKvJi2TxL4Qk1ZkJgSiU0QCg7gTV
jMWfOIWrmKFa46cTF1NBsd4=
=cmZO
-----END PGP SIGNATURE-----

--ZGiS0Q5IWpPtfppv--



