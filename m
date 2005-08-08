Message-Id: <200508081723.j78HNjXt017031@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: broken module aliases in amdtp, dv1394, raw1394, video1394
In-Reply-To: <20050807165834.GC26914@swissdisk.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  8 10:26:08 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: vsu@altlinux.ru, bcollins@debian.org

On  7 Aug, Ben Collins wrote:
| On  7 Aug, Sergey Vlasov wrote:
>> Most of drivers which use IEEE1394_MAJOR are loaded by hotplug anyway;
>> seems that the only problematic driver is amdtp (it does not have
>> MODULE_DEVICE_TABLE for some reason).

amdtp is obsolete and scheduled for removal later this year.

>> Maybe we can declare that all
>> highlevel IEEE1394 drivers should be loaded by hotplug, and remove
>> MODULE_ALIAS_CHARDEV from them.
> 
> From my understanding, the module alias stuff is kind of legacy anyway,
> right? I personally have never done anything that used it (hotplug and
> devfs is the main thing I use).
> 
> I say we just drop them, since they aren't working, and fixing it for
> something like legacy aliasing is just way too ugly.

I agree. The MODULE_DEVICE_TABLEs should be sufficient.

-------------------------------- 8< -------------------------------

amdtp, dv1394, raw1394, video1394: Delete legacy module aliases.
The macros did not work and the aliases are not needed nowadays.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: amdtp.c
===================================================================
--- amdtp.c	(revision 1316)
+++ amdtp.c	(working copy)
@@ -1297,4 +1297,3 @@
 
 module_init(amdtp_init_module);
 module_exit(amdtp_exit_module);
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_AMDTP * 16);
Index: dv1394.c
===================================================================
--- dv1394.c	(revision 1316)
+++ dv1394.c	(working copy)
@@ -2660,4 +2660,3 @@
 
 module_init(dv1394_init_module);
 module_exit(dv1394_exit_module);
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_DV1394 * 16);
Index: raw1394.c
===================================================================
--- raw1394.c	(revision 1316)
+++ raw1394.c	(working copy)
@@ -2958,4 +2958,3 @@
 module_init(init_raw1394);
 module_exit(cleanup_raw1394);
 MODULE_LICENSE("GPL");
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16);
Index: video1394.c
===================================================================
--- video1394.c	(revision 1316)
+++ video1394.c	(working copy)
@@ -1571,4 +1571,3 @@
 
 module_init(video1394_init_module);
 module_exit(video1394_exit_module);
-MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_VIDEO1394 * 16);





