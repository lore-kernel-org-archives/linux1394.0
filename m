Date: Sat, 21 Oct 2006 01:22:36 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 1/2] ieee1394: nodemgr: small fix after sysfs errors patch
In-Reply-To: <tkrat.e44d79b8aa1375e5@s5r6.in-berlin.de>
Message-ID: <tkrat.ba1b3dce91ef3fc9@s5r6.in-berlin.de>
References: <20061010064805.GA21310@havoc.gtf.org>
	<452B5BEE.4050407@s5r6.in-berlin.de> <452B979C.9030001@garzik.org>
	<tkrat.f3f45c410340f9b2@s5r6.in-berlin.de>
	<tkrat.1904a2df7d282ffa@s5r6.in-berlin.de>
	<tkrat.e44d79b8aa1375e5@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

One hunk in "ieee1394: handle sysfs errors" was wrong.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c	2006-10-21 00:50:11.000000000 +0200
+++ linux/drivers/ieee1394/nodemgr.c	2006-10-21 00:56:06.000000000 +0200
@@ -1232,7 +1232,7 @@ int hpsb_register_protocol(struct hpsb_p
 	if (!ret)
 		nodemgr_create_drv_files(driver);
 
-	return 0;
+	return ret;
 }
 
 void hpsb_unregister_protocol(struct hpsb_protocol_driver *driver)





