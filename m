Date: Sun, 21 Jan 2007 20:50:57 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 7/7] firewire: fw-ohci: remove unnecessary macro
In-Reply-To: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
Message-ID: <tkrat.b7cedd2eb491b678@s5r6.in-berlin.de>
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Cleans up after patch "Add PCI class ID for firewire OHCI controllers".

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c	2007-01-21 20:08:27.000000000 +0100
+++ linux/drivers/firewire/fw-ohci.c	2007-01-21 20:16:02.000000000 +0100
@@ -23,6 +23,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/pci.h>
+#include <linux/pci_ids.h>
 #include <linux/delay.h>
 #include <linux/poll.h>
 #include <linux/dma-mapping.h>
@@ -169,9 +170,6 @@ extern inline struct fw_ohci *fw_ohci(st
 #define OHCI1394_PCI_HCI_Control	0x40
 #define SELF_ID_BUF_SIZE		0x800
 
-/* FIXME: Move this to linux/pci_ids.h */
-#define PCI_CLASS_SERIAL_FIREWIRE_OHCI	0x0c0010
-
 static char ohci_driver_name[] = KBUILD_MODNAME;
 
 extern inline void reg_write(const struct fw_ohci *ohci, int offset, u32 data)


-- 
Stefan Richter
-=====-=-=== ---= =-=-=
http://arcgraph.de/sr/




