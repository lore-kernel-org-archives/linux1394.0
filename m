Subject: Hotplug patch
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Content-Type: multipart/mixed; boundary="=-YcXDGC9MpikW0w9ckbk+"
Message-Id: <1095068842.7632.9.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 13 02:48:07 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>
Cc: rddunlap@osdl.org

--=-YcXDGC9MpikW0w9ckbk+
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi all,

I have tested and updated a patch from Randy Dunlap that fixes missing
entries in the modules.ieee1394map file. The patch is against latest SVN
(1233).

The patch adds the following entries for IIDC cameras that would not be
detected otherwise:

video1394            0x0000000c  0x000000  0x000000 0x00a02d     0x000101
video1394            0x0000000c  0x000000  0x000000 0x00a02d     0x000102
raw1394              0x0000000c  0x000000  0x000000 0x00a02d     0x000101
raw1394              0x0000000c  0x000000  0x000000 0x00a02d     0x000102

Thanks for applying the patch,

Damien

-- 
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/view-people.php?id=46

--=-YcXDGC9MpikW0w9ckbk+
Content-Disposition: attachment; filename=camera_hotplug.patch
Content-Type: text/x-patch; name=camera_hotplug.patch; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

diff -u trunk/raw1394.c trunk-new/raw1394.c
--- trunk/raw1394.c	2004-07-08 16:29:51.000000000 +0200
+++ trunk-new/raw1394.c	2004-09-13 11:35:14.000000000 +0200
@@ -2688,6 +2688,16 @@
 		.specifier_id	= CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
 		.version	= CAMERA_SW_VERSION_ENTRY & 0xffffff
 	},
+        {
+                .match_flags    = IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
+                .specifier_id   = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
+                .version        = (CAMERA_SW_VERSION_ENTRY + 1) & 0xffffff
+        },
+        {
+                .match_flags    = IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
+                .specifier_id   = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
+                .version        = (CAMERA_SW_VERSION_ENTRY + 2) & 0xffffff
+        },
 	{ }
 };
 
diff -u trunk/video1394.c trunk-new/video1394.c
--- trunk/video1394.c	2004-07-08 16:29:51.000000000 +0200
+++ trunk-new/video1394.c	2004-09-13 11:35:32.000000000 +0200
@@ -1256,6 +1256,16 @@
 		.specifier_id	= CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
 		.version	= CAMERA_SW_VERSION_ENTRY & 0xffffff
 	},
+        {
+                .match_flags    = IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
+                .specifier_id   = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
+                .version        = (CAMERA_SW_VERSION_ENTRY + 1) & 0xffffff
+        },
+        {
+                .match_flags    = IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
+                .specifier_id   = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
+                .version        = (CAMERA_SW_VERSION_ENTRY + 2) & 0xffffff
+        },
 	{ }
 };
 

--=-YcXDGC9MpikW0w9ckbk+--




