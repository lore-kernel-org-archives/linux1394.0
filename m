Subject: RE: raw1394 recv minimal example ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1170490150.19711.3.camel@PISCES.MIT.EDU>
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
Date: Sun, 04 Feb 2007 02:10:08 -0500
Message-Id: <1170573008.26464.11.camel@PISCES.MIT.EDU>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nicolas Turro <Nicolas.Turro@inrialpes.fr>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Okay Nicolas, here is another patch to try.  I've tested this patch
pretty extensively and it solves the blank capture problem for me.  It
turns out there were two bugs I had to fix simultaneously before
anything worked.  One of them wasn't even in the firewire stack.  Please
let me know if it works for you.

By the way, during my testing prior to the fix, I observed a kernel
panic once during raw1394's iso receive functions.  This patch should
fix that too.  In short, someone who meets both of these criteria might
need this patch:

1. Uses x86_64 on an Intel processor
and
2. Has more than about 3GB of RAM

Thanks,

David

On Sat, 2007-02-03 at 03:09 -0500, David Moore wrote:
> Nicolas,
> 
> I found some bugs in video1394 that may be the cause of your black
> screen problems with libdc1394.  Could you try the attached kernel
> patch?  I generated the patch against 2.6.19 but it should apply cleanly
> to any recent kernel since video1394 does not get changed much anymore.
> 
> If this patch solves the problem for you, I would love to hear about it.


--- linux-2.6.19.x86_64/lib/swiotlb.c.orig	2007-02-03 21:20:34.000000000 -0500
+++ linux-2.6.19.x86_64/lib/swiotlb.c	2007-02-03 21:21:34.000000000 -0500
@@ -750,7 +750,7 @@
 
 	for (i = 0; i < nelems; i++, sg++)
 		if (sg->dma_address != SG_ENT_PHYS_ADDRESS(sg))
-			sync_single(hwdev, (void *) sg->dma_address,
+			sync_single(hwdev, phys_to_virt (sg->dma_address),
 				    sg->dma_length, dir, target);
 }
 
--- linux-2.6.19.x86_64/drivers/ieee1394/video1394.c.orig	2007-02-03 01:38:09.000000000 -0500
+++ linux-2.6.19.x86_64/drivers/ieee1394/video1394.c	2007-02-03 02:43:35.000000000 -0500
@@ -489,6 +489,8 @@
 			reset_ir_status(d, i);
 			d->buffer_status[d->buffer_prg_assignment[i]] = VIDEO1394_BUFFER_READY;
 			do_gettimeofday(&d->buffer_time[d->buffer_prg_assignment[i]]);
+			dma_region_sync_for_cpu (&d->dma,
+				d->buffer_prg_assignment[i] * d->buf_size, d->buf_size);
 		}
 	}
 
@@ -1094,6 +1096,8 @@
 			DBGMSG(ohci->host->id, "Starting iso transmit DMA ctx=%d",
 			       d->ctx);
 			put_timestamp(ohci, d, d->last_buffer);
+			dma_region_sync_for_device (&d->dma, v.buffer * d->buf_size,
+				d->buf_size);
 
 			/* Tell the controller where the first program is */
 			reg_write(ohci, d->cmdPtr,
@@ -1109,6 +1113,9 @@
 				      "Waking up iso transmit dma ctx=%d",
 				      d->ctx);
 				put_timestamp(ohci, d, d->last_buffer);
+				dma_region_sync_for_device (&d->dma, v.buffer * d->buf_size,
+					d->buf_size);
+
 				reg_write(ohci, d->ctrlSet, 0x1000);
 			}
 		}





