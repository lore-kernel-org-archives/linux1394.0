Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <404A1C27.6060401@bitplanet.net>
References: <20040301041558.GJ1078@phunnypharm.org>
	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>
	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>
	 <404A1C27.6060401@bitplanet.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-igklZZ3CQSLPhPkRrInP"
Message-Id: <1078633886.2625.62.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  6 20:48:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, dmaas@dcine.com

--=-igklZZ3CQSLPhPkRrInP
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

On Sat, 2004-03-06 at 13:44, Kristian H=F8gsberg wrote:

> Ok, so here's a first snapshot of a userspace audio streamer, based on=20
> the new raw-iso api.
>=20
> 	http://bitplanet.net/libiec61883-0.1.0-tar.gz

to others, the correct URL is
http://bitplanet.net/libiec61883-0.1.0.tar.gz

> I wasn't sure wether to call this libiec61883 or just libamdtp. I've=20
> split out the packetization and timestamp logic out so it should be=20
> usable for mpeg2 and dv transmission as well, but for now it's just=20
> audio.  Also there is no IEC61883-1 plug implementation and it is=20
> transmission only, but I was thinking that we could put this in=20
> Subversion on linux1394.org and then take it from there.
>=20

Great. I have been reviewing it and looking in particular at the
packetization stuff to see what it means for DV and MPEG--I need more
time on that as it is quite different from what we have used.

In the meantime, let's address a few items. First, licensing. You used
the GPL2 version of COPYING. Did you give intentionally choose GPL over
LGPL? I prefer LGPL for this, but I plan to include Dan Maas' MPEG and
DV transmission code, and I believe at one time has stated a preference
for GPL. (Currently, the mpeg transmission code is C++ and will require
some substantial rework, so it will come later than sooner.) So, I hope
Dan can respond with his opinion.

Secondly, I would like to establish a standard prefix for all external
symbols. You used amdtp_, which is rather fitting, but dv_ is used by
libdv and mpeg2_ by libmpeg2. It could be iec61883_ or iec1394_ to
reinforce the 1394-based nature of it?

Third, I saw your comments in ChangeLog. I would like to add an automake
dist-hook so it will perform a 'svn log > ChangeLog' for inclusion in
distribution tarballs.

My plug code will drop in rather cleanly after renaming. The DV and MPEG
capture code will be very easy to integrate as well--just need to settle
on the licensing and name prefix and add callback parameters.=20

+-DRD-+


--=-igklZZ3CQSLPhPkRrInP
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBASqWeRYZi/OsSN+sRAuekAKCZV++UflY87ytOCiBJiLTaRQbYvACgv+7s
eQtSXswaOCcuIXVWVncOrCc=
=ldVi
-----END PGP SIGNATURE-----

--=-igklZZ3CQSLPhPkRrInP--




