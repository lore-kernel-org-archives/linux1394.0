From: Olaf Hering <olh@suse.de>
Subject: [PATCH] missing vmalloc in raw1394.c
Message-ID: <20030910075229.GA12225@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 00:53:04 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch is required to avoid unresolved symbols.

Revision: 1050

--- linux-2.4.21/drivers/ieee1394/raw1394.c	2003-09-08 14:22:12.000000000 +0200
+++ linux-2.4.21/drivers/ieee1394/raw1394.c	2003-09-08 13:41:00.000000000 +0200
@@ -37,6 +37,7 @@
 #include <linux/init.h>
 #include <linux/version.h>
 #include <linux/smp_lock.h>
+#include <linux/vmalloc.h>
 #include <asm/uaccess.h>
 #include <asm/atomic.h>
 #include <linux/devfs_fs_kernel.h>
-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



