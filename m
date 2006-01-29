From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] ieee1394: allow building with absolute SUBDIRS path
Message-ID: <tkrat.99beba89f85eb443@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 29 09:21:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Johannes Berg <johannes@sipsolutions.net>

ieee1394: allow building with absolute SUBDIRS path

This patch allows building the modules with an absolute SUBDIRS path,
especially for building them out of tree.

Signed-off-by: Johannes Berg <johannes@sipsolutions.net>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
(update: rediff against current tree)

Index: linux-2.6.16-rc1/drivers/ieee1394/Makefile
===================================================================
--- linux-2.6.16-rc1.orig/drivers/ieee1394/Makefile	2006-01-17 08:44:47.000000000 +0100
+++ linux-2.6.16-rc1/drivers/ieee1394/Makefile	2006-01-27 18:59:11.000000000 +0100
@@ -16,7 +16,7 @@ obj-$(CONFIG_IEEE1394_DV1394) += dv1394.
 obj-$(CONFIG_IEEE1394_ETH1394) += eth1394.o
 
 quiet_cmd_oui2c = OUI2C   $@
-      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
+      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@
 
 targets := oui.c
 $(obj)/oui.o: $(obj)/oui.c





