Subject: patch missing-critical-phys_to_virt-in-lib-swiotlb.c.patch queued to
	-stable tree
From: <gregkh@suse.de>
Date: Wed, 07 Mar 2007 06:28:44 -0800
In-Reply-To: <45C643BF.80204@s5r6.in-berlin.de>
Message-Id: <20070307143019.87E29C6F2E5@imap.suse.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org, dcm@MIT.EDU, gregkh@suse.de, jbeulich@novell.com, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de
Cc: stable@kernel.org


This is a note to let you know that we have just queued up the patch titled

     Subject: Missing critical phys_to_virt in lib/swiotlb.c

to the 2.6.20-stable tree.  Its filename is

     missing-critical-phys_to_virt-in-lib-swiotlb.c.patch

A git repo of this tree can be found at 
    http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary


>>>From stable-bounces@linux.kernel.org Sun Feb  4 12:37:49 2007
From: David Moore <dcm@acm.org>
Date: Sun, 04 Feb 2007 13:39:40 -0500
Subject: Missing critical phys_to_virt in lib/swiotlb.c
To: stable@kernel.org
Cc: discuss@x86-64.org, Jan Beulich <jbeulich@novell.com>, David Moore <dcm@MIT.EDU>, akpm@linux-foundation.org, linux1394-devel <linux1394-devel@lists.sourceforge.net>
Message-ID: <45C643BF.80204@s5r6.in-berlin.de>

From: David Moore <dcm@acm.org>

Missing critical phys_to_virt in lib/swiotlb.c

Adds missing call to phys_to_virt() in the
lib/swiotlb.c:swiotlb_sync_sg() function.  Without this change, a kernel
panic will always occur whenever a SWIOTLB bounce buffer from a
scatter-gather list gets synced.  Affected are especially Intel x86_64
machines with more than about 3 GB RAM.

Signed-off-by: David Moore <dcm@acm.org>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@suse.de>

---
 lib/swiotlb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- linux-2.6.20.1.orig/lib/swiotlb.c
+++ linux-2.6.20.1/lib/swiotlb.c
@@ -750,7 +750,7 @@ swiotlb_sync_sg(struct device *hwdev, st
 
 	for (i = 0; i < nelems; i++, sg++)
 		if (sg->dma_address != SG_ENT_PHYS_ADDRESS(sg))
-			sync_single(hwdev, (void *) sg->dma_address,
+			sync_single(hwdev, phys_to_virt(sg->dma_address),
 				    sg->dma_length, dir, target);
 }
 


Patches currently in stable-queue which might be from dcm@acm.org are




