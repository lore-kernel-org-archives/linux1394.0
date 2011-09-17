Date: Sat, 17 Sep 2011 20:42:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 and libiec61883 backup repositories and tarballs
Message-ID: <20110917204249.3902c539@stein>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/kNzEr/FRmWO.9LvB68rWrS7";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

--Sig_/kNzEr/FRmWO.9LvB68rWrS7
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi all,

since kernel.org is taking an extended time off without any hint when it
will come back, I uploaded copies of the git repositories and of the last
source release tarballs of libraw1394 and libiec61883 to the following
places:

git clone/pull/fetch:
	git://git.user.in-berlin.de/s5r6/libraw1394.git
	git://git.user.in-berlin.de/s5r6/libiec61883.git

gitweb:
	https://redmine.user.in-berlin.de/projects/libraw1394/repository
	https://redmine.user.in-berlin.de/projects/libiec61883/repository

tarballs:
	https://redmine.user.in-berlin.de/projects/libraw1394/files
	https://redmine.user.in-berlin.de/projects/libiec61883/files

All of those are copied from my PC at home, except for
libiec61883-1.2.0.tar.gz which I didn't have anymore but found on the web
from a mirror of ftp.kernel.org.  I compared the contents of this tarball
with the result of "make dist" and it is all well.

Dan also still has got git trees but I don't know whether he has tarballs:

git clone/pull/fetch:
	git://dennedy.org/libraw1394.git
	git://dennedy.org/libiec61883.git

gitweb:
	http://www.dennedy.org/cgi-bin/gitweb.cgi?p=3Ddennedy.org/libraw1394.git
	http://www.dennedy.org/cgi-bin/gitweb.cgi?p=3Ddennedy.org/libiec61883.git

(There is 1 commit and 2 tags more in my libraw1394 repo.)

Alas I have no copy of ieee1394.wiki.kernel.org.  There is also no archive
of it on the web, presumably because robots were not permitted to traverse
wiki.kernel.org.

Furthermore, as noted in my other mail on linux1394-devel, there is also
a transitional git tree for pending IEEE 1394 kernel subsystem patches at
	git://git.user.in-berlin.de/s5r6/linux1394.git

gitweb is not yet available for this kernel repo.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--=3D =3D---=3D
http://arcgraph.de/sr/

--Sig_/kNzEr/FRmWO.9LvB68rWrS7
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iEYEARECAAYFAk506i8ACgkQLjmasfpVluwUeACfSZcjFZgXR48O/WTbO+MKJqsH
inoAn2QjI5OKjA+CqN4Tg8pHYDqPSr5a
=VDD8
-----END PGP SIGNATURE-----

--Sig_/kNzEr/FRmWO.9LvB68rWrS7--



