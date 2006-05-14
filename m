Message-ID: <4467ACEB.1030603@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: performance optimisations (take 2)
Content-Type: multipart/mixed;
 boundary="------------040204080707030605020603"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 14 15:55:38 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------040204080707030605020603
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

Another patch with performance related optimisations for you all to 
check. When running 2 ISO streams (1TX, 1RX) in packet_per_buffer mode, 
cpu usage drops from 6.5% to 4% with this patch.

I have oprofile data for most of the changes, but the big winners are:
- removal of the dummy cycle counter read in ohci_iso_xmit_queue.
- split ISO tasklet list into a RX list and a TX list
- the bypass in raw1394_isoctl and ohci_irq_handler

The other changes are less 'oprofile'-able, but make sense anyway.

Give me your thoughts,

Pieter


--------------040204080707030605020603
Content-Type: text/x-patch;
 name="pp-perfopt-2.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="pp-perfopt-2.patch"

diff -u stock-git/hosts.h pp7/hosts.h
--- stock-git/hosts.h	2006-05-11 19:12:40.084731184 +0200
+++ pp7/hosts.h	2006-05-14 20:14:07.178417432 +0200
@@ -12,9 +12,9 @@
 #include "ieee1394_types.h"
 #include "csr.h"
 
-
 struct hpsb_packet;
 struct hpsb_iso;
+struct hpsb_iso_packet_info;
 
 struct hpsb_host {
 	struct list_head host_list;
@@ -184,6 +184,16 @@
 	  * support the new ISO API, set isoctl to NULL.
 	  */
 	int (*isoctl) (struct hpsb_iso *iso, enum isoctl_cmd command, unsigned long arg);
+	 /* ISO xmit packet queue function. Return 0 on success, -1
+	  * (or -EXXX errno code) on failure. If the low-level driver does not
+	  * support the new ISO API, set iso_xmit_queue to NULL.
+	  */
+	int (*iso_xmit_queue) (struct hpsb_iso *iso, struct hpsb_iso_packet_info *info);
+	 /* ISO recv packet release function. Return 0 on success, -1
+	  * (or -EXXX errno code) on failure. If the low-level driver does not
+	  * support the new ISO API, set iso_recv_release to NULL.
+	  */
+	void (*iso_recv_release) (struct hpsb_iso *iso, struct hpsb_iso_packet_info *info);
 
 	/* This function is mainly to redirect local CSR reads/locks to the iso
 	 * management registers (bus manager id, bandwidth available, channels
diff -u stock-git/ieee1394_types.h pp7/ieee1394_types.h
--- stock-git/ieee1394_types.h	2006-05-11 19:12:40.047736808 +0200
+++ pp7/ieee1394_types.h	2006-05-14 20:14:07.159420320 +0200
@@ -98,4 +98,27 @@
 
 #endif /* __BIG_ENDIAN */
 
+/* This implements
+   x = (x+1) % n
+   using a branch based implementation
+ */
+static __inline__ int increment_and_wrap(int x, int n)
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
+static __inline__ int decrement_and_wrap(int x, int n)
+{
+  --x;
+  if (x == -1)
+    x = n-1;
+  return x;
+}
+
 #endif /* _IEEE1394_TYPES_H */
diff -u stock-git/iso.c pp7/iso.c
--- stock-git/iso.c	2006-05-11 19:12:40.047736808 +0200
+++ pp7/iso.c	2006-05-14 20:14:07.302398584 +0200
@@ -336,19 +336,19 @@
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
@@ -356,13 +356,14 @@
 
 	spin_lock_irqsave(&iso->lock, flags);
 
-	rv = iso->host->driver->isoctl(iso, XMIT_QUEUE, (unsigned long)info);
+//	rv = iso->host->driver->isoctl(iso, XMIT_QUEUE, (unsigned long)info);
+	rv = iso->host->driver->iso_xmit_queue(iso, info);
 	if (rv)
 		goto out;
 
 	/* increment cursors */
-	iso->first_packet = (iso->first_packet + 1) % iso->buf_packets;
-	iso->xmit_cycle = (iso->xmit_cycle + 1) % 8000;
+	iso->first_packet = increment_and_wrap(iso->first_packet, iso->buf_packets);
+	iso->xmit_cycle = increment_and_wrap(iso->xmit_cycle,8000);
 	iso->n_ready_packets--;
 
 	if (iso->prebuffer != 0) {
@@ -401,7 +402,7 @@
 
 	iso->xmit_cycle = cycle;
 	iso->n_ready_packets++;
-	iso->pkt_dma = (iso->pkt_dma + 1) % iso->buf_packets;
+	iso->pkt_dma = increment_and_wrap(iso->pkt_dma, iso->buf_packets);
 
 	if (iso->n_ready_packets == iso->buf_packets || error != 0) {
 		/* the buffer has run empty! */
@@ -433,7 +434,7 @@
 		info->tag = tag;
 		info->sy = sy;
 
-		iso->pkt_dma = (iso->pkt_dma + 1) % iso->buf_packets;
+		iso->pkt_dma = increment_and_wrap(iso->pkt_dma, iso->buf_packets);
 		iso->n_ready_packets++;
 	}
 
@@ -451,13 +452,14 @@
 
 	spin_lock_irqsave(&iso->lock, flags);
 	for (i = 0; i < n_packets; i++) {
-		rv = iso->host->driver->isoctl(iso, RECV_RELEASE,
+/*		rv = iso->host->driver->isoctl(iso, RECV_RELEASE,
 					       (unsigned long)&iso->infos[iso->
-									  first_packet]);
-		if (rv)
-			break;
+									  first_packet]);*/
+		iso->host->driver->iso_recv_release(iso, &iso->infos[iso->first_packet]);
+// 		if (rv)
+// 			break;
 
-		iso->first_packet = (iso->first_packet + 1) % iso->buf_packets;
+		iso->first_packet = increment_and_wrap(iso->first_packet, iso->buf_packets);
 		iso->n_ready_packets--;
 
 		/* release memory from packets discarded when queue was full  */
@@ -465,8 +467,9 @@
 			if (iso->bytes_discarded != 0) {
 				struct hpsb_iso_packet_info inf;
 				inf.total_len = iso->bytes_discarded;
-				iso->host->driver->isoctl(iso, RECV_RELEASE,
-							  (unsigned long)&inf);
+/*				iso->host->driver->isoctl(iso, RECV_RELEASE,
+							  (unsigned long)&inf);*/
+				iso->host->driver->iso_recv_release(iso, &inf);
 				iso->bytes_discarded = 0;
 			}
 		}
diff -u stock-git/ohci1394.c pp7/ohci1394.c
--- stock-git/ohci1394.c	2006-05-11 19:12:40.052736048 +0200
+++ pp7/ohci1394.c	2006-05-14 23:23:24.512840160 +0200
@@ -1570,7 +1570,7 @@
 	return 0;
 }
 
-static void ohci_iso_recv_release_block(struct ohci_iso_recv *recv, int block)
+static inline void ohci_iso_recv_release_block(struct ohci_iso_recv *recv, int block)
 {
 	/* re-use the DMA descriptor for the block */
 	/* by linking the previous descriptor to it */
@@ -1582,7 +1582,7 @@
 	struct dma_cmd *prev = &recv->block[prev_i];
 	
 	/* ignore out-of-range requests */
-	if ((block < 0) || (block > recv->nblocks))
+	if (unlikely((block < 0) || (block > recv->nblocks)))
 		return;
 
 	/* 'next' becomes the new end of the DMA chain,
@@ -1608,7 +1608,7 @@
 	reg_write(recv->ohci, recv->ContextControlSet, (1 << 12));
 }
 
-static void ohci_iso_recv_bufferfill_release(struct ohci_iso_recv *recv,
+static inline void ohci_iso_recv_bufferfill_release(struct ohci_iso_recv *recv,
 					     struct hpsb_iso_packet_info *info)
 {
 	/* release the memory where the packet was */
@@ -1617,7 +1617,7 @@
 	/* have we released enough memory for one block? */
 	while (recv->released_bytes > recv->buf_stride) {
 		ohci_iso_recv_release_block(recv, recv->block_reader);
-		recv->block_reader = (recv->block_reader + 1) % recv->nblocks;
+		recv->block_reader = increment_and_wrap(recv->block_reader,recv->nblocks);
 		recv->released_bytes -= recv->buf_stride;
 	}
 }
@@ -1625,10 +1625,10 @@
 static inline void ohci_iso_recv_release(struct hpsb_iso *iso, struct hpsb_iso_packet_info *info)
 {
 	struct ohci_iso_recv *recv = iso->hostdata;
-	if (recv->dma_mode == BUFFER_FILL_MODE) {
-		ohci_iso_recv_bufferfill_release(recv, info);
-	} else {
+	if (recv->dma_mode == PACKET_PER_BUFFER_MODE) {
 		ohci_iso_recv_release_block(recv, info - iso->infos);
+	} else {
+		ohci_iso_recv_bufferfill_release(recv, info);
 	}
 }
 
@@ -1652,7 +1652,7 @@
 		unsigned int this_block = recv->dma_offset/recv->buf_stride;
 
 		/* don't loop indefinitely */
-		if (runaway++ > 100000) {
+		if (unlikely(runaway++ > 100000)) {
 			atomic_inc(&iso->overflows);
 			PRINT(KERN_ERR,
 			      "IR DMA error - Runaway during buffer parsing!\n");
@@ -1758,13 +1758,15 @@
 		u16 rescount = le32_to_cpu(im->status) & 0xFFFF;
 
 		unsigned char event = xferstatus & 0x1F;
+		
+		int next_block;
 
 		if (!event) {
 			/* nothing has happened to this block yet */
 			break;
 		}
 
-		if (event != 0x11) {
+		if (unlikely(event != 0x11)) {
 			atomic_inc(&iso->overflows);
 			PRINT(KERN_ERR,
 			      "IR DMA error - OHCI error code 0x%02x\n", event);
@@ -1785,9 +1787,11 @@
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
@@ -1829,9 +1833,9 @@
 			   after the packet was written */
 			packet_len = recv->buf_stride - rescount;
 
-		} else if (event == 0x02) {
+		} else if (unlikely(event == 0x02)) {
 			PRINT(KERN_ERR, "IR DMA error - packet too long for buffer\n");
-		} else if (event) {
+		} else if (unlikely(event)) {
 			PRINT(KERN_ERR, "IR DMA error - OHCI error code 0x%02x\n", event);
 		}
 
@@ -1880,10 +1884,10 @@
 	struct hpsb_iso *iso = (struct hpsb_iso*) data;
 	struct ohci_iso_recv *recv = iso->hostdata;
 
-	if (recv->dma_mode == BUFFER_FILL_MODE)
-		ohci_iso_recv_bufferfill_task(iso, recv);
-	else
+	if (recv->dma_mode == PACKET_PER_BUFFER_MODE)
 		ohci_iso_recv_packetperbuf_task(iso, recv);
+	else
+		ohci_iso_recv_bufferfill_task(iso, recv);
 }
 
 /***********************************
@@ -2053,7 +2057,7 @@
 
 	/* check that the packet doesn't cross a page boundary
 	   (we could allow this if we added OUTPUT_MORE descriptor support) */
-	if (cross_bound(info->offset, info->len)) {
+	if (unlikely(cross_bound(info->offset, info->len))) {
 		PRINT(KERN_ERR,
 		      "rawiso xmit: packet %u crosses a page boundary",
 		      iso->first_packet);
@@ -2130,7 +2134,7 @@
 	/* issue a dummy read of the cycle timer to force all PCI
 	   writes to be posted immediately */
 	mb();
-	reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);
+// 	reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);
 
 	return 0;
 }
@@ -2285,9 +2289,8 @@
 	}
 }
 
-static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
-				       quadlet_t rx_event,
-				       quadlet_t tx_event)
+static __inline__ void ohci_schedule_iso_tx_tasklets(struct ti_ohci *ohci,
+				          quadlet_t tx_event)
 {
 	struct ohci1394_iso_tasklet *t;
 	unsigned long mask;
@@ -2295,12 +2298,28 @@
 
 	spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);
 
-	list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
+	list_for_each_entry(t, &ohci->iso_tx_tasklet_list, link) {
 		mask = 1 << t->context;
 
-		if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
+		if (tx_event & mask)
 			tasklet_schedule(&t->tasklet);
-		else if (rx_event & mask)
+	}
+
+	spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
+}
+static __inline__ void ohci_schedule_iso_rx_tasklets(struct ti_ohci *ohci,
+				          quadlet_t rx_event)
+{
+	struct ohci1394_iso_tasklet *t;
+	unsigned long mask;
+	unsigned long flags;
+
+	spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);
+
+	list_for_each_entry(t, &ohci->iso_rx_tasklet_list, link) {
+		mask = 1 << t->context;
+
+		if (rx_event & mask)
 			tasklet_schedule(&t->tasklet);
 	}
 
@@ -2324,19 +2343,40 @@
 	reg_write(ohci, OHCI1394_IntEventClear, event & ~OHCI1394_busReset);
 	spin_unlock_irqrestore(&ohci->event_lock, flags);
 
-	if (!event)
+	if (unlikely(!event))
 		return IRQ_NONE;
 
 	/* If event is ~(u32)0 cardbus card was ejected.  In this case
 	 * we just return, and clean up in the ohci1394_pci_remove
 	 * function. */
-	if (event == ~(u32) 0) {
+	if (unlikely(event == ~(u32) 0)) {
 		DBGMSG("Device removed.");
 		return IRQ_NONE;
 	}
 
 	DBGMSG("IntEvent: %08x", event);
 
+	if (event & OHCI1394_isochRx) {
+		quadlet_t rx_event;
+
+		rx_event = reg_read(ohci, OHCI1394_IsoRecvIntEventSet);
+		reg_write(ohci, OHCI1394_IsoRecvIntEventClear, rx_event);
+		ohci_schedule_iso_rx_tasklets(ohci, rx_event);
+		event &= ~OHCI1394_isochRx;
+	}
+	if (event & OHCI1394_isochTx) {
+		quadlet_t tx_event;
+
+		tx_event = reg_read(ohci, OHCI1394_IsoXmitIntEventSet);
+		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, tx_event);
+		ohci_schedule_iso_tx_tasklets(ohci, tx_event);
+		event &= ~OHCI1394_isochTx;
+	}
+	/* Bypass the remainder of the IRQ handler if there are no other events left */
+	if(!(event & ~(OHCI1394_isochRx | OHCI1394_isochTx))) {
+		return IRQ_HANDLED;
+	}
+
 	if (event & OHCI1394_unrecoverableError) {
 		int ctx;
 		PRINT(KERN_ERR, "Unrecoverable error!");
@@ -2490,22 +2530,6 @@
 			tasklet_schedule(&d->task);
 		event &= ~OHCI1394_RSPkt;
 	}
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
-	}
 	if (event & OHCI1394_selfIDComplete) {
 		if (host->in_bus_reset) {
 			node_id = reg_read(ohci, OHCI1394_NodeID);
@@ -2575,7 +2599,7 @@
 
 	d->prg_cpu[idx]->status = cpu_to_le32(d->buf_size);
 	d->prg_cpu[idx]->branchAddress &= le32_to_cpu(0xfffffff0);
-	idx = (idx + d->num_desc - 1 ) % d->num_desc;
+	idx = decrement_and_wrap(idx, d->num_desc);
 	d->prg_cpu[idx]->branchAddress |= le32_to_cpu(0x00000001);
 
 	/* To avoid a race, ensure 1394 interface hardware sees the inserted
@@ -2612,7 +2636,8 @@
 		length = TCODE_SIZE[tcode];
 		if (length == 0) {
 			if (offset + 12 >= d->buf_size) {
-				length = (cond_le32_to_cpu(d->buf_cpu[(idx + 1) % d->num_desc]
+				int idx_next = increment_and_wrap(idx, d->num_desc);
+				length = (cond_le32_to_cpu(d->buf_cpu[idx_next]
 						[3 - ((d->buf_size - offset) >> 2)], noswap) >> 16);
 			} else {
 				length = (cond_le32_to_cpu(buf_ptr[3], noswap) >> 16);
@@ -2700,7 +2725,7 @@
 			split_left -= d->buf_size-offset;
 			split_ptr += d->buf_size-offset;
 			insert_dma_buffer(d, idx);
-			idx = (idx+1) % d->num_desc;
+			idx = increment_and_wrap(idx, d->num_desc);
 			buf_ptr = d->buf_cpu[idx];
 			offset=0;
 
@@ -2709,7 +2734,7 @@
 				split_ptr += d->buf_size;
 				split_left -= d->buf_size;
 				insert_dma_buffer(d, idx);
-				idx = (idx+1) % d->num_desc;
+				idx = increment_and_wrap(idx, d->num_desc);
 				buf_ptr = d->buf_cpu[idx];
 			}
 
@@ -2725,7 +2750,7 @@
 			buf_ptr += length/4;
 			if (offset==d->buf_size) {
 				insert_dma_buffer(d, idx);
-				idx = (idx+1) % d->num_desc;
+				idx = increment_and_wrap(idx, d->num_desc);
 				buf_ptr = d->buf_cpu[idx];
 				offset=0;
 			}
@@ -3202,6 +3227,8 @@
 	.transmit_packet =	ohci_transmit,
 	.devctl =		ohci_devctl,
 	.isoctl =               ohci_isoctl,
+	.iso_xmit_queue =       ohci_iso_xmit_queue,
+	.iso_recv_release =     ohci_iso_recv_release,
 	.hw_csr_reg =		ohci_hw_csr_reg,
 };
 
@@ -3374,7 +3401,8 @@
 	ohci->ir_ctx_usage = ~0 << ohci->nb_iso_rcv_ctx;
 	ohci->it_ctx_usage = ~0 << ohci->nb_iso_xmit_ctx;
 
-	INIT_LIST_HEAD(&ohci->iso_tasklet_list);
+	INIT_LIST_HEAD(&ohci->iso_tx_tasklet_list);
+	INIT_LIST_HEAD(&ohci->iso_rx_tasklet_list);
 	spin_lock_init(&ohci->iso_tasklet_list_lock);
 	ohci->ISO_channel_usage = 0;
         spin_lock_init(&ohci->IR_channel_lock);
@@ -3662,7 +3690,11 @@
 	for (i = 0; i < n; i++)
 		if (!test_and_set_bit(i, usage)) {
 			tasklet->context = i;
-			list_add_tail(&tasklet->link, &ohci->iso_tasklet_list);
+			if (tasklet->type == OHCI_ISO_TRANSMIT) {
+				list_add_tail(&tasklet->link, &ohci->iso_tx_tasklet_list);
+			} else {
+				list_add_tail(&tasklet->link, &ohci->iso_rx_tasklet_list);
+			}
 			r = 0;
 			break;
 		}
diff -u stock-git/ohci1394.h pp7/ohci1394.h
--- stock-git/ohci1394.h	2006-05-11 19:12:40.085731032 +0200
+++ pp7/ohci1394.h	2006-05-14 20:14:07.179417280 +0200
@@ -222,7 +222,8 @@
 	/* Tasklets for iso receive and transmit, used by video1394
 	 * and dv1394 */
 
-	struct list_head iso_tasklet_list;
+	struct list_head iso_tx_tasklet_list;
+	struct list_head iso_rx_tasklet_list;
 	spinlock_t iso_tasklet_list_lock;
 
 	/* Swap the selfid buffer? */
@@ -239,10 +240,10 @@
 	if (size == 0)
 		return 0;
 
-	if (size > PAGE_SIZE)
+	if (unlikely(size > PAGE_SIZE))
 		return 1;
 
-	if (addr >> PAGE_SHIFT != (addr + size - 1) >> PAGE_SHIFT)
+	if (unlikely(addr >> PAGE_SHIFT != (addr + size - 1) >> PAGE_SHIFT))
 		return 1;
 
 	return 0;
diff -u stock-git/pcilynx.c pp7/pcilynx.c
--- stock-git/pcilynx.c	2006-05-11 19:12:40.049736504 +0200
+++ pp7/pcilynx.c	2006-05-14 20:14:07.175417888 +0200
@@ -1537,12 +1537,14 @@
 };
 
 static struct hpsb_host_driver lynx_driver = {
-	.owner =	   THIS_MODULE,
-	.name =		   PCILYNX_DRIVER_NAME,
+	.owner =	     THIS_MODULE,
+	.name =		     PCILYNX_DRIVER_NAME,
 	.set_hw_config_rom = NULL,
-        .transmit_packet = lynx_transmit,
-        .devctl =          lynx_devctl,
-	.isoctl =          NULL,
+        .transmit_packet =   lynx_transmit,
+        .devctl =            lynx_devctl,
+	.isoctl =            NULL,
+	.iso_xmit_queue =    NULL,
+	.iso_recv_release =  NULL,
 };
 
 MODULE_AUTHOR("Andreas E. Bombe <andreas.bombe@munich.netsurf.de>");
diff -u stock-git/raw1394.c pp7/raw1394.c
--- stock-git/raw1394.c	2006-05-11 19:12:40.053735896 +0200
+++ pp7/raw1394.c	2006-05-14 20:34:49.973483864 +0200
@@ -479,11 +479,11 @@
 		/* ok */
 	} else
 #endif
-	if (count != sizeof(struct raw1394_request)) {
+	if (unlikely(count != sizeof(struct raw1394_request))) {
 		return -EINVAL;
 	}
 
-	if (!access_ok(VERIFY_WRITE, buffer, count)) {
+	if (unlikely(!access_ok(VERIFY_WRITE, buffer, count))) {
 		return -EFAULT;
 	}
 
@@ -519,7 +519,7 @@
 	} else
 #endif
 	{
-		if (copy_to_user(buffer, &req->req, sizeof(req->req))) {
+		if (unlikely(copy_to_user(buffer, &req->req, sizeof(req->req)))) {
 			ret = -EFAULT;
 			goto out;
 		}
@@ -2540,7 +2540,7 @@
 	struct hpsb_iso *iso = fi->iso_handle;
 
 	raw1394_iso_fill_status(fi->iso_handle, &stat);
-	if (copy_to_user(uaddr, &stat, sizeof(stat)))
+	if (unlikely(copy_to_user(uaddr, &stat, sizeof(stat))))
 		return -EFAULT;
 
 	/* reset overflow counter */
@@ -2556,26 +2556,26 @@
 	unsigned int packet = fi->iso_handle->first_packet;
 	int i;
 
-	if (copy_from_user(&upackets, uaddr, sizeof(upackets)))
+	if (unlikely(copy_from_user(&upackets, uaddr, sizeof(upackets))))
 		return -EFAULT;
 
-	if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle))
+	if (unlikely(upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle)))
 		return -EINVAL;
 
 	/* ensure user-supplied buffer is accessible and big enough */
-	if (!access_ok(VERIFY_WRITE, upackets.infos,
-		       upackets.n_packets *
-		       sizeof(struct raw1394_iso_packet_info)))
+	if (unlikely(!access_ok(VERIFY_WRITE, upackets.infos,
+		                upackets.n_packets *
+		                sizeof(struct raw1394_iso_packet_info))))
 		return -EFAULT;
 
 	/* copy the packet_infos out */
 	for (i = 0; i < upackets.n_packets; i++) {
-		if (__copy_to_user(&upackets.infos[i],
-				   &fi->iso_handle->infos[packet],
-				   sizeof(struct raw1394_iso_packet_info)))
+		if (unlikely(__copy_to_user(&upackets.infos[i],
+				            &fi->iso_handle->infos[packet],
+				            sizeof(struct raw1394_iso_packet_info))))
 			return -EFAULT;
 
-		packet = (packet + 1) % fi->iso_handle->buf_packets;
+		packet = increment_and_wrap(packet, fi->iso_handle->buf_packets);
 	}
 
 	return 0;
@@ -2587,27 +2587,27 @@
 	struct raw1394_iso_packets upackets;
 	int i, rv;
 
-	if (copy_from_user(&upackets, uaddr, sizeof(upackets)))
+	if (unlikely(copy_from_user(&upackets, uaddr, sizeof(upackets))))
 		return -EFAULT;
 
-	if (upackets.n_packets >= fi->iso_handle->buf_packets)
+	if (unlikely(upackets.n_packets >= fi->iso_handle->buf_packets))
 		return -EINVAL;
 
-	if (upackets.n_packets >= hpsb_iso_n_ready(fi->iso_handle))
+	if (unlikely(upackets.n_packets >= hpsb_iso_n_ready(fi->iso_handle)))
 		return -EAGAIN;
 
 	/* ensure user-supplied buffer is accessible and big enough */
-	if (!access_ok(VERIFY_READ, upackets.infos,
-		       upackets.n_packets *
-		       sizeof(struct raw1394_iso_packet_info)))
+	if (unlikely(!access_ok(VERIFY_READ, upackets.infos,
+		                upackets.n_packets *
+		                sizeof(struct raw1394_iso_packet_info))))
 		return -EFAULT;
 
 	/* copy the infos structs in and queue the packets */
 	for (i = 0; i < upackets.n_packets; i++) {
 		struct raw1394_iso_packet_info info;
 
-		if (__copy_from_user(&info, &upackets.infos[i],
-				     sizeof(struct raw1394_iso_packet_info)))
+		if (unlikely(__copy_from_user(&info, &upackets.infos[i],
+				              sizeof(struct raw1394_iso_packet_info))))
 			return -EFAULT;
 
 		rv = hpsb_iso_xmit_queue_packet(fi->iso_handle, info.offset,
@@ -2646,6 +2646,27 @@
 	struct file_info *fi = file->private_data;
 	void __user *argp = (void __user *)arg;
 
+	/* bypasses for the frequently used ioctls
+	 * note that comparing cmd first should perform better
+	 * because it is on the stack.
+	 * Ordered by chance of occurence (profiled)
+	 */
+	
+	if((cmd == RAW1394_IOC_ISO_GET_STATUS)
+	   && (fi->iso_state == RAW1394_ISO_XMIT))  {
+		return raw1394_iso_get_status(fi, argp);
+	}
+	if((cmd == RAW1394_IOC_ISO_RECV_RELEASE_PACKETS)
+	   && (fi->iso_state == RAW1394_ISO_RECV)) {
+		return hpsb_iso_recv_release_packets(fi->iso_handle,arg);
+	}
+	if((cmd == RAW1394_IOC_ISO_QUEUE_ACTIVITY)
+	   && (fi->iso_state == RAW1394_ISO_XMIT))  {
+		queue_rawiso_event(fi);
+		return 0;
+	}
+
+	/* handle the stuff that isn't bypassed */
 	switch (fi->iso_state) {
 	case RAW1394_ISO_INACTIVE:
 		switch (cmd) {
@@ -2691,9 +2712,9 @@
 			return raw1394_iso_get_status(fi, argp);
 		case RAW1394_IOC_ISO_RECV_PACKETS:
 			return raw1394_iso_recv_packets(fi, argp);
-		case RAW1394_IOC_ISO_RECV_RELEASE_PACKETS:
+/*		case RAW1394_IOC_ISO_RECV_RELEASE_PACKETS:
 			return hpsb_iso_recv_release_packets(fi->iso_handle,
-							     arg);
+							     arg);*/
 		case RAW1394_IOC_ISO_RECV_FLUSH:
 			return hpsb_iso_recv_flush(fi->iso_handle);
 		case RAW1394_IOC_ISO_SHUTDOWN:
@@ -2720,16 +2741,16 @@
 		case RAW1394_IOC_ISO_XMIT_RECV_STOP:
 			hpsb_iso_stop(fi->iso_handle);
 			return 0;
-		case RAW1394_IOC_ISO_GET_STATUS:
-			return raw1394_iso_get_status(fi, argp);
+/*		case RAW1394_IOC_ISO_GET_STATUS:
+			return raw1394_iso_get_status(fi, argp);*/
 		case RAW1394_IOC_ISO_XMIT_PACKETS:
 			return raw1394_iso_send_packets(fi, argp);
 		case RAW1394_IOC_ISO_SHUTDOWN:
 			raw1394_iso_shutdown(fi);
 			return 0;
-		case RAW1394_IOC_ISO_QUEUE_ACTIVITY:
+/*		case RAW1394_IOC_ISO_QUEUE_ACTIVITY:
 			queue_rawiso_event(fi);
-			return 0;
+			return 0;*/
 		}
 		break;
 	default:

--------------040204080707030605020603
Content-Type: text/plain;
 name="CHANGES"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="CHANGES"

hosts.h, ohci1394.c, pcilynx.c, iso.c:
- bypass the isoctl switch statement for XMIT_QUEUE and RECV_RELEASE
  by introducing direct callback functions iso_xmit_queue and iso_recv_release

ieee1394_types.h:
- implement the increment_and_wrap and decrement_and_wrap inline functions.

ohci1394.c, iso.c, raw1394.c:
- use the increment_and_wrap and decrement_and_wrap alternatives for (x+1)%n

iso.c, raw1394.c, ohci1394.c, ohci1394.h, iso.c:
- add unlikely() to (some of) the error condition checks

ohci1394.c:
- test for PACKET_PER_BUFFER mode first (instead of BUFFER_FILL_MODE) in ohci_iso_recv_release and ohci_iso_recv_task. 
[NOTE: I think this is better due to the fact that PACKET_PER_BUFFER mode results in a lot more calls to these functions. Dynamic branch prediction takes the if branch by default and the performance hit for PACKET_PER_BUFFER mode is therefore bigger than for BUFFER_FILL_MODE. A long shot, but in any case it doesn't make things worse.]

- remove the dummy cycle counter read in ohci_iso_xmit_queue. 
[NOTE: This is a big performance hit (measurable). Don't know if it may be removed though. The only reason I can come up with for this line is to notify the card ASAP of the new buffer ready for DMA. But does it have to be ASAP?]

- put ISO irq handling first & add bypass if-no-events-left-exit after iso handlers.

ohci1394.c, ohci1394.h:
- split ISO tasklet list into a RX list and a TX list.
[This also seems to be pretty effective]

raw1394.c:
- add tests for high frequency ioctl's in raw1394_isoctl so that they are handled before the switch statement.

--------------040204080707030605020603--



