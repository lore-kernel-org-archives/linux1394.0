Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <404CFC88.5090503@bitplanet.net>
References: <20040301041558.GJ1078@phunnypharm.org>
	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>
	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>
	 <404A1C27.6060401@bitplanet.net>
	 <1078633886.2625.62.camel@kino.dennedy.org>
	 <404B1458.8070807@bitplanet.net>
	 <1078674859.26273.11.camel@kino.dennedy.org>
	 <404CFC88.5090503@bitplanet.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-/mBADO4SnedCSP9DxLkC"
Message-Id: <1078841832.26270.149.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 06:35:06 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-/mBADO4SnedCSP9DxLkC
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

An initial version of libiec61883 is now in subversion. The header
iec61883.h roughly describes the interface objectives if not fully
implemented. For DV, I plan an additional interface called the
iec61883_dv_fb_ which will collect DIF blocks and position them to
provide a frame-oriented API.


--=-/mBADO4SnedCSP9DxLkC
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBATdHoRYZi/OsSN+sRAmtdAJ9rcZXpzaMXvEKIMmTZFsl6BRJSDgCglzsF
FmDGevpRyWejKrTMCrH3uSg=
=h9/a
-----END PGP SIGNATURE-----

--=-/mBADO4SnedCSP9DxLkC--




