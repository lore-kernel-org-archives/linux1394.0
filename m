Date: Wed, 7 Mar 2007 08:57:49 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: patch missing-critical-phys_to_virt-in-lib-swiotlb.c.patch queued
	to -stable tree
In-Reply-To: <20070307003136.07348C6BECC@imap.suse.de>
Message-ID: <tkrat.d7c20505573eccb7@s5r6.in-berlin.de>
References: <45C643BF.80204@s5r6.in-berlin.de>
	<20070307003136.07348C6BECC@imap.suse.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gregkh@suse.de
Cc: dcm@MIT.EDU, linux1394-devel@lists.sourceforge.net, stable@kernel.org, jbeulich@novell.com

gregkh@suse.de wrote:
> This is a note to let you know that we have just queued up the patch titled
> 
>      Subject: Missing critical phys_to_virt in lib/swiotlb.c
> 
> to the 2.6.20-stable tree.
[...]
> Message-ID: <45C643BF.80204@s5r6.in-berlin.de>
> 
> From: Stefan Richter <stefanr@s5r6.in-berlin.de>
[...]

Note, David Moore <dcm@acm.org> is the actual author, and maybe you'd also
like a better patch description. Here is the one from 2.6.19.6, plus a
sentence about most affected machines.


Subject: [PATCH] Missing critical phys_to_virt in lib/swiotlb.c
Date: Sun, 04 Feb 2007 13:39:40 -0500
From: David Moore <dcm@acm.org>

Missing critical phys_to_virt in lib/swiotlb.c
    
Adds missing call to phys_to_virt() in the
lib/swiotlb.c:swiotlb_sync_sg() function.  Without this change, a kernel
panic will always occur whenever a SWIOTLB bounce buffer from a
scatter-gather list gets synced.  Affected are especially Intel x86_64
machines with more than about 3 GB RAM.
    
Signed-off-by: David Moore <dcm@acm.org>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

--- linux-2.6.19.x86_64/lib/swiotlb.c.orig	2007-02-04 13:18:41.000000000 -0500
+++ linux-2.6.19.x86_64/lib/swiotlb.c	2007-02-04 13:19:43.000000000 -0500
@@ -750,7 +750,7 @@ swiotlb_sync_sg(struct device *hwdev, st
 
 	for (i = 0; i < nelems; i++, sg++)
 		if (sg->dma_address != SG_ENT_PHYS_ADDRESS(sg))
-			sync_single(hwdev, (void *) sg->dma_address,
+			sync_single(hwdev, phys_to_virt(sg->dma_address),
 				    sg->dma_length, dir, target);
 }
 

-- 
Stefan Richter
-=====-=-=== --== --===
http://arcgraph.de/sr/




