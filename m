From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 5/11] Fix bug introduced during merge with Linux 2.6 BK (in r1235).
Message-ID: <20050201193009.GS18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:32:27 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Fix bug introduced during merge with Linux 2.6 BK (in r1235).  Also fix
whitespace to match BK.

Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: ieee1394/video1394.c
===================================================================
--- ieee1394.orig/video1394.c	2005-01-31 11:55:13.000000000 -0500
+++ ieee1394/video1394.c	2005-01-31 12:22:05.000000000 -0500
@@ -1287,16 +1287,16 @@ static struct ieee1394_device_id video13
 		.specifier_id	= CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
 		.version	= CAMERA_SW_VERSION_ENTRY & 0xffffff
 	},
-	{
-		.match_flags    = IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
-		.specifier_id   = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
-		.version        = (CAMERA_SW_VERSION_ENTRY + 1) & 0xffffff
-	},
-	{
-		.match_flags    = IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
-		.specifier_id   = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
-		.version        = (CAMERA_SW_VERSION_ENTRY + 2) & 0xffffff
-	},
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
 
@@ -1385,13 +1385,13 @@ struct video1394_wait32 {
 
 static int video1394_wr_wait32(struct file *file, unsigned int cmd, unsigned long arg)
 {
-	struct video1394_wait32 __user *argp = (void __user *)arg;
+        struct video1394_wait32 __user *argp = (void __user *)arg;
         struct video1394_wait32 wait32;
         struct video1394_wait wait;
         mm_segment_t old_fs;
         int ret;
 
-        if (copy_from_user(&wait32, arg, sizeof(wait32)))
+        if (copy_from_user(&wait32, argp, sizeof(wait32)))
                 return -EFAULT;
 
         wait.channel = wait32.channel;
@@ -1417,7 +1417,7 @@ static int video1394_wr_wait32(struct fi
                 wait32.filltime.tv_sec = (int)wait.filltime.tv_sec;
                 wait32.filltime.tv_usec = (int)wait.filltime.tv_usec;
 
-                if (copy_to_user(arg, &wait32, sizeof(wait32)))
+                if (copy_to_user(argp, &wait32, sizeof(wait32)))
                         ret = -EFAULT;
         }
 



