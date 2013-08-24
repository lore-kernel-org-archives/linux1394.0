Date: Sat, 24 Aug 2013 13:13:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH RFC libraw1394] Save and restore errno in
	raw1394_new_handle{,_on_port} for legacy applications
Message-ID: <20130824131307.45e5751a@stein>
In-Reply-To: <20130824123418.2f11805c@stein>
References: <CAKx5OMabs34LxGbCT2HmO2BDSubbB4YfZehEj5WE1U9_jRWJbg@mail.gmail.com>
	<20130824115735.71a579d5@stein>
	<CAKx5OMaUKB5M6vq54-9i-kcyvAtGoeguKK5Ou4pdK3AbLQZicg@mail.gmail.com>
	<20130824123418.2f11805c@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Since dual-stack capability was added to libraw1394, raw1394_new_handle()
and raw1394_new_handle_on_port() began to alter errno even when succeeding.
This breaks old application code which contains the bug of checking for
failure in errno rather than in the return code of said functions, or
similar bugs with wrong assumptions about errno.

While those applications should be fixed, it may not always be possible or
feasible to do so.  Hence add a workaround to libraw1394 which saves and
restores errno in said two functions.

>From a superficial review of dispatch.c, it seems that these two functions
are the only ones where such a workaround may be needed.  However, this may
not be true if any fw_XYZ() function implementation differs from the
counterpart ieee1394_XYZ() function in the way that the former alters errno
during successful execution while the latter does not.  To be clear,
altering errno in absence of failure is absolutely allowed in library code
(except for signal handlers), yet it may be unexpected and be perceived as
a library or kernel regression if the application client code is buggy in
this regard.

Reported-by: Vladimir Romanov <blueboar2@gmail.com>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
I pushed this and the previous patch out to the "testing" branch at
kernel.org's libraw1394.git.  However, I would like to receive review
comments from fellow linux1394-devel readers, especially on this patch.

 src/dispatch.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/src/dispatch.c b/src/dispatch.c
index 10d1939..0edfd6d 100644
--- a/src/dispatch.c
+++ b/src/dispatch.c
@@ -28,11 +28,14 @@ raw1394handle_t raw1394_new_handle(void)
 	fw_handle_t fw_handle;
 	raw1394handle_t handle;
 	struct raw1394_portinfo port;
+	int errno_bak;
=20
 	handle =3D (raw1394handle_t) malloc(sizeof(struct raw1394_handle));
 	if (!handle)
 		return NULL;
=20
+	errno_bak =3D errno; /* workaround for faulty legacy applications */
+
 	ieee1394_handle =3D ieee1394_new_handle();
 	if (!ieee1394_handle)
 		goto try_fw;
@@ -44,6 +47,8 @@ raw1394handle_t raw1394_new_handle(void)
 	}
 	ieee1394_destroy_handle(ieee1394_handle);
 try_fw:
+	errno =3D errno_bak;
+
 	fw_handle =3D fw_new_handle();
 	if (fw_handle) {
 		handle->is_fw =3D 1;
@@ -72,11 +77,14 @@ raw1394handle_t raw1394_new_handle_on_port(int port)
 	ieee1394handle_t ieee1394_handle;
 	fw_handle_t fw_handle;
 	raw1394handle_t handle;
+	int errno_bak;
=20
 	handle =3D (raw1394handle_t) malloc(sizeof(struct raw1394_handle));
 	if (!handle)
 		return NULL;
=20
+	errno_bak =3D errno; /* workaround for faulty legacy applications */
+
 	ieee1394_handle =3D ieee1394_new_handle_on_port(port);
 	if (ieee1394_handle) {
 		handle->is_fw =3D 0;
@@ -84,6 +92,8 @@ raw1394handle_t raw1394_new_handle_on_port(int port)
 		return handle;
 	}
=20
+	errno =3D errno_bak;
+
 	fw_handle =3D fw_new_handle_on_port(port);
 	if (fw_handle) {
 		handle->is_fw =3D 1;

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D =3D--- =3D=3D---
http://arcgraph.de/sr/



