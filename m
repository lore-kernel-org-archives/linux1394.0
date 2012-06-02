Date: Sat, 2 Jun 2012 17:52:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 v2.0.9 released
Message-ID: <20120602175243.23225b2a@stein>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/wTqa1vQ5U9tGd=HDBt4ujiG";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

--Sig_/wTqa1vQ5U9tGd=HDBt4ujiG
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Dear all,

another stable sub-release of libraw1394 (the Linux legacy programming
interface to low-level IEEE 1394 I/O) is now available.  The changes:

  - Fix that raw1394_iso_recv_flush() did not have any effect when running
    on firewire-core alias juju kernel drivers.  Requires kernel 3.4 or
   later.
  - Remove build-time dependency on linux-headers.  Before, if too old
    kernel headers were present on the build system, features and fixes
    would be silently omitted from the build.
  - Remove --with-fw-dir configure switch which is no longer useful.
  - Janitorial fixes.

Gitweb:
      https://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git

Git clone:
      git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
      https://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

Tarball:
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.b=
z2
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.gz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.xz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.s=
ign
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.bz2
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.gz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.xz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.9.tar.sign

To verify a downloaded tarball, first uncompress from one of the
*.tar.{bz2,gz,xz} to *.tar, then run "gpg --verify libraw1394-2.0.9.tar.sig=
n".

Shortlog and diffstat from v2.0.8 to v2.0.9:

Clemens Ladisch (1):
      Implement raw1394_iso_recv_flush() on Juju

Guus Sliepen (2):
      Remove UTF-8 whitespace.
      Fix incorrect use of =3D=3D instead of =3D.

Stefan Richter (4):
      Add firewire-{cdev,constants}.h from Linux v3.4
      Include local firewire-*.h instead of system-wide <linux/firewire-*.h>
      Remove unused code
      configure.ac, Changelog, NEWS etc.: update to version 2.0.9

 ChangeLog                |   18 ++
 NEWS                     |   10 +
 configure.ac             |    9 +-
 src/Makefile.am          |   11 +-
 src/firewire-cdev.h      | 1038 ++++++++++++++++++++++++++++++++++++++++++=
++++
 src/firewire-constants.h |   92 ++++++
 src/fw-iso.c             |   10 +-
 src/fw.c                 |   66 +----
 src/fw.h                 |    4 +-
 src/readwrite.c          |    2 +-
 10 files changed, 1177 insertions(+), 83 deletions(-)
 create mode 100644 src/firewire-cdev.h
 create mode 100644 src/firewire-constants.h

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D=3D- ---=3D-
http://arcgraph.de/sr/

--Sig_/wTqa1vQ5U9tGd=HDBt4ujiG
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAEBAgAGBQJPyjbZAAoJEHnzb7JUXXnQLEwQAJnRAVLpBYBUFXyc4on1F7Kr
Uosrh2cge1Xix81kuKe3Uasrx90nwxL9E2V/GBXk2D5Ftp7dvJwA71Y0681Sd8k1
Tqn9B+vJ9kuHh6r9ZF6x2rlUXQ40yqi//2PCMZQZ7U1tczCYXVaDVTCkpVpfACCQ
/cNTSmOFegGGkFtz3AeifZlX16RDV/n+7FlspCDexd++Q/a15Pi5MRSa7bGn7vl7
j2nl3osV7M5ik5zxUDwkWnDyo4Lb+zXh6GGHi2YdGLObZuxuPiayfT1G62RXjz+G
edMHJov3s4Ruhpj99fE+FyCNWl8QzNThEgYPCPXbD3MVzI6Ed3IdVTiKita0w5hI
NTdt1VYkRAxGNCpOv7McVJYoQT5tw0eYv8z5b59XeJW3U4Z+4QReIP1VeOSh02Po
h5wFSQDH+tbDh1v9tyeDOVAQS/XsSDXi0T9VHFzGKoM9K4111pTnQ3CMThdVB3H4
lF+28C1KgW/HTEL1fnQGCTa1CurNSgC1R0p82pXkBwJKQSSX8pxDWQzRXT68JCgp
533pbYYHmtMNcFhM6XYoYCtZaYsFRY9lRqb8eaVYxoD83BRAJc1K4GWsT+cYSgOC
9+g+l28+QGNyMeLsC+EKeO6wSuVuxuIucSFdd4CF6egfu2UeAK/1OjVZlvJTo3ZN
01js1sCRGLI8nmrnY153
=yolG
-----END PGP SIGNATURE-----

--Sig_/wTqa1vQ5U9tGd=HDBt4ujiG--



