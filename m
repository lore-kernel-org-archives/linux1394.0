From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: set read permission for parameter disable_irm
Message-ID: <tkrat.9d0c5efed2d08c99@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 16:28:04 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ieee1394: set read permission for parameter disable_irm
No need to hide it from /sys/module/ieee1394/parameters/.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: linux-2.6.16-rc2/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux-2.6.16-rc2.orig/drivers/ieee1394/ieee1394_core.c	2006-02-05 20:58:04.000000000 +0100
+++ linux-2.6.16-rc2/drivers/ieee1394/ieee1394_core.c	2006-02-06 01:16:15.000000000 +0100
@@ -58,7 +58,7 @@ MODULE_PARM_DESC(disable_nodemgr, "Disab
 
 /* Disable Isochronous Resource Manager functionality */
 int hpsb_disable_irm = 0;
-module_param_named(disable_irm, hpsb_disable_irm, bool, 0);
+module_param_named(disable_irm, hpsb_disable_irm, bool, 0444);
 MODULE_PARM_DESC(disable_irm,
 		 "Disable Isochronous Resource Manager functionality.");
 





