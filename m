From: Tobias Klauser <tklauser@nuerscht.ch>
Subject: [PATCH] drivers/ieee1394/pcilynx.c: Use the DMA_{64,32}BIT_MASK constants
Message-ID: <20050308134328.GB5311@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  8 05:43:46 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kernel-janitors@lists.osdl.org
Cc: linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

Hello,

Description: Use the DMA_{64,32}BIT_MASK constants from dma-mapping.h
when calling pci_set_dma_mask() or pci_set_consistent_dma_mask()
See http://marc.theaimsgroup.com/?t=108001993000001&r=1&w=2 for details

Signed-off-by: Tobias Klauser <tklauser@nuerscht.ch>

--- linux-2.6.11.orig/drivers/ieee1394/pcilynx.c	2005-03-02 12:50:39.000000000 +0100
+++ linux-2.6.11/drivers/ieee1394/pcilynx.c	2005-03-03 11:47:35.000000000 +0100
@@ -1527,7 +1527,7 @@ static int __devinit add_card(struct pci
 
         error = -ENXIO;
 
-        if (pci_set_dma_mask(dev, 0xffffffff))
+        if (pci_set_dma_mask(dev, DMA_32BIT_MASK))
                 FAIL("DMA address limits not supported for PCILynx hardware");
         if (pci_enable_device(dev))
                 FAIL("failed to enable PCILynx hardware");



