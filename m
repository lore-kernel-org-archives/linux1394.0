From: Jim Radford <radford@blackbean.org>
Subject: Re: [PATCH] 2/2 module_alias support
Message-ID: <20040111015100.GB2666@blackbean.org>
References: <20040110191503.GA32337@blackbean.org> <20040110191852.GA364@blackbean.org>
Mime-Version: 1.0
In-Reply-To: <20040110191852.GA364@blackbean.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 17:52:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Jan 10, 2004 at 11:18:52AM -0800, Jim Radford wrote:
> This, together with my previous patch, should allow raw1394, dv1394,
> etc. to be autoloaded automatically in 2.6.

Ok, this time I actually compiled and ran it. :-)

-Jim

Index: amdtp.c
===================================================================
--- amdtp.c	(revision 1092)
+++ amdtp.c	(working copy)
@@ -84,6 +84,7 @@
 #include <linux/compat.h>
 #include <asm/uaccess.h>
 #include <asm/atomic.h>
+#include <linux/device.h>
 
 #include "hosts.h"
 #include "highlevel.h"
@@ -1311,3 +1312,4 @@
 
 module_init(amdtp_init_module);
 module_exit(amdtp_exit_module);
+MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,48);
Index: raw1394.c
===================================================================
--- raw1394.c	(revision 1092)
+++ raw1394.c	(working copy)
@@ -41,6 +41,7 @@
 #include <asm/uaccess.h>
 #include <asm/atomic.h>
 #include <linux/devfs_fs_kernel.h>
+#include <linux/device.h>
 
 #include "ieee1394.h"
 #include "ieee1394_types.h"
@@ -2690,3 +2691,4 @@
 module_init(init_raw1394);
 module_exit(cleanup_raw1394);
 MODULE_LICENSE("GPL");
+MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,0);
Index: video1394.c
===================================================================
--- video1394.c	(revision 1092)
+++ video1394.c	(working copy)
@@ -46,6 +46,7 @@
 #include <linux/mm.h>
 #include <linux/ioctl32.h>
 #include <linux/compat.h>
+#include <linux/device.h>
 
 #include "ieee1394.h"
 #include "ieee1394_types.h"
@@ -1496,3 +1497,5 @@
 
 module_init(video1394_init_module);
 module_exit(video1394_exit_module);
+MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,16);
+
Index: dv1394.c
===================================================================
--- dv1394.c	(revision 1092)
+++ dv1394.c	(working copy)
@@ -110,6 +110,7 @@
 #include <linux/string.h>
 #include <linux/ioctl32.h>
 #include <linux/compat.h>
+#include <linux/device.h>
 
 #include "ieee1394.h"
 #include "ieee1394_types.h"
@@ -2648,3 +2649,4 @@
 
 module_init(dv1394_init_module);
 module_exit(dv1394_exit_module);
+MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,32);



