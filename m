Date: Thu, 15 May 2014 15:29:23 +0200
From: Jean Delvare <jdelvare@suse.de>
Subject: [PATCH] firewire: Use COMPILE_TEST for build testing
Message-ID: <20140515152923.195bad68@endymion.delvare>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stop using BROKEN as an alternative dependency for the purpose of
build testing the firewire core. The newly introduced COMPILE_TEST is
better suited for that purpose.

Signed-off-by: Jean Delvare <jdelvare@suse.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- linux-3.15-rc5.orig/drivers/firewire/Kconfig	2014-03-31 05:40:15.000000000 +0200
+++ linux-3.15-rc5/drivers/firewire/Kconfig	2014-05-15 14:42:11.193067093 +0200
@@ -1,5 +1,5 @@
 menu "IEEE 1394 (FireWire) support"
-	depends on PCI || BROKEN
+	depends on PCI || COMPILE_TEST
 	# firewire-core does not depend on PCI but is
 	# not useful without PCI controller driver
 


-- 
Jean Delvare
SUSE L3 Support



