Subject: patch missing-critical-phys_to_virt-in-lib-swiotlb.c.patch queued to
	-stable tree
From: <gregkh@suse.de>
Date: Tue, 06 Mar 2007 16:30:02 -0800
In-Reply-To: <45C643BF.80204@s5r6.in-berlin.de>
Message-Id: <20070307003136.07348C6BECC@imap.suse.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de, dcm@MIT.EDU, gregkh@suse.de, jbeulich@novell.com, linux1394-devel@lists.sourceforge.net
Cc: stable@kernel.org


This is a note to let you know that we have just queued up the patch titled

     Subject: Missing critical phys_to_virt in lib/swiotlb.c

to the 2.6.20-stable tree.  Its filename is

     missing-critical-phys_to_virt-in-lib-swiotlb.c.patch

A git repo of this tree can be found at 
    http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary


>>>From stable-bounces@linux.kernel.org Sun Feb  4 12:37:49 2007
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date: Sun, 04 Feb 2007 21:36:15 +0100
Subject: Missing critical phys_to_virt in lib/swiotlb.c
To: stable@kernel.org
Cc: discuss@x86-64.org, Jan Beulich <jbeulich@novell.com>, David Moore <dcm@MIT.EDU>, akpm@linux-foundation.org, linux1394-devel <linux1394-devel@lists.sourceforge.net>
Message-ID: <45C643BF.80204@s5r6.in-berlin.de>

From: Stefan Richter <stefanr@s5r6.in-berlin.de>

David Moore wrote:
[...]
> considering the severity of this one-liner bug, I would like to
> request that this simplified patch make it into 2.6.20, despite how
> close we are to the final cut.

So we were too close. Maybe the -stable team likes to have it in 2.6.20.1.

> It fixes real crashes:
> http://lists.opensuse.org/opensuse-bugs/2006-12/msg02943.html
> http://qa.mandriva.com/show_bug.cgi?id=28224
> http://www.pchdtv.com/forum/viewtopic.php?t=2063&sid=a959a14a4c2db0eebaab7b0df56103ce

and FireWire crashes too.


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@suse.de>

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
-=====-=-=== --=- --=--
http://arcgraph.de/sr/

_______________________________________________
stable mailing list
stable@linux.kernel.org
http://linux.kernel.org/mailman/listinfo/stable


Patches currently in stable-queue which might be from stefanr@s5r6.in-berlin.de are




