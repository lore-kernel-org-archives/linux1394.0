Subject: libraw1394 patch
From: "James H. Cloos Jr." <cloos@jhcloos.com>
Message-ID: <m3d6gu9gwa.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  1 12:53:23 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain

This patch is needed for gcc 3.3 and newer.  Multiline strings only
work now when backslash escaped; as such explicit \n's are required
where a newline is desired.

-JimC


--=-=-=
Content-Type: text/patch
Content-Disposition: attachment; filename=libraw1394-gcc33.diff

diff -uNr libraw1394-107/tools/testlibraw.c libraw1394-new/tools/testlibraw.c
--- libraw1394-107/tools/testlibraw.c	2003-02-23 01:27:15.000000000 -0500
+++ libraw1394-new/tools/testlibraw.c	2003-07-01 15:35:06.000000000 -0400
@@ -21,12 +21,12 @@
 #define TESTADDR (CSR_REGISTER_BASE + CSR_CYCLE_TIME)
 
 const char not_compatible[] = "\
-This libraw1394 does not work with your version of Linux. You need a different
-version that matches your kernel (see kernel help text for the raw1394 option to
+This libraw1394 does not work with your version of Linux. You need a different\n\
+version that matches your kernel (see kernel help text for the raw1394 option to\n\
 find out which is the correct version).\n";
 
 const char not_loaded[] = "\
-This probably means that you don't have raw1394 support in the kernel or that
+This probably means that you don't have raw1394 support in the kernel or that\n\
 you haven't loaded the raw1394 module.\n";
 
 quadlet_t buffer;

--=-=-=--




