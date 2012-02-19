Date: Sun, 19 Feb 2012 16:14:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 v2.0.8 released
Message-ID: <20120219161451.26391422@stein>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/WUTc/OTXLDl27nT=DyRiZhu";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

--Sig_/WUTc/OTXLDl27nT=DyRiZhu
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi all,

after needless delay, the next stable version 2.0.8 of libraw1394
(the Linux legacy programming interface to low-level IEEE 1394 I/O)
is out there.  The changes are:

    - Performance improvement:
      Configuration ROM access via raw1394_read() is dramatically faster
      and very robust now.  We read the kernel's Configuration ROM cache
      instead of the actual register of the FireWire device.  This should
      have been implemented already many years ago.

    - Interoperability fix:
      Internally retry raw1394_read/write/lock/lock64() after ack-busy
      response.  Most notably this fixes control of some older Panasonic-
      based camcorders, e.g. Panasonic NV-DX110, Panasonic AG-EZ30, and
      Grundig Scenos DLC 2000.

    - Small bug fixes.

Gitweb:
      https://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git

Git clone:
      git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
      https://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

Tarball:
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.b=
z2
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.gz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.xz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.s=
ign
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.bz2
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.gz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.xz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.8.tar.sign

Due to kernel.org's upload mechanism, the gpg signature *.sign can only be
used to verify the *.tar after unpacking one of the *.tar.{bz2,gz,xz}.

Shortlog and diffstat since v2.0.8:

Peter Hurley (2):
      Reset device fd upon error condition in handle_inotify()
      Process multiple inotify events

Stefan Richter (5):
      redirect Config ROM reads into the kernel's ROM cache
      retry raw1394_read/write/lock/lock64 with delays after ack-busy
      Continue inotify event handling even after failure in one event
      Make a symbol static
      configure.ac, Changelog, NEWS etc.: update to version 2.0.8

 ChangeLog    |   24 ++++++++++
 NEWS         |    9 ++++
 configure.ac |    2 +-
 src/fw.c     |  116 ++++++++++++++++++++++++++++++++++++++++++++++----
 4 files changed, 141 insertions(+), 10 deletions(-)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- --=3D- =3D--=3D=3D
http://arcgraph.de/sr/

--Sig_/WUTc/OTXLDl27nT=DyRiZhu
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAEBAgAGBQJPQRHxAAoJEHnzb7JUXXnQnp4QAM7O1YplaXBQjGcggysIhsnm
yvBnxe93LT7cOi2uGN8KTkxoZB97hQwvn1xtB85RhQkCqplm9HcZ3a+/AkV9vJ7h
VeIuhU+wQ9JJYIi1vRqHPa3oAFa6pmlr5/+O8b/2CNJRlq/AaKSsjeyfAQ3vnQw9
j5h6f1U6XNpP769fmplwaXplTw1l3QxrpWWzJmgadvFydsQrk9Mo3OuOLEDeQfL4
tRFnvI+t88tUlWDzmAW/ao6jn3pgBYOgdfhbyF4JhytVRxYWBkYjpKMyOxmmci6F
UNEhUxPGzeEdyAC3A6j9t91iCiYQRpjvyQq9hJfzzCOy3vXlnDA7MdZCa4ZtYa6H
hK+VyU0QqY15IlwD1a7deA0oiAuBSw4BL8Xq5EB16C/M+i9E1W0gKVocRf/p4Iz/
rpcH41a3aIpRh+BFwWwvZV8zpdjIERLcTbXqN5RYqJkPVdkF7ylSxP/CH3YnxvP1
V7Yl6vufnSLsis1xZLm0QvNndUbTVsDs2Dhvc+Daes6U94emG5fvizwIJWzFrdKQ
2bEdxQy517b41KYzKi11FWMcy+Oxk8NQ1aPSGYkQTTyyfdDgn7phcwtegnWxTlgL
AwgClTlmVX8Akbl103OQvcrE/MX2vo3Iclw8zeZt1/4Ap8RCoN1P8oyJWtieFQj8
DDUN/V+PldrFPQhe+CKI
=yK1j
-----END PGP SIGNATURE-----

--Sig_/WUTc/OTXLDl27nT=DyRiZhu--



