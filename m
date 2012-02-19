Date: Sun, 19 Feb 2012 17:57:22 +0100
From: Guus Sliepen <guus@debian.org>
Subject: Re: libraw1394 v2.0.8 released
Message-ID: <20120219165722.GH1261@sliepen.org>
References: <20120219161451.26391422@stein>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="0UhZIN3Sa23/ILEd"
Content-Disposition: inline
In-Reply-To: <20120219161451.26391422@stein>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--0UhZIN3Sa23/ILEd
Content-Type: multipart/mixed; boundary="WoqaC9TUMqqIOlla"
Content-Disposition: inline

--WoqaC9TUMqqIOlla
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Feb 19, 2012 at 04:14:51PM +0100, Stefan Richter wrote:

> after needless delay, the next stable version 2.0.8 of libraw1394
> (the Linux legacy programming interface to low-level IEEE 1394 I/O)
> is out there.

Great! When I compiled it I got two warnings, and both warranted a small fi=
x. I
also ran it through cppcheck just to be sure, it found an UTF-8 whitespace
character where it didn't belong. Patches are attached.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--WoqaC9TUMqqIOlla
Content-Type: text/x-diff; charset=iso-8859-1
Content-Disposition: attachment; filename="0001-Remove-UTF-8-whitespace.patch"
Content-Transfer-Encoding: quoted-printable

=46rom 37b600ee078225d0a009f7787b3f61cc419f9e59 Mon Sep 17 00:00:00 2001
=46rom: Guus Sliepen <guus@debian.org>
Date: Sun, 19 Feb 2012 17:56:37 +0100
Subject: [PATCH 1/3] Remove UTF-8 whitespace.

Found by cppcheck.
---
 src/readwrite.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/readwrite.c b/src/readwrite.c
index e86f70b..003d280 100644
--- a/src/readwrite.c
+++ b/src/readwrite.c
@@ -33,7 +33,7 @@
 #if HAVE_VALGRIND_VALGRIND_H
 # include <valgrind/memcheck.h>
 # ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
-# =A0define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
+#  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
 # endif
 #else
 # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
--=20
1.7.9


--WoqaC9TUMqqIOlla
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment;
	filename="0002-Return-an-error-in-handle_inotify-if-event-struct-co.patch"
Content-Transfer-Encoding: quoted-printable

=46rom 1fde8d022c6e489b04bad22c52520c7526b863fc Mon Sep 17 00:00:00 2001
=46rom: Guus Sliepen <guus@debian.org>
Date: Sun, 19 Feb 2012 17:59:45 +0100
Subject: [PATCH 2/3] Return an error in handle_inotify() if event struct
 could not be read.

---
 src/fw.c |    2 ++
 1 files changed, 2 insertions(+), 0 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index baa3e93..b42fe5e 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -372,6 +372,8 @@ handle_inotify(raw1394handle_t handle, struct epoll_clo=
sure *ec,
=20
 	event =3D (struct inotify_event *) fwhandle->buffer;
 	len =3D read(fwhandle->inotify_fd, event, BUFFER_SIZE);
+	if (len < 0)
+		return -1;
 	if (!(event->mask & IN_CREATE))
 		return -1;
 	if (!is_fw_device_name(event->name))
--=20
1.7.9


--WoqaC9TUMqqIOlla
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment;
	filename="0003-Fix-incorrect-use-of-instead-of.patch"
Content-Transfer-Encoding: quoted-printable

=46rom 103bce5369c46f6126b0a732b4188e61d494ec3a Mon Sep 17 00:00:00 2001
=46rom: Guus Sliepen <guus@debian.org>
Date: Sun, 19 Feb 2012 18:00:28 +0100
Subject: [PATCH 3/3] Fix incorrect use of =3D=3D instead of =3D.

---
 src/fw.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index b42fe5e..bf934a4 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -834,7 +834,7 @@ handle_arm_request(raw1394handle_t handle, struct addre=
ss_closure *ac,
=20
 	rrb =3D malloc(sizeof *rrb + in_length + response.length);
 	if (rrb =3D=3D NULL) {
-		errno =3D=3D ENOMEM;
+		errno =3D ENOMEM;
 		return -1;
 	}
=20
--=20
1.7.9


--WoqaC9TUMqqIOlla--

--0UhZIN3Sa23/ILEd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAk9BKfIACgkQAxLow12M2nupIgCfdtBH8IrbRDxR2XFyBqPrjazQ
f6cAn2J3PZVeR7miQiE7ugcbJ/BNrDPR
=B7ZW
-----END PGP SIGNATURE-----

--0UhZIN3Sa23/ILEd--



