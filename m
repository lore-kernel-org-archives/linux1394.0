From: Art Haas <ahaas@airmail.net>
Subject: [PATCH] C99 initializer for drivers/ieee1394/dma.c
Message-ID: <20030102221828.GA23213@pcdebian.artsapartment.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 14:36:31 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net
Cc: Linus Torvalds <torvalds@transmeta.com>

Hi.

Here's a trivial patch for the file to convert it to C99 initializers.
The patch is against 2.5.54.

Art Haas

--- linux-2.5.54/drivers/ieee1394/dma.c.old	2002-12-16 08:07:54.000000000 -0600
+++ linux-2.5.54/drivers/ieee1394/dma.c	2003-01-02 15:48:16.000000000 -0600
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



