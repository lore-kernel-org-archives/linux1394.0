Subject: Re: External Harddrive with oxfw900 does not work with 2.6
From: Fabian Sturm <f@rtfs.org>
In-Reply-To: <1095723465.9299.30.camel@krypton.home.rtfs.org>
References: <1095723465.9299.30.camel@krypton.home.rtfs.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-hc3Z3v40S2XfQL3WE6N+"
Message-Id: <1095774295.9066.2.camel@krypton.home.rtfs.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 21 06:41:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-hc3Z3v40S2XfQL3WE6N+
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Btw. here are two logs with extensive debugging turned on.

The first one is created when I switch on the external case:
Unfortunately it seems not to be complete since the dmesg buffer wraps
around.
  http://www.rtfs.org/ext/files/sbp2.log

The second is created by rmmod sbp2; modprobe sbp2 and shows the smae
error.

  http://www.rtfs.org/ext/files/sbp2_modprobe.log

Maybe a developer can look through it?

Thanks a lot, Fabian

On Tue, 2004-09-21 at 01:37, Fabian Sturm wrote:
> Hi!
>=20
> This mail was first directed to the ieee1394 user mailing list. But
> after some investigation and help from Steve Kinneberg this list seems
> to be more appropriate.


--=-hc3Z3v40S2XfQL3WE6N+
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBBUDBX6/GsByRTM14RAs8zAJ0RgpIGqfjxk85J2SIUPBibgDkINwCgjKPm
YnHP4T+BgzUcfJxbwoL408E=
=VoFz
-----END PGP SIGNATURE-----

--=-hc3Z3v40S2XfQL3WE6N+--




