Date: Fri, 2 Jun 2006 22:20:17 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2.6.17-rc5-mm2 13/18] ohci1394: make phys_dma parameter
	read-only
In-Reply-To: <tkrat.39c0a660f27b4e91@s5r6.in-berlin.de>
Message-ID: <tkrat.4daedad8356d5ae7@s5r6.in-berlin.de>
References: <tkrat.10011841414bfa88@s5r6.in-berlin.de>
	<tkrat.31172d1c0b7ae8e8@s5r6.in-berlin.de>
	<tkrat.51c50df7e692bbfa@s5r6.in-berlin.de>
	<tkrat.f22d0694697e6d7a@s5r6.in-berlin.de>
	<tkrat.ecb0be3f1632e232@s5r6.in-berlin.de>
	<tkrat.687a0a2c67fa40c6@s5r6.in-berlin.de>
	<tkrat.f35772c971022262@s5r6.in-berlin.de>
	<tkrat.df7a29e56d67dd0a@s5r6.in-berlin.de>
	<tkrat.29d9bcd5406eb937@s5r6.in-berlin.de>
	<tkrat.9a30b61b3f17e5ac@s5r6.in-berlin.de>
	<tkrat.5222feb4e2593ac0@s5r6.in-berlin.de>
	<tkrat.5fcbbb70f827a5c2@s5r6.in-berlin.de>
	<tkrat.39c0a660f27b4e91@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@ubuntu.com>, linux-kernel@vger.kernel.org

Ability to switch physical DMA on and off at run time would be a nice
feature but a PITA to support by highlevel drivers and userspace apps.
Therefore allow it only to be set when the driver is being loaded.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: linux-2.6.17-rc5-mm2/drivers/ieee1394/ohci1394.c
===================================================================
--- linux-2.6.17-rc5-mm2.orig/drivers/ieee1394/ohci1394.c	2006-06-01 20:55:45.000000000 +0200
+++ linux-2.6.17-rc5-mm2/drivers/ieee1394/ohci1394.c	2006-06-01 20:55:46.000000000 +0200
@@ -163,7 +163,7 @@ printk(level "%s: fw-host%d: " fmt "\n" 
 
 /* Module Parameters */
 static int phys_dma = 1;
-module_param(phys_dma, int, 0644);
+module_param(phys_dma, int, 0444);
 MODULE_PARM_DESC(phys_dma, "Enable physical dma (default = 1).");
 
 static void dma_trm_tasklet(unsigned long data);





