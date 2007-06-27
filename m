Date: Wed, 27 Jun 2007 16:04:33 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: trivial fixes to fw-sbp2.c
Message-ID: <20070627200433.GA20043@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On my 2.6.18-based system, I can't compile fw-sbp2.c for ia-64 unless it
explicitly includes linux/pci.h.  I don't know if later 2.6 kernels
still have that requirement, but it doesn't seem to hurt.

The second fix is replacing a cast with a container_of().  As long as
nobody reorders the structure elements, they do the same thing, but
container_of() is more readable.

			-- JF

--- fw-sbp2.c.old	2007-06-22 15:14:50.000000000 -0400
+++ fw-sbp2.c	2007-06-27 14:47:16.000000000 -0400
@@ -37,6 +37,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/blkdev.h>
 #include <linux/timer.h>
+#include <linux/pci.h>
 
 #include <scsi/scsi.h>
 #include <scsi/scsi_cmnd.h>
@@ -398,7 +399,7 @@
 complete_management_orb(struct sbp2_orb *base_orb, struct sbp2_status *status)
 {
 	struct sbp2_management_orb *orb =
-	    (struct sbp2_management_orb *)base_orb;
+	    container_of(base_orb, struct sbp2_management_orb, base);
 
 	if (status)
 		memcpy(&orb->status, status, sizeof(*status));



