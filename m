From: Olaf Hering <olh@suse.de>
Subject: virt_to_page in dv1394.c and video1394.c
Message-ID: <20030724195029.GA15102@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 24 12:55:25 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

why is virt_to_page redefined?


Index: branches/linux-2.4/video1394.c
===================================================================
--- branches/linux-2.4/video1394.c	(revision 1013)
+++ branches/linux-2.4/video1394.c	(working copy)
@@ -57,10 +57,6 @@
 
 #define ISO_CHANNELS 64
 
-#ifndef virt_to_page
-#define virt_to_page(x) MAP_NR(x)
-#endif
-
 #ifndef vmalloc_32
 #define vmalloc_32(x) vmalloc(x)
 #endif
Index: branches/linux-2.4/dv1394.c
===================================================================
--- branches/linux-2.4/dv1394.c	(revision 1013)
+++ branches/linux-2.4/dv1394.c	(working copy)
@@ -123,10 +123,6 @@
 
 #include "ohci1394.h"
 
-#ifndef virt_to_page
-#define virt_to_page(x) MAP_NR(x)
-#endif
-
 #ifndef vmalloc_32
 #define vmalloc_32(x) vmalloc(x)
 #endif

-- 
USB is for mice, FireWire is for men!



