Message-ID: <445FAA60.1070107@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: [patch] some performance optimisations for review
Content-Type: multipart/mixed;
 boundary="------------040905020903070906050106"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  8 13:31:06 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------040905020903070906050106
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

I have some performance optimisations to the ieee1394 kernel modules 
that I'd like you all to review for inclusion. Some are still a little 
rough, but I'd like to get some feedback before I put any more effort in 
them.

They are made against the 2.6.15.5 kernel modules that are updated with 
the patch by Stefan Richter 
(http://me.in-berlin.de/~s5r6/linux1394/updates/) to sync them up to the 
GIT versions.

The optimisations are:
 iso.c:
  - implement the increment_and_wrap(x,n) function to implement (x+1)%n
  - add unlikely() to some error condition tests (not all)

 ohci1394.c:
  - implement the increment_and_wrap(x,n) function to implement (x+1)%n
    implement the decrement_and_wrap(x,n) function to implement (x-1+n)%n
  - add unlikely() to some error condition tests (not all)
  - split the ohci_schedule_iso_tasklets into a TX and a RX specific 
inline function
  - introduce a new variable event_left to break the depencies between 
an variable modification and a branch dependant on this variable.
  - reorder the processing of interrupt events by the frequency at which 
they (can) occur, and allow early exit of the interrupt routine when no 
more events are to be processed.

 raw1394.c:
  - implement the increment_and_wrap(x,n) function to implement (x+1)%n

Thx,

Pieter

PS: I know I don't give any profiling information, and some might want 
it, but it is a pain in the ass. All profiling I have done indicates 
that these optimisations make a positive difference. The only thing is 
that I don't think they are very thrustworthy, i.e. statistically 
relevant. I do believe that the changes I propose are inherently better 
(performance wise) than the current code.

--------------040905020903070906050106
Content-Type: text/x-patch;
 name="pp2.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="pp2.patch"

diff -u git/iso.c git-pp2/iso.c
--- git/iso.c	2006-05-01 12:12:15.589985035 +0200
+++ git-pp2/iso.c	2006-05-06 01:05:17.696584160 +0200
@@ -13,6 +13,18 @@
 #include <linux/sched.h>
 #include "iso.h"
 
+/* This implements
+   x = (x+1) % n
+   using a branch based implementation
+ */
+static inline int increment_and_wrap(int x, int n)
+{
+  ++x;
+  if (x >= n)
+    x = 0;
+  return x;
+}
+
 void hpsb_iso_stop(struct hpsb_iso *iso)
 {
 	if (!(iso->flags & HPSB_ISO_DRIVER_STARTED))
@@ -336,19 +348,19 @@
 	unsigned long flags;
 	int rv;
 
-	if (iso->type != HPSB_ISO_XMIT)
+	if (unlikely(iso->type != HPSB_ISO_XMIT))
 		return -EINVAL;
 
 	/* is there space in the buffer? */
-	if (iso->n_ready_packets <= 0) {
+	if (unlikely(iso->n_ready_packets <= 0)) {
 		return -EBUSY;
 	}
 
 	info = &iso->infos[iso->first_packet];
 
 	/* check for bogus offset/length */
-	if (hpsb_iso_check_offset_len
-	    (iso, offset, len, &info->offset, &info->len))
+	if (unlikely(hpsb_iso_check_offset_len
+	    (iso, offset, len, &info->offset, &info->len)))
 		return -EFAULT;
 
 	info->tag = tag;
@@ -361,8 +373,8 @@
 		goto out;
 
 	/* increment cursors */
-	iso->first_packet = (iso->first_packet + 1) % iso->buf_packets;
-	iso->xmit_cycle = (iso->xmit_cycle + 1) % 8000;
+	iso->first_packet = increment_and_wrap(iso->first_packet, iso->buf_packets);
+	iso->xmit_cycle = increment_and_wrap(iso->xmit_cycle,8000);
 	iso->n_ready_packets--;
 
 	if (iso->prebuffer != 0) {
@@ -401,7 +413,7 @@
 
 	iso->xmit_cycle = cycle;
 	iso->n_ready_packets++;
-	iso->pkt_dma = (iso->pkt_dma + 1) % iso->buf_packets;
+	iso->pkt_dma = increment_and_wrap(iso->pkt_dma, iso->buf_packets);
 
 	if (iso->n_ready_packets == iso->buf_packets || error != 0) {
 		/* the buffer has run empty! */
@@ -433,7 +445,7 @@
 		info->tag = tag;
 		info->sy = sy;
 
-		iso->pkt_dma = (iso->pkt_dma + 1) % iso->buf_packets;
+		iso->pkt_dma = increment_and_wrap(iso->pkt_dma, iso->buf_packets);
 		iso->n_ready_packets++;
 	}
 
@@ -457,7 +469,7 @@
 		if (rv)
 			break;
 
-		iso->first_packet = (iso->first_packet + 1) % iso->buf_packets;
+		iso->first_packet = increment_and_wrap(iso->first_packet, iso->buf_packets);
 		iso->n_ready_packets--;
 
 		/* release memory from packets discarded when queue was full  */
Only in git-pp2: iso.c~
diff -u git/ohci1394.c git-pp2/ohci1394.c
--- git/ohci1394.c	2006-05-01 12:12:13.923985040 +0200
+++ git-pp2/ohci1394.c	2006-05-06 01:14:11.128490184 +0200
@@ -214,6 +214,29 @@
 #define packet_swab(w,x)
 #endif /* !LITTLE_ENDIAN */
 
+/* This implements
+   x = (x+1) % n
+   using a branch based implementation
+ */
+static inline int increment_and_wrap(int x, int n)
+{
+  ++x;
+  if (x >= n)
+    x = 0;
+  return x;
+}
+/* This implements
+   x = (x+n-1) % n
+   using a branch based implementation
+ */
+static inline int decrement_and_wrap(int x, int n)
+{
+  --x;
+  if (x == -1)
+    x = n-1;
+  return x;
+}
+
 /***********************************
  * IEEE-1394 functionality section *
  ***********************************/
@@ -825,7 +848,7 @@
 
 	/* queue the packet in the appropriate context queue */
 	list_add_tail(&packet->driver_list, &d->fifo_list);
-	d->prg_ind = (d->prg_ind + 1) % d->num_desc;
+	d->prg_ind = increment_and_wrap(d->prg_ind, d->num_desc);
 }
 
 /*
@@ -1617,7 +1640,7 @@
 	/* have we released enough memory for one block? */
 	while (recv->released_bytes > recv->buf_stride) {
 		ohci_iso_recv_release_block(recv, recv->block_reader);
-		recv->block_reader = (recv->block_reader + 1) % recv->nblocks;
+		recv->block_reader = increment_and_wrap(recv->block_reader,recv->nblocks);
 		recv->released_bytes -= recv->buf_stride;
 	}
 }
@@ -1759,6 +1782,8 @@
 
 		unsigned char event = xferstatus & 0x1F;
 
+		int next_block;
+
 		if (!event) {
 			/* nothing has happened to this block yet */
 			break;
@@ -1785,9 +1810,11 @@
 		im->status = recv->buf_stride;
 
 		/* advance block_dma */
-		recv->block_dma = (recv->block_dma + 1) % recv->nblocks;
-
-		if ((recv->block_dma+1) % recv->nblocks == recv->block_reader) {
+		recv->block_dma = increment_and_wrap(recv->block_dma, recv->nblocks);
+		
+		/* check for overflow */
+		next_block=increment_and_wrap(recv->block_dma, recv->nblocks);
+		if (next_block == recv->block_reader) {
 			atomic_inc(&iso->overflows);
 			DBGMSG("ISO reception overflow - "
 			       "ran out of DMA blocks");
@@ -2053,7 +2080,7 @@
 
 	/* check that the packet doesn't cross a page boundary
 	   (we could allow this if we added OUTPUT_MORE descriptor support) */
-	if (cross_bound(info->offset, info->len)) {
+	if (unlikely(cross_bound(info->offset, info->len))) {
 		PRINT(KERN_ERR,
 		      "rawiso xmit: packet %u crosses a page boundary",
 		      iso->first_packet);
@@ -2285,9 +2312,17 @@
 	}
 }
 
-static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
-				       quadlet_t rx_event,
-				       quadlet_t tx_event)
+/* Pieter Palmers <pieterpalmers@users.sourceforge.net>: 
+*
+* Split the ohci_schedule_iso_tasklets function into
+* two separate ones to optimize performance. We know 
+* wether it is a TX or a RX event when we receive it 
+* in the interrupt handler.
+*
+* inline them for the same preformance reason.
+*/
+static __inline__ void ohci_schedule_iso_tx_tasklet(struct ti_ohci *ohci,
+				                quadlet_t tx_event)
 {
 	struct ohci1394_iso_tasklet *t;
 	unsigned long mask;
@@ -2298,9 +2333,26 @@
 	list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
 		mask = 1 << t->context;
 
-		if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
+		if (t->type == OHCI_ISO_TRANSMIT && (tx_event & mask))
 			tasklet_schedule(&t->tasklet);
-		else if (rx_event & mask)
+	}
+
+	spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
+}
+
+static __inline__ void ohci_schedule_iso_rx_tasklet(struct ti_ohci *ohci,
+				                quadlet_t rx_event)
+{
+	struct ohci1394_iso_tasklet *t;
+	unsigned long mask;
+	unsigned long flags;
+
+	spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);
+
+	list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
+		mask = 1 << t->context;
+
+		if (t->type != OHCI_ISO_TRANSMIT && (rx_event & mask))
 			tasklet_schedule(&t->tasklet);
 	}
 
@@ -2310,7 +2362,7 @@
 static irqreturn_t ohci_irq_handler(int irq, void *dev_id,
                              struct pt_regs *regs_are_unused)
 {
-	quadlet_t event, node_id;
+	quadlet_t event, event_left, node_id;
 	struct ti_ohci *ohci = (struct ti_ohci *)dev_id;
 	struct hpsb_host *host = ohci->host;
 	int phyid = -1, isroot = 0;
@@ -2324,6 +2376,25 @@
 	reg_write(ohci, OHCI1394_IntEventClear, event & ~OHCI1394_busReset);
 	spin_unlock_irqrestore(&ohci->event_lock, flags);
 
+	/* Use another variable to keep track of the already processed events.
+	 * This breaks the depencies between the variable update and the branch
+	 * based upon this variable:
+	 * 	if (event & flag) {
+	 *		...
+	 *		event &= ~flag; 
+	 *	}
+	 *	if (event & other_flag) {
+	 *
+	 * becomes:
+	 * 	if (event & flag) {
+	 *		...
+	 *		event_left &= ~flag; 
+	 *	}
+	 *	if (event & other_flag) {
+	 *
+	 */
+	event_left=event;
+
 	if (!event)
 		return IRQ_NONE;
 
@@ -2336,6 +2407,109 @@
 	}
 
 	DBGMSG("IntEvent: %08x", event);
+	/* Pieter Palmers <pieterpalmers@users.sourceforge.net>: 
+	 *
+	 * The interrupt handler routine is split into two parts: 
+	 * 1) high-frequency interrupts 
+	 *    1.1) ISO packets
+	 *    1.2) async packets
+	 * 2) low-frequency interrupts (e.g. errors, busreset, selfid, ...)
+	 * 
+	 * The ISO interrupts are processed first.
+	 * When these are done, the code checks if there are still interrupts
+	 * to be processed. 
+	 * If so, it continues to process the ASYNC interrupts. 
+	 * If there are still interrupts left, the others are processed.
+	 * If not, the other processing is bypassed.
+	 */
+
+	/* 
+	 * Isochronous interrupt, very high-frequent if running.
+	 */
+	if (event & OHCI1394_isochRx) {
+		quadlet_t rx_event;
+
+		rx_event = reg_read(ohci, OHCI1394_IsoRecvIntEventSet);
+		reg_write(ohci, OHCI1394_IsoRecvIntEventClear, rx_event);
+		ohci_schedule_iso_rx_tasklet(ohci, rx_event);
+		// this is horrible for branch prediction / pipelining: 
+		// the next branch depends on the value calculated here
+		// let's hope the compiler reorders this to the top of the 
+		// code.
+		event_left &= ~OHCI1394_isochRx; 
+	}
+	if (event & OHCI1394_isochTx) {
+		quadlet_t tx_event;
+
+		tx_event = reg_read(ohci, OHCI1394_IsoXmitIntEventSet);
+		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, tx_event);
+		ohci_schedule_iso_tx_tasklet(ohci, tx_event);
+		event_left &= ~OHCI1394_isochTx;
+	}
+
+	if (!event_left) {
+		/* nothing more to do, exit the handler */
+		return IRQ_HANDLED;
+	}
+
+	/* 
+	 * ?? Asynchronous interrupt, very high-frequent when working with
+	 * sbp2 devices. ??
+	 */
+
+	if (event & OHCI1394_reqTxComplete) {
+		struct dma_trm_ctx *d = &ohci->at_req_context;
+		DBGMSG("Got reqTxComplete interrupt "
+		       "status=0x%08X", reg_read(ohci, d->ctrlSet));
+		if (reg_read(ohci, d->ctrlSet) & 0x800)
+			ohci1394_stop_context(ohci, d->ctrlClear,
+					      "reqTxComplete");
+		else
+			dma_trm_tasklet((unsigned long)d);
+			//tasklet_schedule(&d->task);
+		event_left &= ~OHCI1394_reqTxComplete;
+	}
+	if (event & OHCI1394_respTxComplete) {
+		struct dma_trm_ctx *d = &ohci->at_resp_context;
+		DBGMSG("Got respTxComplete interrupt "
+		       "status=0x%08X", reg_read(ohci, d->ctrlSet));
+		if (reg_read(ohci, d->ctrlSet) & 0x800)
+			ohci1394_stop_context(ohci, d->ctrlClear,
+					      "respTxComplete");
+		else
+			tasklet_schedule(&d->task);
+		event_left &= ~OHCI1394_respTxComplete;
+	}
+	if (event & OHCI1394_RQPkt) {
+		struct dma_rcv_ctx *d = &ohci->ar_req_context;
+		DBGMSG("Got RQPkt interrupt status=0x%08X",
+		       reg_read(ohci, d->ctrlSet));
+		if (reg_read(ohci, d->ctrlSet) & 0x800)
+			ohci1394_stop_context(ohci, d->ctrlClear, "RQPkt");
+		else
+			tasklet_schedule(&d->task);
+		event_left &= ~OHCI1394_RQPkt;
+	}
+	if (event & OHCI1394_RSPkt) {
+		struct dma_rcv_ctx *d = &ohci->ar_resp_context;
+		DBGMSG("Got RSPkt interrupt status=0x%08X",
+		       reg_read(ohci, d->ctrlSet));
+		if (reg_read(ohci, d->ctrlSet) & 0x800)
+			ohci1394_stop_context(ohci, d->ctrlClear, "RSPkt");
+		else
+			tasklet_schedule(&d->task);
+		event_left &= ~OHCI1394_RSPkt;
+	}
+
+	if (likely(!event_left)) {
+		/* nothing more to do, exit the handler */
+		return IRQ_HANDLED;
+	}
+
+	/* 
+	 * Error handlers and other
+	 * low frequency interrupts
+	 */
 
 	if (event & OHCI1394_unrecoverableError) {
 		int ctx;
@@ -2382,11 +2556,12 @@
 					reg_read(ohci, OHCI1394_IsoRcvContextMatch + (32 * ctx)));
 		}
 
-		event &= ~OHCI1394_unrecoverableError;
+		event_left &= ~OHCI1394_unrecoverableError;
 	}
 	if (event & OHCI1394_postedWriteErr) {
 		PRINT(KERN_ERR, "physical posted write error");
 		/* no recovery strategy yet, had to involve protocol drivers */
+		event_left &= ~OHCI1394_postedWriteErr;
 	}
 	if (event & OHCI1394_cycleTooLong) {
 		if(printk_ratelimit())
@@ -2395,14 +2570,14 @@
 			DBGMSG("OHCI1394_cycleTooLong");
 		reg_write(ohci, OHCI1394_LinkControlSet, 
 			  OHCI1394_LinkControl_CycleMaster);
-		event &= ~OHCI1394_cycleTooLong;
+		event_left &= ~OHCI1394_cycleTooLong;
 	}
 	if (event & OHCI1394_cycleInconsistent) {
 		/* We subscribe to the cycleInconsistent event only to
 		 * clear the corresponding event bit... otherwise,
 		 * isochronous cycleMatch DMA won't work. */
 		DBGMSG("OHCI1394_cycleInconsistent");
-		event &= ~OHCI1394_cycleInconsistent;
+		event_left &= ~OHCI1394_cycleInconsistent;
 	}
 	if (event & OHCI1394_busReset) {
 		/* The busReset event bit can't be cleared during the
@@ -2445,66 +2620,7 @@
 			/* Subsystem call */
 			hpsb_bus_reset(ohci->host);
 		}
-		event &= ~OHCI1394_busReset;
-	}
-	if (event & OHCI1394_reqTxComplete) {
-		struct dma_trm_ctx *d = &ohci->at_req_context;
-		DBGMSG("Got reqTxComplete interrupt "
-		       "status=0x%08X", reg_read(ohci, d->ctrlSet));
-		if (reg_read(ohci, d->ctrlSet) & 0x800)
-			ohci1394_stop_context(ohci, d->ctrlClear,
-					      "reqTxComplete");
-		else
-			dma_trm_tasklet((unsigned long)d);
-			//tasklet_schedule(&d->task);
-		event &= ~OHCI1394_reqTxComplete;
-	}
-	if (event & OHCI1394_respTxComplete) {
-		struct dma_trm_ctx *d = &ohci->at_resp_context;
-		DBGMSG("Got respTxComplete interrupt "
-		       "status=0x%08X", reg_read(ohci, d->ctrlSet));
-		if (reg_read(ohci, d->ctrlSet) & 0x800)
-			ohci1394_stop_context(ohci, d->ctrlClear,
-					      "respTxComplete");
-		else
-			tasklet_schedule(&d->task);
-		event &= ~OHCI1394_respTxComplete;
-	}
-	if (event & OHCI1394_RQPkt) {
-		struct dma_rcv_ctx *d = &ohci->ar_req_context;
-		DBGMSG("Got RQPkt interrupt status=0x%08X",
-		       reg_read(ohci, d->ctrlSet));
-		if (reg_read(ohci, d->ctrlSet) & 0x800)
-			ohci1394_stop_context(ohci, d->ctrlClear, "RQPkt");
-		else
-			tasklet_schedule(&d->task);
-		event &= ~OHCI1394_RQPkt;
-	}
-	if (event & OHCI1394_RSPkt) {
-		struct dma_rcv_ctx *d = &ohci->ar_resp_context;
-		DBGMSG("Got RSPkt interrupt status=0x%08X",
-		       reg_read(ohci, d->ctrlSet));
-		if (reg_read(ohci, d->ctrlSet) & 0x800)
-			ohci1394_stop_context(ohci, d->ctrlClear, "RSPkt");
-		else
-			tasklet_schedule(&d->task);
-		event &= ~OHCI1394_RSPkt;
-	}
-	if (event & OHCI1394_isochRx) {
-		quadlet_t rx_event;
-
-		rx_event = reg_read(ohci, OHCI1394_IsoRecvIntEventSet);
-		reg_write(ohci, OHCI1394_IsoRecvIntEventClear, rx_event);
-		ohci_schedule_iso_tasklets(ohci, rx_event, 0);
-		event &= ~OHCI1394_isochRx;
-	}
-	if (event & OHCI1394_isochTx) {
-		quadlet_t tx_event;
-
-		tx_event = reg_read(ohci, OHCI1394_IsoXmitIntEventSet);
-		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, tx_event);
-		ohci_schedule_iso_tasklets(ohci, 0, tx_event);
-		event &= ~OHCI1394_isochTx;
+		event_left &= ~OHCI1394_busReset;
 	}
 	if (event & OHCI1394_selfIDComplete) {
 		if (host->in_bus_reset) {
@@ -2555,14 +2671,14 @@
 			      "SelfID received outside of bus reset sequence");
 
 selfid_not_valid:
-		event &= ~OHCI1394_selfIDComplete;
+		event_left &= ~OHCI1394_selfIDComplete;
 	}
 
 	/* Make sure we handle everything, just in case we accidentally
 	 * enabled an interrupt that we didn't write a handler for.  */
-	if (event)
+	if (event_left)
 		PRINT(KERN_ERR, "Unhandled interrupt(s) 0x%08x",
-		      event);
+		      event_left);
 
 	return IRQ_HANDLED;
 }
@@ -2575,7 +2691,7 @@
 
 	d->prg_cpu[idx]->status = cpu_to_le32(d->buf_size);
 	d->prg_cpu[idx]->branchAddress &= le32_to_cpu(0xfffffff0);
-	idx = (idx + d->num_desc - 1 ) % d->num_desc;
+	idx = decrement_and_wrap(idx, d->num_desc);
 	d->prg_cpu[idx]->branchAddress |= le32_to_cpu(0x00000001);
 
 	/* To avoid a race, ensure 1394 interface hardware sees the inserted
@@ -2612,7 +2728,8 @@
 		length = TCODE_SIZE[tcode];
 		if (length == 0) {
 			if (offset + 12 >= d->buf_size) {
-				length = (cond_le32_to_cpu(d->buf_cpu[(idx + 1) % d->num_desc]
+				int idx_next = increment_and_wrap(idx, d->num_desc);
+				length = (cond_le32_to_cpu(d->buf_cpu[idx_next]
 						[3 - ((d->buf_size - offset) >> 2)], noswap) >> 16);
 			} else {
 				length = (cond_le32_to_cpu(buf_ptr[3], noswap) >> 16);
@@ -2700,7 +2817,7 @@
 			split_left -= d->buf_size-offset;
 			split_ptr += d->buf_size-offset;
 			insert_dma_buffer(d, idx);
-			idx = (idx+1) % d->num_desc;
+			idx = increment_and_wrap(idx, d->num_desc);
 			buf_ptr = d->buf_cpu[idx];
 			offset=0;
 
@@ -2709,7 +2826,7 @@
 				split_ptr += d->buf_size;
 				split_left -= d->buf_size;
 				insert_dma_buffer(d, idx);
-				idx = (idx+1) % d->num_desc;
+				idx = increment_and_wrap(idx, d->num_desc);
 				buf_ptr = d->buf_cpu[idx];
 			}
 
@@ -2725,7 +2842,7 @@
 			buf_ptr += length/4;
 			if (offset==d->buf_size) {
 				insert_dma_buffer(d, idx);
-				idx = (idx+1) % d->num_desc;
+				idx = increment_and_wrap(idx, d->num_desc);
 				buf_ptr = d->buf_cpu[idx];
 				offset=0;
 			}
Only in git-pp2: ohci1394.c~
Only in git-pp2: ohci1394.c.orig
Only in git-pp2: ohci1394.h~
Only in git-pp2: ohci1394.sump
diff -u git/raw1394.c git-pp2/raw1394.c
--- git/raw1394.c	2006-05-01 12:12:13.923985040 +0200
+++ git-pp2/raw1394.c	2006-05-01 15:00:36.402538832 +0200
@@ -96,6 +96,18 @@
 	.lock64 = arm_lock64,
 };
 
+/* This implements
+   x = (x+1) % n
+   using a branch based implementation
+ */
+static inline int increment_and_wrap(int x, int n)
+{
+  ++x;
+  if (x >= n)
+    x = 0;
+  return x;
+}
+
 static void queue_complete_cb(struct pending_request *req);
 
 static struct pending_request *__alloc_pending_request(gfp_t flags)
@@ -2575,7 +2587,7 @@
 				   sizeof(struct raw1394_iso_packet_info)))
 			return -EFAULT;
 
-		packet = (packet + 1) % fi->iso_handle->buf_packets;
+		packet = increment_and_wrap(packet, fi->iso_handle->buf_packets);
 	}
 
 	return 0;
Only in git-pp2: raw1394.c~
Only in git-pp2: tmp.patch

--------------040905020903070906050106--



