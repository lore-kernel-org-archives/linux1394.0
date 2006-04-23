From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/7 take_2] ohci1394: make phys_dma parameter read-only
In-Reply-To: <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de>
Message-ID: <tkrat.2aeb5521500e946a@s5r6.in-berlin.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
 <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
 <tkrat.ef33717d71fc154f@s5r6.in-berlin.de>
 <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 05:36:02 2006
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
---
no change since first take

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





