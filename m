Date: Sun, 31 Dec 2006 17:41:14 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/3 update2] firewire: typo in Kconfig
In-Reply-To: <tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
Message-ID: <tkrat.ad6b891ae27fcfc7@s5r6.in-berlin.de>
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Correct a typo.  Also spell FireWire consistently.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Update 2:  Yet another firewire -> FireWire.  %-|

 drivers/firewire/Kconfig |   12 ++++++------
 1 files changed, 6 insertions(+), 6 deletions(-)


Index: linux/drivers/firewire/Kconfig
===================================================================
--- linux.orig/drivers/firewire/Kconfig	2006-12-31 17:08:47.000000000 +0100
+++ linux/drivers/firewire/Kconfig	2006-12-31 17:37:06.000000000 +0100
@@ -18,17 +18,17 @@ config FW
 	  is the core support only, you will also need to select a driver for
 	  your IEEE 1394 adapter.
 
-	  This is the "JUJU" firewire stack, an alternative
-	  implementation designed for roboustness and simplicity.
+	  This is the "JUJU" FireWire stack, an alternative
+	  implementation designed for robustness and simplicity.
 
 	  To compile this driver as a module, say M here: the
 	  module will be called fw-core.
 
 config FW_OHCI
-	tristate "Support for OHCI firewire host controllers"
+	tristate "Support for OHCI FireWire host controllers"
 	depends on PCI && FW
 	help
-	  Enable this driver if you have an firewire controller based
+	  Enable this driver if you have an FireWire controller based
 	  on the OHCI specification.  For all practical purposes, this
 	  is the only chipset in use, so say Y here.
 
@@ -39,8 +39,8 @@ config FW_SBP2
 	tristate "Support for storage devices (SBP-2 protocol driver)"
 	depends on FW && SCSI
 	help
-	  This option enables you to use SBP-2 devices connected to an
-	  firewire bus.  SBP-2 devices include storage devices like
+	  This option enables you to use SBP-2 devices connected to a
+	  FireWire bus.  SBP-2 devices include storage devices like
 	  harddisks and DVD drives, also some other FireWire devices
 	  like scanners.
 


-- 
Stefan Richter
-=====-=-==- ==-- =====
http://arcgraph.de/sr/




