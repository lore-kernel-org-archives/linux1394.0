From: Jody McIntyre <linux1394@modernduck.com>
Subject: PATCH: Fix broken PCILynx bus resets in 2.6.7
Message-ID: <20040620031902.GL20595@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="MAH+hnPXVZWQ5cD/"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 19 20:20:14 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

--MAH+hnPXVZWQ5cD/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


PCILynx bus resets have been broken since 2.6.6.  The attached patch is
against 2.6.7.  For details on the breakage, see my post to
linux1394-user:

http://sourceforge.net/mailarchive/forum.php?thread_id=4943685&forum_id=5387

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Jody

--MAH+hnPXVZWQ5cD/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="pcilynx-fix.diff"

diff -Nru linux-2.6.7.orig/drivers/ieee1394/pcilynx.c linux-2.6.7/drivers/ieee1394/pcilynx.c
--- linux-2.6.7.orig/drivers/ieee1394/pcilynx.c	Wed Jun 16 01:19:13 2004
+++ linux-2.6.7/drivers/ieee1394/pcilynx.c	Sat Jun 19 23:06:55 2004
@@ -500,7 +500,7 @@
         pcl.async_error_next = PCL_NEXT_INVALID;
         pcl.pcl_status = 0;
         pcl.buffer[0].control = packet->speed_code << 14 | packet->header_size;
-#ifdef __BIG_ENDIAN
+#ifndef __BIG_ENDIAN
         pcl.buffer[0].control |= PCL_BIGENDIAN;
 #endif
         pcl.buffer[0].pointer = d->header_dma;
@@ -1697,7 +1697,7 @@
         pcl.async_error_next = PCL_NEXT_INVALID;
 
         pcl.buffer[0].control = PCL_CMD_RCV | 16;
-#ifdef __BIG_ENDIAN
+#ifndef __BIG_ENDIAN
 	pcl.buffer[0].control |= PCL_BIGENDIAN;
 #endif
 	pcl.buffer[1].control = PCL_LAST_BUFF | 4080;

--MAH+hnPXVZWQ5cD/--



