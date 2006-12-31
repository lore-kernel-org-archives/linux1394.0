Date: Sun, 31 Dec 2006 17:21:49 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: firewire: additional help in Kconfig
In-Reply-To: <tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>
Message-ID: <tkrat.931f109d0b0bbf76@s5r6.in-berlin.de>
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
	<tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Applies after patch "firewire: typo in Kconfig".

 drivers/firewire/Kconfig |   12 ++++++++----
 1 files changed, 8 insertions(+), 4 deletions(-)


Index: linux/drivers/firewire/Kconfig
===================================================================
--- linux.orig/drivers/firewire/Kconfig	2006-12-31 17:10:05.000000000 +0100
+++ linux/drivers/firewire/Kconfig	2006-12-31 17:11:45.000000000 +0100
@@ -16,11 +16,15 @@ config FW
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
+	  or both stacks together.  If you build both, you should blacklist
+	  one of ohci1394 or fw-ohci or ensure otherwise that only the
+	  desired driver stack is loaded.
 
 config FW_OHCI
 	tristate "Support for OHCI firewire host controllers"


-- 
Stefan Richter
-=====-=-==- ==-- =====
http://arcgraph.de/sr/




