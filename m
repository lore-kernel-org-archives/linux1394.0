Date: Thu, 28 Dec 2006 16:34:41 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 1/3, trivial] firewire: mark fw-core as experimental
Message-ID: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

The new stack is not yet stable WRT functionality and APIs.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/Kconfig
===================================================================
--- linux.orig/drivers/firewire/Kconfig
+++ linux/drivers/firewire/Kconfig
@@ -2,8 +2,12 @@
 
 menu "IEEE 1394 (FireWire) support (JUJU alternative stack)"
 
+comment "This is an EXPERIMENTAL set of alternative FireWire drivers."
+	depends on EXPERIMENTAL=n
+
 config FW
-	tristate "IEEE 1394 (FireWire) support (JUJU alternative stack)"
+	tristate "IEEE 1394 (FireWire) support (JUJU alternative stack, experimental)"
+	depends on EXPERIMENTAL
 	help
 	  IEEE 1394 describes a high performance serial bus, which is also
 	  known as FireWire(tm) or i.Link(tm) and is used for connecting all

-- 
Stefan Richter
-=====-=-==- ==-- ===--
http://arcgraph.de/sr/




