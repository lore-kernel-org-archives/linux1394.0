From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 10/11] swsusp: refrigerator cleanups
Message-ID: <20050201193340.GX18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:36:29 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

[PATCH] swsusp: refrigerator cleanups
  
This patch is from Nigel's swsusp2, it kills ugly #include <suspend.h> from
all over the tree, and makes code slightly nicer.  I only left those parts
that do not change any code.
  
From: Nigel Cunningham <ncunningham@linuxmail.org>
Signed-off-by: Pavel Machek <pavel@suse.cz>
Signed-off-by: Andrew Morton <akpm@osdl.org>
Signed-off-by: Linus Torvalds <torvalds@osdl.org>
Signed-off-by: Jody McIntyre <scjody@modernduck.com>


Index: ieee1394/nodemgr.c
===================================================================
--- ieee1394.orig/nodemgr.c	2005-01-31 15:14:22.000000000 -0500
+++ ieee1394/nodemgr.c	2005-01-31 15:16:11.000000000 -0500
@@ -19,7 +19,6 @@
 #include <linux/delay.h>
 #include <linux/pci.h>
 #include <linux/moduleparam.h>
-#include <linux/suspend.h>
 #include <asm/atomic.h>
 
 #include "ieee1394_types.h"
@@ -1080,7 +1079,7 @@ static int nodemgr_hotplug(struct class_
 
 #define PUT_ENVP(fmt,val) 					\
 do {								\
-	int printed;						\
+    	int printed;						\
 	envp[i++] = buffer;					\
 	printed = snprintf(buffer, buffer_size - length,	\
 			   fmt, val);				\
@@ -1511,10 +1510,8 @@ static int nodemgr_host_thread(void *__h
 
 		if (down_interruptible(&hi->reset_sem) ||
 		    down_interruptible(&nodemgr_serialize)) {
-			if (current->flags & PF_FREEZE) {
-				refrigerator(0);
+			if (try_to_freeze(PF_FREEZE))
 				continue;
-			}
 			printk("NodeMgr: received unexpected signal?!\n" );
 			break;
 		}



