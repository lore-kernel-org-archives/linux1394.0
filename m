From: Tobias Klauser <tklauser@nuerscht.ch>
Subject: [UPDATE PATCH] drivers/ieee1394/pcilynx.c: Use the DMA_32BIT_MASK constant
Message-ID: <20050318171424.GD3356@localhost.localdomain>
References: <20050308134328.GB5311@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <20050308134328.GB5311@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 18 09:15:23 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kernel-janitors@lists.osdl.org
Cc: linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

The previous patch did not compile cleanly on all architectures so
here's a fixed one.

Use the DMA_32BIT_MASK constant from dma-mapping.h when calling
pci_set_dma_mask() or pci_set_consistent_dma_mask()
These patches include dma-mapping.h explicitly because it caused errors
on some architectures otherwise.
See http://marc.theaimsgroup.com/?t=108001993000001&r=1&w=2 for details

Signed-off-by: Tobias Klauser <tklauser@nuerscht.ch>

--- linux-2.6.11.orig/drivers/ieee1394/pcilynx.c	2005-03-02 12:50:39.000000000 +0100
+++ linux-2.6.11/drivers/ieee1394/pcilynx.c	2005-03-18 16:00:11.000000000 +0100
@@ -43,6 +43,7 @@
 #include <linux/fs.h>
 #include <linux/poll.h>
 #include <linux/kdev_t.h>
+#include <linux/dma-mapping.h>
 #include <asm/byteorder.h>
 #include <asm/atomic.h>
 #include <asm/io.h>
@@ -1527,7 +1528,7 @@ static int __devinit add_card(struct pci
 
         error = -ENXIO;
 
-        if (pci_set_dma_mask(dev, 0xffffffff))
+        if (pci_set_dma_mask(dev, DMA_32BIT_MASK))
                 FAIL("DMA address limits not supported for PCILynx hardware");
         if (pci_enable_device(dev))
                 FAIL("failed to enable PCILynx hardware");



