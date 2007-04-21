Date: Sat, 21 Apr 2007 21:02:52 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: remove garbage from Kconfig
In-Reply-To: <tkrat.35ad9ef1322ef863@s5r6.in-berlin.de>
Message-ID: <tkrat.26a72b5c223fe103@s5r6.in-berlin.de>
References: <tkrat.35ad9ef1322ef863@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/Kconfig |    2 --
 1 file changed, 2 deletions(-)

Index: linux/drivers/ieee1394/Kconfig
===================================================================
--- linux.orig/drivers/ieee1394/Kconfig
+++ linux/drivers/ieee1394/Kconfig
@@ -1,5 +1,3 @@
-# -*- shell-script -*-
-
 menu "IEEE 1394 (FireWire) support"
 
 source "drivers/firewire/Kconfig"

-- 
Stefan Richter
-=====-=-=== -=-- =-=-=
http://arcgraph.de/sr/




