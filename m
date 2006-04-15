From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/7] ohci1394: make phys_dma parameter read-only
In-Reply-To: <tkrat.fd4f16ada3548b4f@s5r6.in-berlin.de>
Message-ID: <tkrat.6c288bf3ab80645a@s5r6.in-berlin.de>
References: <tkrat.54c24e630f030212@s5r6.in-berlin.de>
 <tkrat.8119ec771a2cd7e6@s5r6.in-berlin.de>
 <tkrat.fd4f16ada3548b4f@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 15 14:18:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

ohci1394: make phys_dma parameter read-only

Being able to switch physical DMA on and off at run time would be a nice
feature but a PITA to support by highlevel drivers and userspace apps.
Therefore allow it only to be set when the driver is being loaded.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: linux-2.6.17-rc1/drivers/ieee1394/ohci1394.c
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/ohci1394.c	2006-04-15 21:52:45.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/ohci1394.c	2006-04-15 21:53:09.000000000 +0200
@@ -163,7 +163,7 @@ printk(level "%s: fw-host%d: " fmt "\n" 
 
 /* Module Parameters */
 static int phys_dma = 1;
-module_param(phys_dma, int, 0644);
+module_param(phys_dma, int, 0444);
 MODULE_PARM_DESC(phys_dma, "Enable physical dma (default = 1).");
 
 static void dma_trm_tasklet(unsigned long data);





