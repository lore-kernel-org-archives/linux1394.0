From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030601011818.52941cea.billfink@mindspring.com>
In-Reply-To: <20030601005019.49b4a0fc.billfink@mindspring.com>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<1053351323.3223.15.camel@ha008>
	<20030519103448.0192a933.billfink@mindspring.com>
	<1053368532.5253.3.camel@ha008>
	<20030519204226.2888ba66.billfink@mindspring.com>
	<1053401870.3558.5.camel@ha008>
	<20030601005019.49b4a0fc.billfink@mindspring.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 31 22:19:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: dan@dennedy.org, linux1394-devel@lists.sourceforge.net

On Sun, 1 Jun 2003, I wrote:

> After some further investigation, I've developed a patch for dv1394.c
> that fixes the endianness issues with recent SVN releases (anything
> after version 739).  The attached patch is against version 945, and
> xine now works fine once more with playing "live" DV streams on my
> dual 500 MHz G4 PPC system.
> 
> There were two separate endianness bugs.  One involved the xferstatus
> and the other involved next_dma.  I also moved the irq_printk for the
> xferStatus/resCount to before the if statement checking the xferstatus,
> as it is more useful there in case there is a bad xferstatus (such as
> I encountered because of the endianness bug).
> 
> Hopefully someone will commit this to SVN.

Well, I'm not sure what happened since I did attach the patch, but
somehow it didn't make it into the actual mail message that I sent,
so here it is.

						-Bill



dv1394-ppc.patch:
--------------------------------------------------------------------------------
--- .orig/dv1394.c	2003-05-18 18:19:33.000000000 -0400
+++ .mod/dv1394.c	2003-06-01 00:17:56.000000000 -0400
@@ -2298,16 +2298,15 @@
 			/* get the descriptor based on packet_buffer cursor */
 			f = video->frames[video->current_packet / MAX_PACKETS];
 			block = &(f->descriptor_pool[video->current_packet % MAX_PACKETS]);
-			xferstatus = le16_to_cpu(block->u.in.il.q[3] >> 16);
+			xferstatus = le32_to_cpu(block->u.in.il.q[3]) >> 16;
 			xferstatus &= 0x1F;
+			irq_printk("ir_tasklet_func: xferStatus/resCount [%d] = 0x%08x\n", i, le32_to_cpu(block->u.in.il.q[3]) );
 
 			/* get the current frame */
 			f = video->frames[video->active_frame];
 		
 			/* exclude empty packet */
 			if (packet_length > 8 && xferstatus == 0x11) {
-				irq_printk("ir_tasklet_func: xferStatus/resCount [%d] = 0x%08x\n", i, le32_to_cpu(block->u.in.il.q[3]) );
-			
 				/* check for start of frame */
 				/* DRD> Changed to check section type ([0]>>5==0) 
 				   and dif sequence ([1]>>4==0) */
@@ -2389,7 +2388,7 @@
 			} else {
 				prev->u.in.il.q[0] |= 3 << 20; /* enable interrupt */
 			}
-			prev->u.in.il.q[2] =  (cpu_to_le32(next_dma) | 1); /* set Z=1 */
+			prev->u.in.il.q[2] = cpu_to_le32(next_dma | 1); /* set Z=1 */
 			wmb();
 
 			/* wake up DMA in case it fell asleep */



