From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 6/7 take_2] sbp2: clean up defconfigs
In-Reply-To: <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de>
Message-ID: <tkrat.19ff6a7c10f817e5@s5r6.in-berlin.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
 <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
 <tkrat.ef33717d71fc154f@s5r6.in-berlin.de>
 <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de>
 <tkrat.2aeb5521500e946a@s5r6.in-berlin.de>
 <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de>
 <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 05:44:02 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

sbp2: clean up defconfigs

The option CONFIG_IEEE1394_SBP2_PHYS_DMA was killed by patch
"sbp2: automatically handle absence of physical dma".
Remove appearances of this option in default .config files.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
no change since first take

Index: linux-2.6.17-rc1/arch/powerpc/configs/g5_defconfig
===================================================================
--- linux-2.6.17-rc1.orig/arch/powerpc/configs/g5_defconfig	2006-04-08 09:13:13.000000000 +0200
+++ linux-2.6.17-rc1/arch/powerpc/configs/g5_defconfig	2006-04-15 21:55:05.000000000 +0200
@@ -556,7 +556,6 @@ CONFIG_IEEE1394_OHCI1394=y
 #
 CONFIG_IEEE1394_VIDEO1394=m
 CONFIG_IEEE1394_SBP2=m
-# CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
 CONFIG_IEEE1394_ETH1394=m
 CONFIG_IEEE1394_DV1394=m
 CONFIG_IEEE1394_RAWIO=y
Index: linux-2.6.17-rc1/arch/powerpc/configs/pmac32_defconfig
===================================================================
--- linux-2.6.17-rc1.orig/arch/powerpc/configs/pmac32_defconfig	2006-04-08 09:13:13.000000000 +0200
+++ linux-2.6.17-rc1/arch/powerpc/configs/pmac32_defconfig	2006-04-15 21:55:05.000000000 +0200
@@ -739,7 +739,6 @@ CONFIG_IEEE1394_OHCI1394=m
 #
 CONFIG_IEEE1394_VIDEO1394=m
 CONFIG_IEEE1394_SBP2=m
-# CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
 CONFIG_IEEE1394_ETH1394=m
 CONFIG_IEEE1394_DV1394=m
 CONFIG_IEEE1394_RAWIO=m
Index: linux-2.6.17-rc1/arch/powerpc/configs/ppc64_defconfig
===================================================================
--- linux-2.6.17-rc1.orig/arch/powerpc/configs/ppc64_defconfig	2006-04-08 09:13:13.000000000 +0200
+++ linux-2.6.17-rc1/arch/powerpc/configs/ppc64_defconfig	2006-04-15 21:55:05.000000000 +0200
@@ -585,7 +585,6 @@ CONFIG_IEEE1394_OHCI1394=y
 #
 CONFIG_IEEE1394_VIDEO1394=m
 CONFIG_IEEE1394_SBP2=m
-# CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
 CONFIG_IEEE1394_ETH1394=m
 CONFIG_IEEE1394_DV1394=m
 CONFIG_IEEE1394_RAWIO=y
Index: linux-2.6.17-rc1/arch/ppc/configs/prep_defconfig
===================================================================
--- linux-2.6.17-rc1.orig/arch/ppc/configs/prep_defconfig	2006-04-08 09:14:21.000000000 +0200
+++ linux-2.6.17-rc1/arch/ppc/configs/prep_defconfig	2006-04-15 21:56:09.000000000 +0200
@@ -613,7 +613,6 @@ CONFIG_IEEE1394_OHCI1394=m
 #
 CONFIG_IEEE1394_VIDEO1394=m
 CONFIG_IEEE1394_SBP2=m
-# CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
 CONFIG_IEEE1394_ETH1394=m
 CONFIG_IEEE1394_DV1394=m
 CONFIG_IEEE1394_RAWIO=m





