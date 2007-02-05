Date: Mon, 5 Feb 2007 18:57:41 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] ieee1394: video1394: DMA fix
In-Reply-To: <1170606585.26464.24.camel@PISCES.MIT.EDU>
Message-ID: <tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>
References: <20070202183848640.00000003564@rodal> 
	<1170490150.19711.3.camel@PISCES.MIT.EDU> 
	<1170573008.26464.11.camel@PISCES.MIT.EDU> 
	<45C5A5C2.3000703@s5r6.in-berlin.de>
	<1170606585.26464.24.camel@PISCES.MIT.EDU>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Date: Sat, 03 Feb 2007 03:09:09 -0500
From: David Moore <dcm@MIT.EDU>
Subject: RE: raw1394 recv minimal example ?

From: David Moore <dcm@acm.org>
Subject: ieee1394: video1394: DMA fix

This together with the phys_to_virt fix in lib/swiotlb.c::swiotlb_sync_sg
fixes video1394 DMA on machines with DMA bounce buffers, especially Intel
x86-64 machines with > 3GB RAM.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/video1394.c |    8 ++++++++
 1 file changed, 8 insertions(+)

Update: description, whitespace
David, is this OK for submission? Would you sign off on it?


BTW, I noticed a major drawback with dma_region_sync_for_cpu()/
_device():  While the actual work done by pci_dma_sync_sg_for_cpu()/
_device() is a no-op on several architectures, especially popular 32bit
ones, they still call dma_region_find() twice each.

So this bugfix for > 3GB RAM adds wasted CPU overhead for machines whose
entire RAM is PCI-DMA-able. Any ideas? --- Ideally, the isochronous 1394
drivers should be made to work with standard DMA mapping functions
instead of ieee1394's dma part.


Index: linux-2.6.20-rc5/drivers/ieee1394/video1394.c
===================================================================
--- linux-2.6.20-rc5.orig/drivers/ieee1394/video1394.c
+++ linux-2.6.20-rc5/drivers/ieee1394/video1394.c
@@ -489,6 +489,9 @@ static void wakeup_dma_ir_ctx(unsigned l
 			reset_ir_status(d, i);
 			d->buffer_status[d->buffer_prg_assignment[i]] = VIDEO1394_BUFFER_READY;
 			do_gettimeofday(&d->buffer_time[d->buffer_prg_assignment[i]]);
+			dma_region_sync_for_cpu(&d->dma,
+				d->buffer_prg_assignment[i] * d->buf_size,
+				d->buf_size);
 		}
 	}
 
@@ -1096,6 +1099,8 @@ static long video1394_ioctl(struct file 
 			DBGMSG(ohci->host->id, "Starting iso transmit DMA ctx=%d",
 			       d->ctx);
 			put_timestamp(ohci, d, d->last_buffer);
+			dma_region_sync_for_device(&d->dma,
+				v.buffer * d->buf_size, d->buf_size);
 
 			/* Tell the controller where the first program is */
 			reg_write(ohci, d->cmdPtr,
@@ -1111,6 +1116,9 @@ static long video1394_ioctl(struct file 
 				      "Waking up iso transmit dma ctx=%d",
 				      d->ctx);
 				put_timestamp(ohci, d, d->last_buffer);
+				dma_region_sync_for_device(&d->dma,
+					v.buffer * d->buf_size, d->buf_size);
+
 				reg_write(ohci, d->ctrlSet, 0x1000);
 			}
 		}


-- 
Stefan Richter
-=====-=-=== --=- --=-=
http://arcgraph.de/sr/




