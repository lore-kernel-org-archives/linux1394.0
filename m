Subject: Re: DAC-100 input control
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <001001c3ef3d$b5d56310$e0c2aa84@fusion>
References: <001001c3ef3d$b5d56310$e0c2aa84@fusion>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-GG6PvnBq+oGQkDWVTyfS"
Message-Id: <1076451149.30987.34.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 14:13:12 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Judd Tracy <jtracy@ist.ucf.edu>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-GG6PvnBq+oGQkDWVTyfS
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2004-02-09 at 13:51, Judd Tracy wrote:
> Does anyone know how to control the input of the dac-100 so that it
> will input from analog?  It defaults to dv when power is applied and I
> cannot be there to press the button every time it boots up.

On most DV-analog converters you can send AV/C Play and Stop commands to
toggle the direction. Try it using dvcont from the libavc1394 package.


--=-GG6PvnBq+oGQkDWVTyfS
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAKVdNRYZi/OsSN+sRAgFfAKCidmmY3WnPayK8N11BYVBsdw/XFwCfYhup
U3v81KnV+NycS8owT3OH5kM=
=Ukjn
-----END PGP SIGNATURE-----

--=-GG6PvnBq+oGQkDWVTyfS--




