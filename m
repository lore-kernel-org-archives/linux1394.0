Date: Sun, 7 Jan 2007 22:33:59 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] firewire: additional help in Kconfig
In-Reply-To: <45980168.1010003@s5r6.in-berlin.de>
Message-ID: <tkrat.03e9d6609c03cb19@s5r6.in-berlin.de>
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de> 
	<tkrat.8152958199151299@s5r6.in-berlin.de> 
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de> 
	<tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de> 
	<tkrat.931f109d0b0bbf76@s5r6.in-berlin.de>
	<59ad55d30612310933t7cd45073ib2c2beded7a1afac@mail.gmail.com>
	<45980168.1010003@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Update:  Additional help for fw-ohci and fw-sbp2

 drivers/firewire/Kconfig |   25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)


Index: linux-2.6.20-rc3/drivers/firewire/Kconfig
===================================================================
--- linux-2.6.20-rc3.orig/drivers/firewire/Kconfig
+++ linux-2.6.20-rc3/drivers/firewire/Kconfig
@@ -16,11 +16,13 @@ config FW
 	  is the core support only, you will also need to select a driver for
 	  your IEEE 1394 adapter.
 
-	  This is the "JUJU" FireWire stack, an alternative
-	  implementation designed for robustness and simplicity.
+	  To compile this driver as a module, say M here: the module will be
+	  called fw-core.
 
-	  To compile this driver as a module, say M here: the
-	  module will be called fw-core.
+	  This is the "JUJU" FireWire stack, an alternative implementation
+	  designed for robustness and simplicity.  You can build either this
+	  stack, or the classic stack (the ieee1394 driver, ohci1394 etc.)
+	  or both.
 
 config FW_OHCI
 	tristate "Support for OHCI FireWire host controllers"
@@ -30,8 +32,12 @@ config FW_OHCI
 	  on the OHCI specification.  For all practical purposes, this
 	  is the only chipset in use, so say Y here.
 
-	  To compile this driver as a module, say M here: the
-	  module will be called fw-ohci.
+	  To compile this driver as a module, say M here:  The module will be
+	  called fw-ohci.
+
+	  If you also build ohci1394 of the classic IEEE 1394 driver stack,
+	  blacklist either ohci1394 or fw-ohci to let hotplug load the desired
+	  driver.
 
 config FW_SBP2
 	tristate "Support for storage devices (SBP-2 protocol driver)"
@@ -42,6 +48,13 @@ config FW_SBP2
 	  harddisks and DVD drives, also some other FireWire devices
 	  like scanners.
 
+	  To compile this driver as a module, say M here:  The module will be
+	  called fw-sbp2.
+
 	  You should also enable support for disks, CD-ROMs, etc. in the SCSI
 	  configuration section.
 
+	  If you also build sbp2 of the classic IEEE 1394 driver stack,
+	  blacklist either sbp2 or fw-sbp2 to let hotplug load the desired
+	  driver.
+


-- 
Stefan Richter
-=====-=-=== ---= --===
http://arcgraph.de/sr/




