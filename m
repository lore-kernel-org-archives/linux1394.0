Message-Id: <200304242233.h3OMXabW002340@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [patch] linux-2.4 ieee1394_types.h compile error
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1051223651=:1001"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 15:34:09 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1051223651=:1001
Content-Type: TEXT/plain; charset=us-ascii

DECLARE_BITMAP() is not defined in most 2.4 kernels.
-- 
Stefan Richter
-=====-=--== -=-- ==--=
http://arcgraph.de/sr/

---1463798016-1804289383-1051223651=:1001
Content-Type: TEXT/plain; name="linux-2.4 ieee1394_types.h diff"
Content-Description: patch against linux1394-905/branches/linux-2.4/
Content-Disposition: attachment; filename="linux-2.4 ieee1394_types.h diff"

--- ieee1394_types.h	2003-04-24 22:23:56.000000000 +0200
+++ /usr/src/linux-2.4.21-0.13mdk/drivers/ieee1394-905/ieee1394_types.h	2003-04-25 00:17:53.000000000 +0200
@@ -19,6 +19,11 @@
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
 #endif
 
+#ifndef DECLARE_BITMAP
+#define DECLARE_BITMAP(name,bits) \
+	unsigned long name[((bits)+BITS_PER_LONG-1)/BITS_PER_LONG]
+#endif
+
 
 /* Transaction Label handling */
 struct hpsb_tlabel_pool {

---1463798016-1804289383-1051223651=:1001--



