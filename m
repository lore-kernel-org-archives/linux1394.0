From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 2/6] nosy module: fix warnings when building against 2.6.x
Message-ID: <20040914171934.GO25801@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 10:20:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Fixes module warnings generated when building against 2.6.x by using
irqreturn_t, etc.  Defines these if necessary to allow building against
2.4.x.

Tested on 2.6.7 and 2.4.20.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.quilt/nosy.c
===================================================================
--- nosy.quilt.orig/nosy.c	2003-08-05 18:41:25.000000000 -0400
+++ nosy.quilt/nosy.c	2004-09-13 14:53:32.841623128 -0400
@@ -37,6 +37,13 @@
 #include "nosy.h"
 #include "nosy-user.h"
 
+#ifndef IRQ_NONE
+typedef void irqreturn_t;
+#define IRQ_NONE
+#define IRQ_HANDLED
+#define IRQ_RETVAL(x)
+#endif
+
 #define PCI_DEVICE_ID_TI_PCILYNX	0x8000
 #define NOSY_MAJOR			177
 
@@ -446,7 +453,7 @@ bus_reset_handler(struct pcilynx *lynx)
 
 
 
-static void
+static irqreturn_t
 irq_handler(int irq, void *device, struct pt_regs *unused)
 {
 	struct pcilynx *lynx = (struct pcilynx *) device;
@@ -456,7 +463,7 @@ irq_handler(int irq, void *device, struc
 
 	if ((pci_int_status & PCI_INT_INT_PEND) == 0)
 		/* Not our interrupt, bail out quickly. */
-		return;
+		return IRQ_NONE;
 
 	if ((pci_int_status & PCI_INT_P1394_INT) != 0) {
 		u32 link_int_status;
@@ -477,7 +484,10 @@ irq_handler(int irq, void *device, struc
 	if ((pci_int_status & PCI_INT_DMA0_HLT) > 0) {
 		packet_handler(lynx);
 		run_pcl(lynx, lynx->rcv_start_pcl_bus, 0);
+		return IRQ_HANDLED;
 	}
+
+	return IRQ_NONE;
 }
 
 static void



