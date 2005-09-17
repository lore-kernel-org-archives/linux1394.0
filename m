Message-Id: <200509172319.j8HNJacH030827@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2.6.14-rc1 12/13] amdtp, dv1394, raw1394, video1394: remove
 defunct module aliases
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 17 16:20:16 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, scjody@steamballoon.com, dan@dennedy.org

amdtp, dv1394, raw1394, video1394:
Delete legacy module aliases. The macros did not work and the aliases are not
needed nowadays.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Ben Collins <bcollins@debian.org>

diff -upr linux-2.6.14-rc1.orig/drivers/ieee1394/amdtp.c linux-2.6.14-rc1/drivers/ieee1394/amdtp.c
--- linux-2.6.14-rc1.orig/drivers/ieee1394/amdtp.c	2005-09-13 05:12:09.000000000 +0200
+++ linux-2.6.14-rc1/drivers/ieee1394/amdtp.c	2005-09-17 18:41:16.000000000 +0200
@@ -1297,4 +1297,3 @@ static void __exit amdtp_exit_module (vo
 
 module_init(amdtp_init_module);
 module_exit(amdtp_exit_module);
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_AMDTP * 16);
diff -upr linux-2.6.14-rc1.orig/drivers/ieee1394/dv1394.c linux-2.6.14-rc1/drivers/ieee1394/dv1394.c
--- linux-2.6.14-rc1.orig/drivers/ieee1394/dv1394.c	2005-09-13 05:12:09.000000000 +0200
+++ linux-2.6.14-rc1/drivers/ieee1394/dv1394.c	2005-09-17 18:41:16.000000000 +0200
@@ -2660,4 +2660,3 @@ static int __init dv1394_init_module(voi
 
 module_init(dv1394_init_module);
 module_exit(dv1394_exit_module);
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_DV1394 * 16);
diff -upr linux-2.6.14-rc1.orig/drivers/ieee1394/raw1394.c linux-2.6.14-rc1/drivers/ieee1394/raw1394.c
--- linux-2.6.14-rc1.orig/drivers/ieee1394/raw1394.c	2005-09-13 05:12:09.000000000 +0200
+++ linux-2.6.14-rc1/drivers/ieee1394/raw1394.c	2005-09-17 18:41:16.000000000 +0200
@@ -2958,4 +2958,3 @@ static void __exit cleanup_raw1394(void)
 module_init(init_raw1394);
 module_exit(cleanup_raw1394);
 MODULE_LICENSE("GPL");
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16);
diff -upr linux-2.6.14-rc1.orig/drivers/ieee1394/video1394.c linux-2.6.14-rc1/drivers/ieee1394/video1394.c
--- linux-2.6.14-rc1.orig/drivers/ieee1394/video1394.c	2005-09-13 05:12:09.000000000 +0200
+++ linux-2.6.14-rc1/drivers/ieee1394/video1394.c	2005-09-17 18:41:16.000000000 +0200
@@ -1571,4 +1571,3 @@ static int __init video1394_init_module 
 
 module_init(video1394_init_module);
 module_exit(video1394_exit_module);
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_VIDEO1394 * 16);




