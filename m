From: Art Haas <ahaas@airmail.net>
Subject: [PATCH] C99 initializer patch for drivers/ieee1394/dma.c
Message-ID: <20021216210949.GB19131@debian>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 16 13:35:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net
Cc: Linus Torvalds <torvalds@transmeta.com>

Hi.

Here's a trivial C99 conversion patch for the file. The patch is against
2.5.52.

Art Haas

--- linux-2.5.52/drivers/ieee1394/dma.c.old	2002-12-16 08:07:54.000000000 -0600
+++ linux-2.5.52/drivers/ieee1394/dma.c	2002-12-16 15:05:22.000000000 -0600
@@ -210,7 +210,7 @@
 }
 
 static struct vm_operations_struct dma_region_vm_ops = {
-	nopage: dma_region_pagefault,
+	.nopage	= dma_region_pagefault,
 };
 
 int dma_region_mmap(struct dma_region *dma, struct file *file, struct vm_area_struct *vma)
-- 
They that can give up essential liberty to obtain a little temporary safety
deserve neither liberty nor safety.
 -- Benjamin Franklin, Historical Review of Pennsylvania, 1759



