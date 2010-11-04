Sender: =?UTF-8?Q?Cristian_Rodr=C3=ADguez?= <cr@cristianrodriguez.net>
From: =?UTF-8?q?Cristian=20Rodr=C3=ADguez?= <cristian.rodriguez@opensuse.org>
Subject: [PATCH] Support GCC >=4 Visibility features
Date: Wed,  3 Nov 2010 22:21:07 -0300
Message-Id: <1288833667-26403-1-git-send-email-cristian.rodriguez@opensuse.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org, =?UTF-8?q?Cristian=20Rodr=C3=ADguez?= <cristian.rodriguez@opensuse.org>


Signed-off-by: Cristian Rodríguez <cristian.rodriguez@opensuse.org>
---
 Makefile.am            |    1 +
 configure.ac           |    8 +-
 examples/Makefile.am   |    2 +-
 m4/visibility.m4       |   52 ++++++++++++++
 src/Makefile.am        |    7 +-
 src/iec61883-private.h |    2 +
 src/iec61883.h         |  181 +++++++++++++++++++++++++++++++++++++++++++++++-
 7 files changed, 243 insertions(+), 10 deletions(-)
 create mode 100644 m4/visibility.m4

diff --git a/Makefile.am b/Makefile.am
index d100940..8bccf69 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -1,5 +1,6 @@
 # process this file with automake to create a Makefile.in
 
+ACLOCAL_AMFLAGS = -I m4
 SUBDIRS        = src examples
 
 aclocaldir     = @datadir@/aclocal
diff --git a/configure.ac b/configure.ac
index a1f186f..b04bb6f 100644
--- a/configure.ac
+++ b/configure.ac
@@ -3,16 +3,16 @@
 AC_INIT(Makefile.am)
 AM_INIT_AUTOMAKE(libiec61883, 1.2.0)
 AM_CONFIG_HEADER(config.h)
-
+AC_CONFIG_MACRO_DIR([m4])
 AC_PROG_CC
+#for _GNU_SOURCE
+AC_USE_SYSTEM_EXTENSIONS
 AM_PROG_LIBTOOL
 AC_PROG_INSTALL
-
 AC_C_CONST
 AC_C_BIGENDIAN
-
-AC_DEFINE(_GNU_SOURCE, 1, [Enable GNU extensions of glibc, notably large file support])
 AC_SYS_LARGEFILE
+gl_VISIBILITY
 
 PKG_CHECK_MODULES(LIBRAW1394, libraw1394 >= 1.2.1)
 
diff --git a/examples/Makefile.am b/examples/Makefile.am
index 91c79c6..c3689fe 100644
--- a/examples/Makefile.am
+++ b/examples/Makefile.am
@@ -13,5 +13,5 @@ plugctl_SOURCES = plugctl.c
 
 INCLUDES = @LIBRAW1394_CFLAGS@
 LDADD    = ../src/libiec61883.la @LIBRAW1394_LIBS@
-
+AM_CFLAGS = $(CFLAG_VISIBILITY)
 MAINTAINERCLEANFILES = Makefile.in
diff --git a/m4/visibility.m4 b/m4/visibility.m4
new file mode 100644
index 0000000..2ff6330
--- /dev/null
+++ b/m4/visibility.m4
@@ -0,0 +1,52 @@
+# visibility.m4 serial 1 (gettext-0.15)
+dnl Copyright (C) 2005 Free Software Foundation, Inc.
+dnl This file is free software; the Free Software Foundation
+dnl gives unlimited permission to copy and/or distribute it,
+dnl with or without modifications, as long as this notice is preserved.
+
+dnl From Bruno Haible.
+
+dnl Tests whether the compiler supports the command-line option
+dnl -fvisibility=hidden and the function and variable attributes
+dnl __attribute__((__visibility__("hidden"))) and
+dnl __attribute__((__visibility__("default"))).
+dnl Does *not* test for __visibility__("protected") - which has tricky
+dnl semantics (see the 'vismain' test in glibc) and does not exist e.g. on
+dnl MacOS X.
+dnl Does *not* test for __visibility__("internal") - which has processor
+dnl dependent semantics.
+dnl Does *not* test for #pragma GCC visibility push(hidden) - which is
+dnl "really only recommended for legacy code".
+dnl Set the variable CFLAG_VISIBILITY.
+dnl Defines and sets the variable HAVE_VISIBILITY.
+
+AC_DEFUN([gl_VISIBILITY],
+[
+  AC_REQUIRE([AC_PROG_CC])
+  CFLAG_VISIBILITY=
+  HAVE_VISIBILITY=0
+  if test -n "$GCC"; then
+    AC_MSG_CHECKING([for simple visibility declarations])
+    AC_CACHE_VAL(gl_cv_cc_visibility, [
+      gl_save_CFLAGS="$CFLAGS"
+      CFLAGS="$CFLAGS -fvisibility=hidden"
+      AC_TRY_COMPILE(
+        [extern __attribute__((__visibility__("hidden"))) int hiddenvar;
+         extern __attribute__((__visibility__("default"))) int exportedvar;
+         extern __attribute__((__visibility__("hidden"))) int hiddenfunc (void);
+         extern __attribute__((__visibility__("default"))) int exportedfunc (void);],
+        [],
+        gl_cv_cc_visibility=yes,
+        gl_cv_cc_visibility=no)
+      CFLAGS="$gl_save_CFLAGS"])
+    AC_MSG_RESULT([$gl_cv_cc_visibility])
+    if test $gl_cv_cc_visibility = yes; then
+      CFLAG_VISIBILITY="-fvisibility=hidden"
+      HAVE_VISIBILITY=1
+    fi
+  fi
+  AC_SUBST([CFLAG_VISIBILITY])
+  AC_SUBST([HAVE_VISIBILITY])
+  AC_DEFINE_UNQUOTED([HAVE_VISIBILITY], [$HAVE_VISIBILITY],
+    [Define to 1 or 0, depending whether the compiler supports simple visibility declarations.])
+])
diff --git a/src/Makefile.am b/src/Makefile.am
index 19b06e5..e54388f 100644
--- a/src/Makefile.am
+++ b/src/Makefile.am
@@ -4,9 +4,9 @@ lib_LTLIBRARIES = libiec61883.la
 INCLUDES =					\
 	@LIBRAW1394_CFLAGS@
 
-libiec61883_la_LDFLAGS =					\
-	@LIBRAW1394_LIBS@					\
-	-version-info @lt_current@:@lt_revision@:@lt_age@
+libiec61883_la_LDFLAGS = -version-info @lt_current@:@lt_revision@:@lt_age@
+
+libiec61883_la_LIBADD = @LIBRAW1394_LIBS@
 
 libiec61883_la_SOURCES = \
 	cip.c \
@@ -27,3 +27,4 @@ libiec61883_la_SOURCES = \
 pkginclude_HEADERS = iec61883.h
 
 MAINTAINERCLEANFILES = Makefile.in
+AM_CFLAGS = $(CFLAG_VISIBILITY)
diff --git a/src/iec61883-private.h b/src/iec61883-private.h
index 7601bfb..14e7897 100644
--- a/src/iec61883-private.h
+++ b/src/iec61883-private.h
@@ -414,6 +414,7 @@ struct iec61883_iPCR {
  * This function handles bus to host endian conversion. It returns 0 for 
  * suceess or -1 for error (errno available).
  **/
+IEC61883_API
 int
 iec61883_plug_get(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t *value);
 
@@ -430,6 +431,7 @@ iec61883_plug_get(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t *value)
  * This function handles host to bus endian conversion. It returns 0 for success
  * or -1 for error (errno available).
  **/
+IEC61883_API
 int
 iec61883_plug_set(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t value);
 
diff --git a/src/iec61883.h b/src/iec61883.h
index 923c117..2d954ba 100644
--- a/src/iec61883.h
+++ b/src/iec61883.h
@@ -23,6 +23,12 @@
 #include <libraw1394/raw1394.h>
 #include <endian.h>
 
+#ifdef HAVE_VISIBILITY
+#define IEC61883_API __attribute__((__visibility__("default")))
+#else
+#define IEC61883_API
+#endif
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -111,6 +117,8 @@ typedef int
  * Returns: 
  * A pointer to an iec61883_amdtp object upon success or NULL on failure.
  **/
+
+IEC61883_API
 iec61883_amdtp_t
 iec61883_amdtp_xmit_init(raw1394handle_t handle,
 		int rate, int format, int sample_format, int mode, int dimension,
@@ -125,6 +133,8 @@ iec61883_amdtp_xmit_init(raw1394handle_t handle,
  * Returns: 
  * A pointer to an iec61883_amdtp object upon success or NULL on failure.
  **/
+
+IEC61883_API
 iec61883_amdtp_t
 iec61883_amdtp_recv_init(raw1394handle_t handle,
 		iec61883_amdtp_recv_t put_data, void *callback_data);
@@ -134,6 +144,8 @@ iec61883_amdtp_recv_init(raw1394handle_t handle,
  * @amdtp: pointer to iec61883_amdtp object
  * @channel: the isochronous channel number to use
  **/ 
+
+IEC61883_API
 int
 iec61883_amdtp_xmit_start(iec61883_amdtp_t amdtp, int channel);
 
@@ -141,6 +153,8 @@ iec61883_amdtp_xmit_start(iec61883_amdtp_t amdtp, int channel);
  * iec61883_amdtp_xmit_stop - stop transmission of AMDTP
  * @amdtp: pointer to iec61883_amdtp object
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_xmit_stop(iec61883_amdtp_t amdtp);
 
@@ -148,7 +162,9 @@ iec61883_amdtp_xmit_stop(iec61883_amdtp_t amdtp);
  * iec61883_amdtp_recv_start - start reception of AMDTP
  * @amdtp: pointer to iec61883_amdtp object
  * @channel: the isochronous channel number to use
- **/ 
+ **/
+
+IEC61883_API
 int
 iec61883_amdtp_recv_start(iec61883_amdtp_t amdtp, int channel);
 
@@ -156,6 +172,8 @@ iec61883_amdtp_recv_start(iec61883_amdtp_t amdtp, int channel);
  * iec61883_amdtp_recv_stop - stop reception of AMDTP
  * @amdtp: pointer to iec61883_amdtp object
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_recv_stop(iec61883_amdtp_t amdtp);
 
@@ -163,6 +181,8 @@ iec61883_amdtp_recv_stop(iec61883_amdtp_t amdtp);
  * iec61883_amdtp_close - destroy an amdtp object
  * @amdtp: pointer to iec61883_amdtp object
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_close(iec61883_amdtp_t amdtp);
 
@@ -170,6 +190,8 @@ iec61883_amdtp_close(iec61883_amdtp_t amdtp);
  * iec61883_amdtp_get_buffers - get the size of the buffer
  * @amdtp: pointer to iec61883_amdtp object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_amdtp_get_buffers(iec61883_amdtp_t amdtp);
 
@@ -181,6 +203,8 @@ iec61883_amdtp_get_buffers(iec61883_amdtp_t amdtp);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_set_buffers(iec61883_amdtp_t amdtp, unsigned int packets);
 
@@ -188,6 +212,8 @@ iec61883_amdtp_set_buffers(iec61883_amdtp_t amdtp, unsigned int packets);
  * iec61883_amdtp_get_prebuffers - get the size of the pre-transmission buffer
  * @amdtp: pointer to iec61883_amdtp object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_amdtp_get_prebuffers(iec61883_amdtp_t amdtp);
 
@@ -199,6 +225,8 @@ iec61883_amdtp_get_prebuffers(iec61883_amdtp_t amdtp);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_set_prebuffers(iec61883_amdtp_t amdtp, unsigned int packets);
 
@@ -206,6 +234,8 @@ iec61883_amdtp_set_prebuffers(iec61883_amdtp_t amdtp, unsigned int packets);
  * iec61883_amdtp_get_irq_interval - get the interrupt rate
  * @amdtp: pointer to iec61883_amdtp object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_amdtp_get_irq_interval(iec61883_amdtp_t amdtp);
 
@@ -217,6 +247,8 @@ iec61883_amdtp_get_irq_interval(iec61883_amdtp_t amdtp);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_set_irq_interval(iec61883_amdtp_t amdtp, unsigned int packets);
 
@@ -229,6 +261,8 @@ iec61883_amdtp_set_irq_interval(iec61883_amdtp_t amdtp, unsigned int packets);
  * stopping transmission all packets in the raw1394 buffers are sent before
  * the close function returns.
  **/
+
+IEC61883_API
 int
 iec61883_amdtp_get_synch(iec61883_amdtp_t amdtp);
 
@@ -242,6 +276,8 @@ iec61883_amdtp_get_synch(iec61883_amdtp_t amdtp);
  * stopping transmission all packets in the raw1394 buffers are sent before
  * the close function returns.
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_set_synch(iec61883_amdtp_t amdtp, int synch);
 
@@ -252,6 +288,8 @@ iec61883_amdtp_set_synch(iec61883_amdtp_t amdtp, int synch);
  * Returns:
  * one of enum raw1394_iso_speed (S100, S200, or S400)
  **/
+
+IEC61883_API
 int
 iec61883_amdtp_get_speed(iec61883_amdtp_t amdtp);
 
@@ -260,6 +298,8 @@ iec61883_amdtp_get_speed(iec61883_amdtp_t amdtp);
  * @amdtp: pointer to iec61883_amdtp object
  * @speed: one of enum raw1394_iso_speed (S100, S200, or S400)
  **/
+
+IEC61883_API
 void
 iec61883_amdtp_set_speed(iec61883_amdtp_t amdtp, int speed);
 
@@ -270,6 +310,8 @@ iec61883_amdtp_set_speed(iec61883_amdtp_t amdtp, int speed);
  * Returns:
  * The total number of dropped packets since starting transmission or reception.
  **/
+
+IEC61883_API
 unsigned int
 iec61883_amdtp_get_dropped(iec61883_amdtp_t amdtp);
 
@@ -284,6 +326,8 @@ iec61883_amdtp_get_dropped(iec61883_amdtp_t amdtp);
  * Returns:
  * An opaque pointer to whatever you supplied when you called init.
  **/
+
+IEC61883_API
 void *
 iec61883_amdtp_get_callback_data(iec61883_amdtp_t amdtp);
 
@@ -296,6 +340,8 @@ iec61883_amdtp_get_callback_data(iec61883_amdtp_t amdtp);
  * Returns:
  * The numeric value of the current dimension.
  **/
+
+IEC61883_API
 int
 iec61883_amdtp_get_dimension(iec61883_amdtp_t amdtp);
 
@@ -308,6 +354,8 @@ iec61883_amdtp_get_dimension(iec61883_amdtp_t amdtp);
  * Returns:
  * The numeric value of the sampling frequency.
  **/
+
+IEC61883_API
 int
 iec61883_amdtp_get_rate(iec61883_amdtp_t amdtp);
 
@@ -320,6 +368,8 @@ iec61883_amdtp_get_rate(iec61883_amdtp_t amdtp);
  * Returns:
  * One of enum iec61883_amdtp_format.
  **/
+
+IEC61883_API
 enum iec61883_amdtp_format
 iec61883_amdtp_get_format(iec61883_amdtp_t amdtp);
 
@@ -332,6 +382,8 @@ iec61883_amdtp_get_format(iec61883_amdtp_t amdtp);
  * Returns:
  * One of enum iec61883_amdtp_sample_format.
  **/
+
+IEC61883_API
 enum iec61883_amdtp_sample_format
 iec61883_amdtp_get_sample_format(iec61883_amdtp_t amdtp);
 
@@ -360,6 +412,8 @@ typedef int
  * Returns:
  * A pointer to an iec61883_dv object upon success or NULL on failure.
  **/
+
+IEC61883_API
 iec61883_dv_t
 iec61883_dv_recv_init(raw1394handle_t handle,
 		iec61883_dv_recv_t put_data,
@@ -375,6 +429,8 @@ iec61883_dv_recv_init(raw1394handle_t handle,
  * Returns:
  * A pointer to an iec61883_dv object upon success or NULL on failure.
  **/
+
+IEC61883_API
 iec61883_dv_t
 iec61883_dv_xmit_init(raw1394handle_t handle, int is_pal,
 		iec61883_dv_xmit_t get_data,
@@ -388,6 +444,8 @@ iec61883_dv_xmit_init(raw1394handle_t handle, int is_pal,
  * Returns:
  * 0 for success or -1 for failure
  **/
+
+IEC61883_API
 int
 iec61883_dv_recv_start(iec61883_dv_t dv, int channel);
 
@@ -399,6 +457,8 @@ iec61883_dv_recv_start(iec61883_dv_t dv, int channel);
  * Returns:
  * 0 for success or -1 for failure
  **/
+
+IEC61883_API
 int
 iec61883_dv_xmit_start(iec61883_dv_t dv, int channel);
 
@@ -406,6 +466,8 @@ iec61883_dv_xmit_start(iec61883_dv_t dv, int channel);
  * iec61883_dv_recv_stop - stop reception of a DV stream
  * @dv: pointer to iec61883_dv ojbect
  **/
+
+IEC61883_API
 void
 iec61883_dv_recv_stop(iec61883_dv_t dv);
 
@@ -413,6 +475,8 @@ iec61883_dv_recv_stop(iec61883_dv_t dv);
  * iec61883_dv_xmit_stop - stop transmission of a DV stream
  * @dv: pointer to iec61883_dv object
  **/
+
+IEC61883_API
 void
 iec61883_dv_xmit_stop(iec61883_dv_t dv);
 
@@ -420,6 +484,8 @@ iec61883_dv_xmit_stop(iec61883_dv_t dv);
  * iec61883_dv_close - stop reception or transmission and destroy iec61883_dv object
  * @dv: pointer to iec61883_dv object
  **/
+
+IEC61883_API
 void
 iec61883_dv_close(iec61883_dv_t dv);
 
@@ -427,6 +493,8 @@ iec61883_dv_close(iec61883_dv_t dv);
  * iec61883_dv_get_buffers - get the size of the buffer
  * @dv: pointer to iec61883_dv object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_dv_get_buffers(iec61883_dv_t dv);
 
@@ -438,6 +506,8 @@ iec61883_dv_get_buffers(iec61883_dv_t dv);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_dv_set_buffers(iec61883_dv_t dv, unsigned int packets);
 
@@ -445,6 +515,8 @@ iec61883_dv_set_buffers(iec61883_dv_t dv, unsigned int packets);
  * iec61883_dv_get_prebuffers - get the size of the pre-transmission buffer
  * @dv: pointer to iec61883_dv object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_dv_get_prebuffers(iec61883_dv_t dv);
 
@@ -456,6 +528,7 @@ iec61883_dv_get_prebuffers(iec61883_dv_t dv);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+IEC61883_API
 void
 iec61883_dv_set_prebuffers(iec61883_dv_t dv, unsigned int packets);
 
@@ -463,6 +536,8 @@ iec61883_dv_set_prebuffers(iec61883_dv_t dv, unsigned int packets);
  * iec61883_dv_get_irq_interval - get the interrupt rate
  * @dv: pointer to iec61883_dv object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_dv_get_irq_interval(iec61883_dv_t dv);
 
@@ -474,6 +549,8 @@ iec61883_dv_get_irq_interval(iec61883_dv_t dv);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_dv_set_irq_interval(iec61883_dv_t dv, unsigned int packets);
 
@@ -486,6 +563,8 @@ iec61883_dv_set_irq_interval(iec61883_dv_t dv, unsigned int packets);
  * stopping transmission all packets in the raw1394 buffers are sent before
  * the close function returns.
  **/
+
+IEC61883_API
 int
 iec61883_dv_get_synch(iec61883_dv_t dv);
 
@@ -499,6 +578,8 @@ iec61883_dv_get_synch(iec61883_dv_t dv);
  * stopping transmission all packets in the raw1394 buffers are sent before
  * the close function returns.
  **/
+
+IEC61883_API
 void
 iec61883_dv_set_synch(iec61883_dv_t dv, int synch);
 
@@ -509,6 +590,8 @@ iec61883_dv_set_synch(iec61883_dv_t dv, int synch);
  * Returns:
  * one of enum raw1394_iso_speed (S100, S200, or S400)
  **/
+
+IEC61883_API
 int
 iec61883_dv_get_speed(iec61883_dv_t dv);
 
@@ -517,6 +600,8 @@ iec61883_dv_get_speed(iec61883_dv_t dv);
  * @dv: pointer to iec61883_dv object
  * @speed: one of enum raw1394_iso_speed (S100, S200, or S400)
  **/
+
+IEC61883_API
 void
 iec61883_dv_set_speed(iec61883_dv_t dv, int speed);
 
@@ -527,6 +612,8 @@ iec61883_dv_set_speed(iec61883_dv_t dv, int speed);
  * Returns:
  * The total number of dropped packets since starting transmission or reception.
  **/
+
+IEC61883_API
 unsigned int
 iec61883_dv_get_dropped(iec61883_dv_t dv);
 
@@ -541,6 +628,8 @@ iec61883_dv_get_dropped(iec61883_dv_t dv);
  * Returns:
  * An opaque pointer to whatever you supplied when you called init.
  **/
+
+IEC61883_API
 void *
 iec61883_dv_get_callback_data(iec61883_dv_t dv);
 
@@ -570,6 +659,8 @@ typedef int
  * Returns:
  * A pointer to an iec61883_dv_fb object upon success or NULL on failure.
  **/
+
+IEC61883_API
 iec61883_dv_fb_t
 iec61883_dv_fb_init (raw1394handle_t handle, 
 		iec61883_dv_fb_recv_t put_data,
@@ -583,6 +674,7 @@ iec61883_dv_fb_init (raw1394handle_t handle,
  * A pointer to an iec61883_dv object upon success or NULL on failure.
  **/
 
+IEC61883_API
 iec61883_dv_t
 iec61883_dv_fb_get_dv(iec61883_dv_fb_t dvfb);
 
@@ -594,6 +686,8 @@ iec61883_dv_fb_get_dv(iec61883_dv_fb_t dvfb);
  * Returns:
  * 0 for success or -1 for failure
  **/
+
+IEC61883_API
 int
 iec61883_dv_fb_start(iec61883_dv_fb_t dvfb, int channel);
 
@@ -601,6 +695,8 @@ iec61883_dv_fb_start(iec61883_dv_fb_t dvfb, int channel);
  * iec61883_dv_fb_stop - stop receiving DV frames
  * @dvfb: pointer to iec61883_dv_fb object
  **/
+
+IEC61883_API
 void
 iec61883_dv_fb_stop(iec61883_dv_fb_t dvfb);
 
@@ -608,6 +704,8 @@ iec61883_dv_fb_stop(iec61883_dv_fb_t dvfb);
  * iec61883_dv_fb_close - stop receiving DV frames and destroy iec61883_dv_fb object
  * @dvfb: pointer to iec61883_dv_fb object
  **/
+
+IEC61883_API
 void
 iec61883_dv_fb_close(iec61883_dv_fb_t dvfb);
 
@@ -619,6 +717,8 @@ iec61883_dv_fb_close(iec61883_dv_fb_t dvfb);
  * The total number of incomplete frames due to dropped packets since starting
  * reception.
  **/
+
+IEC61883_API
 unsigned int
 iec61883_dv_fb_get_incomplete(iec61883_dv_fb_t dvfb);
 
@@ -633,6 +733,8 @@ iec61883_dv_fb_get_incomplete(iec61883_dv_fb_t dvfb);
  * Returns:
  * An opaque pointer to whatever you supplied when you called init.
  **/
+
+IEC61883_API
 void *
 iec61883_dv_fb_get_callback_data(iec61883_dv_fb_t dvfb);
 
@@ -666,6 +768,8 @@ typedef int
  * Returns:
  * A pointer to an iec61883_mpeg2 object upon success or NULL for failure.
  **/
+
+IEC61883_API
 iec61883_mpeg2_t
 iec61883_mpeg2_recv_init(raw1394handle_t handle,
 		iec61883_mpeg2_recv_t put_data,
@@ -680,6 +784,8 @@ iec61883_mpeg2_recv_init(raw1394handle_t handle,
  * Returns:
  * A pointer to an iec61883_mpeg2 object upon success or NULL for failure.
  **/
+
+IEC61883_API
 iec61883_mpeg2_t
 iec61883_mpeg2_xmit_init(raw1394handle_t handle,
 		iec61883_mpeg2_xmit_t get_data,
@@ -693,6 +799,8 @@ iec61883_mpeg2_xmit_init(raw1394handle_t handle,
  * Returns:
  * 0 for success or -1 for failure
  **/
+
+IEC61883_API
 int
 iec61883_mpeg2_recv_start(iec61883_mpeg2_t mpeg2, int channel);
 
@@ -705,6 +813,8 @@ iec61883_mpeg2_recv_start(iec61883_mpeg2_t mpeg2, int channel);
  * Returns:
  * 0 for success or -1 for failure
  **/
+
+IEC61883_API
 int
 iec61883_mpeg2_xmit_start(iec61883_mpeg2_t mpeg2, int pid, int channel);
 
@@ -712,6 +822,8 @@ iec61883_mpeg2_xmit_start(iec61883_mpeg2_t mpeg2, int pid, int channel);
  * iec61883_mpeg2_recv_stop - stop receiving MPEG2-TS
  * @mpeg2: pointer to the iec61883_mpeg2 object
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_recv_stop(iec61883_mpeg2_t mpeg2);
 
@@ -719,6 +831,8 @@ iec61883_mpeg2_recv_stop(iec61883_mpeg2_t mpeg2);
  * iec61883_mpeg2_xmit_stop - stop transmitting MPEG2-TS
  * @mpeg2: pointer to the iec61883_mpeg2 object
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_xmit_stop(iec61883_mpeg2_t mpeg2);
 
@@ -726,6 +840,8 @@ iec61883_mpeg2_xmit_stop(iec61883_mpeg2_t mpeg2);
  * iec61883_mpeg2_close - stop receiving or transmitting and destroy iec61883_mpeg2 object
  * @mpeg2: pointer to iec61883_mpeg2 object
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_close(iec61883_mpeg2_t mpeg2);
 
@@ -733,6 +849,8 @@ iec61883_mpeg2_close(iec61883_mpeg2_t mpeg2);
  * iec61883_mpeg2_get_buffers - get the size of the raw1394 buffer
  * @mpeg2: pointer to iec61883_mpeg2 object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_mpeg2_get_buffers(iec61883_mpeg2_t mpeg2);
 
@@ -744,6 +862,8 @@ iec61883_mpeg2_get_buffers(iec61883_mpeg2_t mpeg2);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_set_buffers(iec61883_mpeg2_t mpeg2, unsigned int packets);
 
@@ -751,6 +871,8 @@ iec61883_mpeg2_set_buffers(iec61883_mpeg2_t mpeg2, unsigned int packets);
  * iec61883_mpeg2_get_prebuffers - get the size of the pre-transmission buffer
  * @mpeg2: pointer to iec61883_mpeg2 object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_mpeg2_get_prebuffers(iec61883_mpeg2_t mpeg2);
 
@@ -762,6 +884,8 @@ iec61883_mpeg2_get_prebuffers(iec61883_mpeg2_t mpeg2);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_set_prebuffers(iec61883_mpeg2_t mpeg2, unsigned int packets);
 
@@ -769,6 +893,8 @@ iec61883_mpeg2_set_prebuffers(iec61883_mpeg2_t mpeg2, unsigned int packets);
  * iec61883_mpeg2_get_irq_interval - get the interrupt rate
  * @mpeg2: pointer to iec61883_mpeg2 object
  **/
+
+IEC61883_API
 unsigned int
 iec61883_mpeg2_get_irq_interval(iec61883_mpeg2_t mpeg2);
 
@@ -780,6 +906,8 @@ iec61883_mpeg2_get_irq_interval(iec61883_mpeg2_t mpeg2);
  * This is an advanced option that can only be set after initialization and 
  * before reception or transmission.
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_set_irq_interval(iec61883_mpeg2_t mpeg2, unsigned int packets);
 
@@ -792,6 +920,8 @@ iec61883_mpeg2_set_irq_interval(iec61883_mpeg2_t mpeg2, unsigned int packets);
  * stopping transmission all packets in the raw1394 buffers are sent before
  * the close function returns.
  **/
+
+IEC61883_API
 int
 iec61883_mpeg2_get_synch(iec61883_mpeg2_t mpeg2);
 
@@ -805,6 +935,8 @@ iec61883_mpeg2_get_synch(iec61883_mpeg2_t mpeg2);
  * stopping transmission all packets in the raw1394 buffers are sent before
  * the close function returns.
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_set_synch(iec61883_mpeg2_t mpeg2, int synch);
 
@@ -815,6 +947,8 @@ iec61883_mpeg2_set_synch(iec61883_mpeg2_t mpeg2, int synch);
  * Returns:
  * one of enum raw1394_iso_speed (S100, S200, or S400)
  **/
+
+IEC61883_API
 int
 iec61883_mpeg2_get_speed(iec61883_mpeg2_t mpeg2);
 
@@ -823,6 +957,8 @@ iec61883_mpeg2_get_speed(iec61883_mpeg2_t mpeg2);
  * @mpeg2: pointer to iec61883_mepg2 object
  * @speed: one of enum raw1394_iso_speed (S100, S200, or S400)
  **/
+
+IEC61883_API
 void
 iec61883_mpeg2_set_speed(iec61883_mpeg2_t mpeg2, int speed);
 
@@ -833,6 +969,8 @@ iec61883_mpeg2_set_speed(iec61883_mpeg2_t mpeg2, int speed);
  * Returns:
  * The total number of dropped packets since starting transmission or reception.
  **/
+
+IEC61883_API
 unsigned int
 iec61883_mpeg2_get_dropped(iec61883_mpeg2_t mpeg2);
 
@@ -847,6 +985,8 @@ iec61883_mpeg2_get_dropped(iec61883_mpeg2_t mpeg2);
  * Returns:
  * An opaque pointer to whatever you supplied when you called init.
  **/
+
+IEC61883_API
 void *
 iec61883_mpeg2_get_callback_data(iec61883_mpeg2_t mpeg2);
 
@@ -888,6 +1028,8 @@ enum iec61883_pcr_overhead_id {
  * Returns:
  * bandwidth allocation units or -1 on failure
  **/
+
+IEC61883_API
 int
 iec61883_cmp_calc_bandwidth (raw1394handle_t handle, nodeid_t output, int plug,
 	int speed);
@@ -917,6 +1059,8 @@ iec61883_cmp_calc_bandwidth (raw1394handle_t handle, nodeid_t output, int plug,
  * It returns the isochronous channel number selected or -1 if the function has
  * failed for any reason.
  **/
+
+IEC61883_API
 int
 iec61883_cmp_connect (raw1394handle_t handle, nodeid_t output, int *oplug,
 	nodeid_t input, int *iplug, int *bandwidth);
@@ -951,6 +1095,8 @@ iec61883_cmp_connect (raw1394handle_t handle, nodeid_t output, int *oplug,
  * It returns the isochronous channel number selected or -1 if the function has
  * failed for any reason.
  **/
+
+IEC61883_API
 int
 iec61883_cmp_reconnect (raw1394handle_t handle, nodeid_t output, int *oplug,
 	nodeid_t input, int *iplug, int *bandwidth, int channel);
@@ -974,6 +1120,8 @@ iec61883_cmp_reconnect (raw1394handle_t handle, nodeid_t output, int *oplug,
  * Returns:
  * 0 on success or -1 on failure
  **/
+
+IEC61883_API
 int
 iec61883_cmp_disconnect (raw1394handle_t handle, nodeid_t output, int oplug,
 	nodeid_t input, int iplug, unsigned int channel, unsigned int bandwidth);
@@ -992,6 +1140,8 @@ iec61883_cmp_disconnect (raw1394handle_t handle, nodeid_t output, int oplug,
  * Returns:
  * 0 on success or -1 ojn failure
  **/
+
+IEC61883_API
 int
 iec61883_cmp_normalize_output (raw1394handle_t handle, nodeid_t node);
 
@@ -1000,51 +1150,62 @@ iec61883_cmp_normalize_output (raw1394handle_t handle, nodeid_t node);
  * connection procedures exposed here in case the above procedures do not fit 
  * your use cases.
  */
+
+IEC61883_API
 int
 iec61883_cmp_create_p2p (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug,
 	nodeid_t input_node, int input_plug,	
 	unsigned int channel, unsigned int speed);
 
+IEC61883_API
 int
 iec61883_cmp_create_p2p_output (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug,
 	unsigned int channel, unsigned int speed);
 
+IEC61883_API
 int
 iec61883_cmp_create_p2p_input (raw1394handle_t handle,
 	nodeid_t input_node, int input_plug,
 	unsigned int channel);
 
+IEC61883_API
 int
 iec61883_cmp_create_bcast (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug,
 	nodeid_t input_node, int input_plug,
 	unsigned int channel, unsigned int speed);
 
+IEC61883_API
 int
 iec61883_cmp_create_bcast_output (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug,
 	unsigned int channel, unsigned int speed);
 		
+IEC61883_API
 int
 iec61883_cmp_create_bcast_input (raw1394handle_t handle,
 	nodeid_t input_node, int input_plug,
 	unsigned int channel);
 
+IEC61883_API
 int
 iec61883_cmp_overlay_p2p (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug,
 	nodeid_t input_node, int input_plug);
 
+IEC61883_API
 int
 iec61883_cmp_overlay_p2p_output (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug);
 
+IEC61883_API
 int
 iec61883_cmp_overlay_p2p_input (raw1394handle_t handle,
 	nodeid_t input_node, int input_plug);
-		
+
+IEC61883_API
 int
 iec61883_cmp_overlay_bcast (raw1394handle_t handle, 
 	nodeid_t output_node, int output_plug,
@@ -1062,6 +1223,8 @@ iec61883_cmp_overlay_bcast (raw1394handle_t handle,
  * 0 for success, -EINVAL if data_rate is invalid, or or -1 (errno) on 
  * libraw1394 failure.
  **/
+
+IEC61883_API
 int
 iec61883_plug_impr_init (raw1394handle_t h, unsigned int data_rate);
 
@@ -1069,6 +1232,8 @@ iec61883_plug_impr_init (raw1394handle_t h, unsigned int data_rate);
  * ice61883_plug_impr_clear - Set the number of input plugs to zero.
  * @h: A raw1394 handle.
  **/
+
+IEC61883_API
 void
 iec61883_plug_impr_clear (raw1394handle_t h);
 
@@ -1079,6 +1244,8 @@ iec61883_plug_impr_clear (raw1394handle_t h);
  * Returns: 
  * 0 for success, -1 (errno) on error.
  **/
+
+IEC61883_API
 int
 iec61883_plug_impr_close (raw1394handle_t h);
 
@@ -1094,6 +1261,8 @@ iec61883_plug_impr_close (raw1394handle_t h);
  * -ENOSPC if maximum plugs reached, or -EPERM if iec61883_plug_impr_init() 
  * not called.
  **/
+
+IEC61883_API
 int
 iec61883_plug_ipcr_add (raw1394handle_t h, unsigned int online);
 
@@ -1110,6 +1279,8 @@ iec61883_plug_ipcr_add (raw1394handle_t h, unsigned int online);
  * 0 for success, -EINVAL if data_rate or bcast_channel is invalid, 
  * or or -1 (errno) on libraw1394 failure.
  **/
+
+IEC61883_API
 int
 iec61883_plug_ompr_init (raw1394handle_t h, unsigned int data_rate, 
 	unsigned int bcast_channel);
@@ -1118,6 +1289,8 @@ iec61883_plug_ompr_init (raw1394handle_t h, unsigned int data_rate,
  * ice61883_plug_ompr_clear - Set the number of output plugs to zero.
  * @h: A raw1394 handle.
  **/
+
+IEC61883_API
 void
 iec61883_plug_ompr_clear (raw1394handle_t h);
 
@@ -1128,6 +1301,8 @@ iec61883_plug_ompr_clear (raw1394handle_t h);
  * Returns: 
  * 0 for success, -1 (errno) on error.
  **/
+
+IEC61883_API
 int
 iec61883_plug_ompr_close (raw1394handle_t h);
 
@@ -1145,6 +1320,8 @@ iec61883_plug_ompr_close (raw1394handle_t h);
  * if overhead_id or payload are out of range, -ENOSPC if maximum plugs 
  * reached, or -EPERM if iec61883_plug_ompr_init() not called.
  **/
+
+IEC61883_API
 int
 iec61883_plug_opcr_add (raw1394handle_t h, unsigned int online,
 	unsigned int overhead_id, unsigned int payload);
-- 
1.7.3.1




