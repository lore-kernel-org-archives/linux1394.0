Subject: Re: Which functions to use for iso transfers?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <408D2D48.6070104@key.net>
References: <20040424230638.65552.qmail@web40912.mail.yahoo.com>
	 <408D2D48.6070104@key.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-jZue8e1ExDbqvlrB4258"
Message-Id: <1083034378.1964.62.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 19:55:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-jZue8e1ExDbqvlrB4258
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2004-04-26 at 11:39, Travis Griggs wrote:
> there for historical/bwcompat/archeological reasons. At one time, there=20
> were libraries which used it, but I can't imagine those haven't been=20
> purged by now. It'd be nice to jettison the old stuff :)

There are still popular libraries and applications that require it. It
is not ready to be removed. Only when a libiec61883 release becomes
available and applications can start to adopt it should we remove these
api calls. This provides at least some overlap in kernel and the
libraw1394 releases during the libiec61883 adoption period.


--=-jZue8e1ExDbqvlrB4258
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAjcsKRYZi/OsSN+sRArkSAKCS6GG+0FIDrh4Si3XnDkIMuxN0PQCg0bLp
KOyADf2zVUDbI4rVFdS0jq0=
=U1JH
-----END PGP SIGNATURE-----

--=-jZue8e1ExDbqvlrB4258--




