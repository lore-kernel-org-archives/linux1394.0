Message-Id: <200304251854.h3PIsOmr010157@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] linux-2.4 ieee1394_types.h compile error
In-Reply-To: <20030425015244.GA870@phunnypharm.org>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1681692777-1051296899=:20383"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 11:55:17 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1681692777-1051296899=:20383
Content-Type: TEXT/plain; charset=us-ascii

> go back to defining the macros as a backup

Here is the linux/types.h quotation, one condensed, one verbatim,
and a tiny comment why.
-- 
Stefan Richter
-=====-=--== -=-- ==--=
http://arcgraph.de/sr/

---1463798016-1681692777-1051296899=:20383
Content-Type: TEXT/plain; name=7liner
Content-Disposition: attachment; filename=7liner

--- ieee1394_types.h.orig	Thu Apr 24 22:23:56 2003
+++ ieee1394_types.h	Fri Apr 25 20:00:55 2003
@@ -19,6 +19,13 @@
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
 #endif
 
+#ifndef DECLARE_BITMAP	/* < 2.4.21-pre6 */
+#define DECLARE_BITMAP(name,bits) \
+	unsigned long name[((bits)+BITS_PER_LONG-1)/BITS_PER_LONG]
+#define CLEAR_BITMAP(name,bits) \
+	memset(name, 0, ((bits)+BITS_PER_LONG-1)/BITS_PER_LONG*sizeof(unsigned long))
+#endif
+
 
 /* Transaction Label handling */
 struct hpsb_tlabel_pool {

---1463798016-1681692777-1051296899=:20383
Content-Type: TEXT/plain; name=9liner
Content-Disposition: attachment; filename=9liner

--- ieee1394_types.h.orig	Thu Apr 24 22:23:56 2003
+++ ieee1394_types.h	Fri Apr 25 20:44:27 2003
@@ -19,6 +19,15 @@
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
 #endif
 
+#ifndef BITS_TO_LONGS	/* < 2.4.21-pre6 */
+#define BITS_TO_LONGS(bits) \
+	(((bits)+BITS_PER_LONG-1)/BITS_PER_LONG)
+#define DECLARE_BITMAP(name,bits) \
+	unsigned long name[BITS_TO_LONGS(bits)]
+#define CLEAR_BITMAP(name,bits) \
+	memset(name, 0, BITS_TO_LONGS(bits)*sizeof(unsigned long))
+#endif
+
 
 /* Transaction Label handling */
 struct hpsb_tlabel_pool {

---1463798016-1681692777-1051296899=:20383--



