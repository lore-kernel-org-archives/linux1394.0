Subject: Re: amdtp streaming problem
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040420092444.1eca543f.hvilleneuve@cvds.com>
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
	 <20040420092444.1eca543f.hvilleneuve@cvds.com>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-9SU7oksAQLuSvUm/XQDL"
Message-Id: <1083034358.1923.60.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 19:54:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-9SU7oksAQLuSvUm/XQDL
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2004-04-20 at 09:24, Hugo Villeneuve wrote:
> Hi,
>=20
> 	From what you describe, I think we may have the same problem. But, if th=
e amdtp driver suffered from unsufficient
>  packet feeding, my guess is that I should see a message like "sample und=
erflow" (which I have seen in the past, but not this time). Anyway, thank-y=
ou for the workaround.
>=20

I just caught the tail end of this, and in a hurry to catch up to the
original problem. However, I suggest you get libiec61883 from
linux1394.org Subversion repository for the new way to transmit amdtp.
Feel free to add reception and submit a patch.


--=-9SU7oksAQLuSvUm/XQDL
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAjcr2RYZi/OsSN+sRApD9AKCZ10v4K2ik2xptN/CRL3XblEpsEQCgmJ3S
rnNnInDNKd3fhjVjYppRNvc=
=FLzG
-----END PGP SIGNATURE-----

--=-9SU7oksAQLuSvUm/XQDL--




