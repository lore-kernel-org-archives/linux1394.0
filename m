Date: Tue, 28 Apr 2015 23:57:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 v2.1.1 released
Message-ID: <20150428235739.27043952@kant>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/uDpNNYKpQ+Y=RSlq0V_xo=+";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

--Sig_/uDpNNYKpQ+Y=RSlq0V_xo=+
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi all,

it has been too long a wait, but a new bugfix release of libraw1394,
the legacy programming interface to low-level IEEE 1394 I/O on Linux,
is available at last.  The changes:

- Fix backwards moving cycle timer in isochronous transmit.
  The problem has been observed with audio I/O on different systems.
- Fix crash with SIGBUS on SPARC and similar architectures.
- Fix memory leak in address range mapping response handler.
- Fix errno reporting to applications which relied on behavior of
  libraw1394 1.x.
- Fix errno checking in the dumpiso and sendiso example programs.
- Minor documentation improvement.

------------------------------------------------------------------------

Gitweb:
      https://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git

Git clone:
      git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
      https://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

Tarball:
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.1.tar.gz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.1.tar.xz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.1.tar.s=
ign
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.1.tar.gz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.1.tar.xz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.1.1.tar.sign

To verify a downloaded tarball, first uncompress from *.tar.gz or
*.tar.xz to *.tar, then run "gpg --verify libraw1394-2.1.1.tar.sign".

------------------------------------------------------------------------

Shortlog and diffstat from v2.1.0 to v2.1.1:

Aaro Koskinen (1):
      Align fw_handle buffer for 64-bit access

Jonathan Woithe (1):
      Prevent requests for previously provided iso tx packets

Lee Cewd (1):
      Fix memory leak in response handler

Stefan Richter (4):
      Documentation improvement: return code of raw1394_read_cycle_timer{,_=
and_clock}
      tools: Fix startup of dumpiso and sendiso on juju
      Save and restore errno in raw1394_new_handle{,_on_port} for legacy ap=
plications
      configure.ac, Changelog, NEWS: update to version 2.1.1

 ChangeLog       | 26 ++++++++++++++++++++++++++
 NEWS            | 10 ++++++++++
 configure.ac    |  2 +-
 src/dispatch.c  | 10 ++++++++++
 src/fw-iso.c    |  4 ++--
 src/fw.c        |  8 +++++---
 src/fw.h        |  2 +-
 src/raw1394.h   |  2 +-
 tools/dumpiso.c |  8 ++++----
 tools/sendiso.c |  7 ++++---
 10 files changed, 64 insertions(+), 15 deletions(-)

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D -=3D-- =3D=3D=3D--
http://arcgraph.de/sr/

--Sig_/uDpNNYKpQ+Y=RSlq0V_xo=+
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAEBAgAGBQJVQAJYAAoJEHnzb7JUXXnQ8sEP/2kILBV1lxrtYrF8mgGkDeAB
KzShA9WN6R2+GNmp/OiblAmR6/cflFokly8PcwD/phHc76Ykfb3k3DE+IkO0xWlK
7rz56Y48Bols+7gogZbD3qx+a6UoWy6yPxanfTUl21lH8cs05zZwk0BuiZBYJr72
42XKh1Dp9006OYLFmVjuRqFiNv9GiPkKAG5aLjKcdfSLvuUx4rmbUU293RTdKFnD
H1mg/5bjRLWLLFFJAVvXz7Q0UsYd9SHEAQo9p32UTk+Dr45ghjkq2Q1qvriTPLCN
ZW+SWo4h4p4dpBTW/7c/vCxi7An8PLScc3b9+bNL032je45wzj6g8pU812Z4ZmVg
6X/TRG1WGw12ZSn5/zqbbizjYGqOxdUZPs2wUWeZp2pAeB6RJjMa0wtp3E60RCm2
AxivOP21DKGOaifKfUzAHFHLjCSORnaRmWZvvVrBTGrbTHi57wZF1bjmr8rqSDNG
uXEPjsgq3M+uDEdQNab+x7lB8dRQfk4he+ThxcUHxykHQOKHMgSoSGvgxAjGplA5
YQEPwqMdibJ1ur4hjMpOobPat3EnB8xNiMzIVTWhiu2H7DnPrdm7ctUh5rax8/ky
nerioqLYicrcNjK8pZkKoyiUqpoWTvfAk0o98++ucvrGQyXO5fVJiMINzcDdgyqH
9lW8IxRvn3fewxn1Dx4X
=ez8m
-----END PGP SIGNATURE-----

--Sig_/uDpNNYKpQ+Y=RSlq0V_xo=+--



