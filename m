Message-ID: <41CC5805.7090401@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [SVN-Commits] rev 1239 - trunk
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>	 <41CB6383.6010300@s5r6.in-berlin.de> <1103854707.3839.9.camel@kino.dennedy.org> <41CBEEFF.5070505@s5r6.in-berlin.de> <41CC512F.6090700@s5r6.in-berlin.de>
In-Reply-To: <41CC512F.6090700@s5r6.in-berlin.de>
Content-Type: multipart/mixed;
 boundary="------------040203090208060204000702"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 09:55:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org

This is a multi-part message in MIME format.
--------------040203090208060204000702
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

I wrote:
> init_raw1394() is executed until and including
> 
>     ret = devfs_mk_cdev(MKDEV(
>         IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
>         S_IFCHR | S_IRUSR | S_IWUSR, RAW1394_DEVICE_NAME);
>     if (ret)
>         goto out_class;
> 
> ret is -17 here, which appears to be -EEXIST, "file exists".

The difference to the las working revision 1238 is, that there was no 
error check of devfs_mk_cdev(). The attached mod works for me. :-)
-- 
Stefan Richter
-=====-=-=-- ==-- ==---
http://arcgraph.de/sr/

--------------040203090208060204000702
Content-Type: text/x-patch;
 name="raw1394-init-mkdev.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="raw1394-init-mkdev.diff"

Index: raw1394.c
===================================================================
--- raw1394.c	(Revision 1240)
+++ raw1394.c	(Arbeitskopie)
@@ -2908,12 +2908,9 @@
 		goto out_unreg;
 	}
 	
-	ret = devfs_mk_cdev(MKDEV(
+	devfs_mk_cdev(MKDEV(
 		IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
 		S_IFCHR | S_IRUSR | S_IWUSR, RAW1394_DEVICE_NAME);
-	if (ret)
-		goto out_class;
-
 	cdev_init(&raw1394_cdev, &raw1394_fops);
 	raw1394_cdev.owner = THIS_MODULE;
 	kobject_set_name(&raw1394_cdev.kobj, RAW1394_DEVICE_NAME);
@@ -2936,7 +2933,6 @@
 
 out_dev:
 	devfs_remove(RAW1394_DEVICE_NAME);
-out_class:
 	class_simple_device_remove(MKDEV(
 		IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16));
 out_unreg:

--------------040203090208060204000702--



