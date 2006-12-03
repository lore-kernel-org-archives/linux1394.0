Date: Sun, 3 Dec 2006 17:57:06 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 1/4] ieee1394: raw1394: omit unnecessary cast
Message-ID: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/ieee1394/raw1394.c
===================================================================
--- linux.orig/drivers/ieee1394/raw1394.c	2006-12-03 14:10:15.000000000 +0100
+++ linux/drivers/ieee1394/raw1394.c	2006-12-03 15:04:02.000000000 +0100
@@ -2789,7 +2789,7 @@ static int raw1394_open(struct inode *in
 	if (!fi)
 		return -ENOMEM;
 
-	fi->notification = (u8) RAW1394_NOTIFY_ON;	/* busreset notification */
+	fi->notification = RAW1394_NOTIFY_ON;	/* busreset notification */
 
 	INIT_LIST_HEAD(&fi->list);
 	fi->state = opened;

-- 
Stefan Richter
-=====-=-==- ==-- ---==
http://arcgraph.de/sr/




