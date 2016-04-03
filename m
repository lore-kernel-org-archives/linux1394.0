Date: Sun, 3 Apr 2016 17:14:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 v2.1.2 released
Message-ID: <20160403171438.38fa8c6d@kant>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/Kik_blc2b44O=Qmf4mfNU7j";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

--Sig_/Kik_blc2b44O=Qmf4mfNU7j
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi all,

a new maintenance release of libraw1394, the legacy programming interface
to low-level IEEE 1394 I/O on Linux, has been pushed to kernel.org now.
Building with some alternative C libraries and with some older build
environments has been fixed.  If you did not encounter build failures with
libraw1394 v2.1.1, you do not need to upgrade to v2.1.2.

------------------------------------------------------------------------

Gitweb:
      https://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git

Git clone:
      git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
      https://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

Tarball:
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.2.tar.gz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.2.tar.xz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.2.tar.s=
ign
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.2.tar.gz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.2.tar.xz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.2.tar.sign

To verify a downloaded tarball, first uncompress from *.tar.gz or
*.tar.xz to *.tar, then run "gpg --verify libraw1394-2.1.2.tar.sign".

------------------------------------------------------------------------

Shortlog and diffstat from v2.1.1 to v2.1.2:

Stefan Richter (1):
      configure.ac, Changelog, NEWS: update to version 2.1.2

Thomas Petazzoni (2):
      Use <stdint.h> types instead of non-standard types
      testlibraw: build the CLOCK_MONOTONIC_RAW test conditionally

 ChangeLog          | 12 ++++++++++++
 NEWS               |  4 ++++
 configure.ac       |  2 +-
 src/fw-iso.c       |  2 +-
 src/fw.c           |  6 +++---
 src/fw.h           |  3 ++-
 tools/testlibraw.c |  2 ++
 7 files changed, 25 insertions(+), 6 deletions(-)

------------------------------------------------------------------------

The commands to build from tarball are typically:
$ tar xfvJ libraw1394-2.1.2.tar.xz
$ cd libraw1394-2.1.2
$ ./configure
$ make
$ sudo make install

Commands to clone and build from the git repo:
$ git clone git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
$ cd libraw1394/
$ autoreconf -fi
$ ./configure
$ make
$ sudo make install

Note, this installs by default to /usr/local/{lib,include,bin}.
If you need to install it elsewhere, use the --prefix option to ./configure.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D=3D----- -=3D-- ---=3D=3D
http://arcgraph.de/sr/

--Sig_/Kik_blc2b44O=Qmf4mfNU7j
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAEBCAAGBQJXATNjAAoJEHnzb7JUXXnQxCkP/ijoPhW1n8Y2+3OnyjUum4vj
R7KFXub80/FSE0Xiu1Flngt/peV+28ukWFNj5hVNMK5DZk0johxBEnxvmnfEB2/a
0AgGcRqxkrWdxQEC4a3+ZN/EQ01mqn/PYanNRCpOfQJuWkP6z43sIQ78aWrAB8D6
Ttkgnz4HqtKW3g3jSBabsAOaXqFhvJI9ivA+oUK5Ieg4SQIHvpppBgE/NZ2g9b97
ptsrjLyPktCYEu+eOAJHfydhDpgG+a5jdiLN58X8zgsYOdgbUwKjMBlZvT87zUPH
1kk+Vjd/4jtbuFeb1+Rn7vCWt4ukbxbPuvqJBLV+F4eiNWY18qZnsMrqZKVihHfZ
si9VbMI+4KtCUMGJILaBMrqAKSab7Xu+7bzKdX77HZR2TPYKwFu/xDUaopT1iO8D
GTPLwknUgw6xa5ppOrjT7TJVjFm5byGHA05/09kQ4ppfdWhrLEzewFECjvyCm5bT
7cytO081Od8lS+R1ZIU2Un61NCJKR/ggptBWpbNLhAGBVK2H60PHXk5+gB3EeQGt
nSv4aHuWrSZcmg2AYK7TMptnHqZuHI2UzdVs2iroS8upTzRXuCnhooG9Jr1MWx2J
HyknQ+Oae5fLCduD+vHnxW23+LZYM7hZmQhU2wuCiFvtH7dbwFhrhFhaFLNWoeA2
r5+gLFVMosbUbOmB0M+S
=mCFf
-----END PGP SIGNATURE-----

--Sig_/Kik_blc2b44O=Qmf4mfNU7j--



