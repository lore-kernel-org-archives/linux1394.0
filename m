From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH, RFC] rawiso send support for pcilynx
Message-ID: <20050127223520.GI29372@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 27 14:51:48 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch adds rawiso send support to pcilynx.c.  It's still a work in
progress and I don't recommend merging it yet.

Todo:
 - Support cycle matching.
 - The "iso sent" part of lynx_irq_handler, or possibly even more of
   lynx_irq_handler, should be a tasklet.
 - Any other changes needed to support 8000 packets/second.
 - Receive support (of course :)

Index: 1394-2.6/drivers/ieee1394/pcilynx.c
===================================================================
--- 1394-2.6.orig/drivers/ieee1394/pcilynx.c	2005-01-27 11:12:30.000000000 -0500
+++ 1394-2.6/drivers/ieee1394/pcilynx.c	2005-01-27 17:32:46.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * ti_pcilynx.c - Texas Instruments PCILynx driver
+ * pcilynx.c - Texas Instruments PCILynx driver
  * Copyright (C) 1999,2000 Andreas Bombe <andreas.bombe@munich.netsurf.de>,
  *                         Stephan Linz <linz@mazet.de>
  *                         Manfred Weihs <weihs@ict.tuwien.ac.at>
@@ -56,6 +56,7 @@
 #include "ieee1394_core.h"
 #include "highlevel.h"
 #include "pcilynx.h"
+#include "iso.h"
 
 #include <linux/i2c.h>
 #include <linux/i2c-algo-bit.h>
@@ -468,9 +469,75 @@ static void handle_selfid(struct ti_lynx
                      | LINK_CONTROL_RX_ASYNC_EN | LINK_CONTROL_CYCTIMEREN);
 }
 
+static int find_next_send(struct ti_lynx *lynx) {
+	int i;
 
+	for (i = 0 ; i < RAWISO_SENDS ; i++) {
+		if (lynx->rawiso_send[i] != NULL &&
+		    lynx->rawiso_send[i]->next >= 0)
+			return i;
+	}
+
+	return -1;
+}
+
+/* This must be called with lynx->iso_send.queue_lock held. */
+static void send_rawiso(struct ti_lynx *lynx)
+{
+	int active_send;
+	int xmit_i = 0;
+	dma_addr_t header_dma, data_dma;
+	struct ti_pcl pcl;
+	struct lynx_iso_xmit *xmit = NULL;
+	struct hpsb_iso *iso;
+	struct hpsb_iso_packet_info *info;
+
+	lynx->rawiso_queued--;
+
+	active_send = find_next_send(lynx);
+
+	if (active_send == -1) {
+		PRINT_G(KERN_ERR, "could not find rawiso packet to send");
+		return;
+	}
+
+	xmit = lynx->rawiso_send[active_send];
+
+	xmit_i = xmit->next;
+	xmit->next = (xmit->next+1) % xmit->iso->buf_packets;
+	if (xmit->next == xmit->last)
+		xmit->next = -1;
+
+	iso = xmit->iso;
+	info = &iso->infos[xmit_i];
+
+	lynx->rawiso_active_send = active_send;
+
+	/* sync up the card's view of the buffer */
+	dma_region_sync_for_device(&iso->data_buf, info->offset, info->len);
+
+	header_dma = xmit->page_dma + xmit_i * sizeof(struct iso_xmit_hdr);
+	data_dma = dma_region_offset_to_bus(&iso->data_buf, info->offset);
+
+        pcl.next = PCL_NEXT_INVALID;
+        pcl.async_error_next = PCL_NEXT_INVALID;
+        pcl.pcl_status = 0;
+	/* speed, header size (4) */
+        pcl.buffer[0].control = iso->speed << 14 | 0x04;
+#ifndef __BIG_ENDIAN
+        pcl.buffer[0].control |= PCL_BIGENDIAN;
+#endif
+        pcl.buffer[0].pointer = header_dma;
+        pcl.buffer[1].control = PCL_LAST_BUFF | info->len;
+        pcl.buffer[1].pointer = data_dma;
+
+	pcl.buffer[0].control |= PCL_CMD_XMT | PCL_ISOMODE;
+
+        put_pcl(lynx, lynx->iso_send.pcl, &pcl);
+        run_pcl(lynx, lynx->iso_send.pcl_start, lynx->iso_send.channel);
+}
 
-/* This must be called with the respective queue_lock held. */
+/* This must be called with the respective queue_lock held */
 static void send_next(struct ti_lynx *lynx, int what)
 {
         struct ti_pcl pcl;
@@ -483,6 +550,13 @@ static void send_next(struct ti_lynx *ly
                 BUG();
         }
 
+	if (what == hpsb_iso) {
+		if (lynx->rawiso_queued) {
+			send_rawiso(lynx);
+			return;
+		}
+	}
+
         packet = driver_packet(d->queue.next);
 	list_move_tail(&packet->driver_list, &d->pcl_queue);
 
@@ -559,7 +633,8 @@ static int lynx_transmit(struct hpsb_hos
         spin_lock_irqsave(&d->queue_lock, flags);
 
 	list_add_tail(&packet->driver_list, &d->queue);
-	if (list_empty(&d->pcl_queue))
+	if (list_empty(&lynx->iso_send.pcl_queue) && 
+	    ((packet->type != hpsb_iso) || (lynx->rawiso_active_send < 0)))
                 send_next(lynx, packet->type);
 
         spin_unlock_irqrestore(&d->queue_lock, flags);
@@ -828,6 +903,165 @@ static int lynx_devctl(struct hpsb_host 
         return retval;
 }
 
+/***********************************
+ * rawiso ISO transmission         *
+ ***********************************/
+
+static void lynx_iso_xmit_shutdown(struct hpsb_iso *iso);
+
+static int lynx_iso_xmit_init(struct hpsb_iso *iso)
+{
+	struct lynx_iso_xmit *xmit;
+	struct ti_lynx *lynx = iso->host->hostdata;
+	int dma_size;
+	int i;
+	unsigned long flags;
+
+	xmit = kmalloc(sizeof(struct lynx_iso_xmit), SLAB_KERNEL);
+	if (!xmit)
+		return -ENOMEM;
+
+	iso->hostdata = xmit;
+	xmit->lynx = lynx;
+	xmit->iso = iso;
+
+	spin_lock_irqsave(&lynx->iso_send.queue_lock, flags);
+
+	for (i = 0 ; i < RAWISO_SENDS ; i++) {
+		if (lynx->rawiso_send[i] == NULL) {
+			lynx->rawiso_send[i] = xmit;
+			xmit->index = i;
+			break;
+		}
+	}
+
+	spin_unlock_irqrestore(&lynx->iso_send.queue_lock, flags);
+
+	if (xmit->index != i) {
+		PRINT_G(KERN_ERR, "No rawiso sends available.");
+		return -EBUSY;
+	}
+
+	xmit->next = -1;
+	xmit->last = -1;
+
+	dma_size = sizeof(struct iso_xmit_hdr) * iso->buf_packets;
+
+        xmit->page = pci_alloc_consistent(lynx->dev, dma_size, &xmit->page_dma);
+
+        if (xmit->page == NULL) {
+		lynx_iso_xmit_shutdown(iso);
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+static int lynx_iso_xmit_start(struct hpsb_iso *iso, int cycle)
+{
+	/* cycle match not yet supported */
+	if (cycle != -1) {
+		PRINT_G(KERN_ERR, "cycle matching not implemented yet");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int lynx_iso_xmit_queue(struct hpsb_iso *iso,
+			       struct hpsb_iso_packet_info *info)
+{
+	struct lynx_iso_xmit *xmit = iso->hostdata;
+	struct ti_lynx *lynx = xmit->lynx;
+	struct iso_xmit_hdr *cmd;
+        unsigned long flags;
+
+	spin_lock_irqsave(&lynx->iso_send.queue_lock, flags);
+
+	lynx->rawiso_queued++;
+
+	/* iso->first_packet is the packet to queue. */
+
+	if (xmit->next < 0)
+		xmit->next = iso->first_packet;
+
+	xmit->last = iso->first_packet;
+
+	cmd = (struct iso_xmit_hdr *) xmit->page + iso->first_packet;
+
+	/* payload size */
+	cmd->iso_hdr[2] = info->len & 0xFF;
+	cmd->iso_hdr[3] = info->len >> 8;
+
+	/* tag and channel number */
+	cmd->iso_hdr[1] = (info->tag << 6) | (iso->channel & 0x3F);
+
+	/* tcode = 0xA << 8, and sy */
+	cmd->iso_hdr[0] = 0xA0 | (info->sy & 0x0F);
+
+	if (list_empty(&lynx->iso_send.pcl_queue) &&
+	    (lynx->rawiso_active_send < 0))
+                send_next(lynx, hpsb_iso);
+
+	spin_unlock_irqrestore(&lynx->iso_send.queue_lock, flags);
+
+	return 0;
+}
+
+static void lynx_iso_xmit_stop(struct hpsb_iso *iso)
+{
+	struct lynx_iso_xmit *xmit = iso->hostdata;
+	struct ti_lynx *lynx = xmit->lynx;
+	unsigned long flags;
+
+	spin_lock_irqsave(&lynx->iso_send.queue_lock, flags);
+
+	lynx->rawiso_send[xmit->index] = NULL;
+
+	spin_unlock_irqrestore(&lynx->iso_send.queue_lock, flags);
+}
+
+static void lynx_iso_xmit_shutdown(struct hpsb_iso *iso)
+{
+	struct lynx_iso_xmit *xmit = iso->hostdata;
+	struct ti_lynx *lynx = xmit->lynx;
+
+	if (xmit->page) {
+		size_t dma_size = sizeof(struct iso_xmit_hdr) * iso->buf_packets;
+		pci_free_consistent(lynx->dev, dma_size, xmit->page,
+				    xmit->page_dma);
+	}
+
+	iso->hostdata = NULL;
+	kfree(xmit);
+
+	return;
+}
+
+static int lynx_isoctl(struct hpsb_iso *iso, enum isoctl_cmd cmd,
+		       unsigned long arg)
+{
+
+	switch(cmd) {
+	case XMIT_INIT:
+		return lynx_iso_xmit_init(iso);
+	case XMIT_START:
+		return lynx_iso_xmit_start(iso, arg);
+	case XMIT_STOP:
+		lynx_iso_xmit_stop(iso);
+		return 0;
+	case XMIT_QUEUE:
+		return lynx_iso_xmit_queue(iso, (struct hpsb_iso_packet_info*) arg);
+	case XMIT_SHUTDOWN:
+		lynx_iso_xmit_shutdown(iso);
+		return 0;
+	default:
+		PRINT_G(KERN_ERR, "lynx_isoctl cmd %d not implemented yet",
+			cmd);
+		break;
+	}
+	return -EINVAL;
+}
 
 /***************************************
  * IEEE-1394 functionality section END *
@@ -1174,8 +1408,10 @@ static irqreturn_t lynx_irq_handler(int 
         if (!(intmask & PCI_INT_INT_PEND))
 		return IRQ_NONE;
 
-        PRINTD(KERN_DEBUG, lynx->id, "interrupt: 0x%08x / 0x%08x", intmask,
-               linkint);
+	if (!(linkint & LINK_INT_CYC_START)) {
+		PRINTD(KERN_DEBUG, lynx->id, "interrupt: 0x%08x / 0x%08x",
+		       intmask, linkint);
+	}
 
         reg_write(lynx, LINK_INT_STATUS, linkint);
         reg_write(lynx, PCI_INT_STATUS, intmask);
@@ -1234,6 +1470,10 @@ static irqreturn_t lynx_irq_handler(int 
                 if (linkint & LINK_INT_TX_INVALID_TC) {
                         PRINT(KERN_INFO, lynx->id, "invalid transaction code");
                 }
+		if (linkint & LINK_INT_CYC_START) {
+			u32 reg = reg_read(lynx, CYCLE_TIMER);
+			lynx->cycle = (reg >> 12) & 0x1fff;
+		}
                 if (linkint & LINK_INT_GRF_OVERFLOW) {
                         /* flush FIFO if overflow happens during reset */
                         if (host->in_bus_reset)
@@ -1321,10 +1561,29 @@ static irqreturn_t lynx_irq_handler(int 
         }
 
         if (intmask & PCI_INT_DMA_HLT(CHANNEL_ISO_SEND)) {
-                PRINTD(KERN_DEBUG, lynx->id, "iso sent");
+/*                PRINTD(KERN_DEBUG, lynx->id, "iso sent"); */
                 spin_lock(&lynx->iso_send.queue_lock);
 
-                if (list_empty(&lynx->iso_send.pcl_queue)) {
+		/* If the last packet sent was a rawiso packet, this will be
+		   the queue # and the packet will NOT be in pcl_queue. */
+		if (lynx->rawiso_active_send >= 0) {
+
+			struct lynx_iso_xmit *xmit;
+			xmit = lynx->rawiso_send[lynx->rawiso_active_send];
+			lynx->rawiso_active_send = -1;
+
+			if (xmit != 0) {
+				hpsb_iso_packet_sent(xmit->iso, lynx->cycle, 0);
+				hpsb_iso_wake(xmit->iso);
+			}
+
+			if (!list_empty(&lynx->iso_send.queue) ||
+			    lynx->rawiso_queued) {
+				send_next(lynx, hpsb_iso);
+			}
+
+                        spin_unlock(&lynx->iso_send.queue_lock);
+                } else if (list_empty(&lynx->iso_send.pcl_queue)) {
                         spin_unlock(&lynx->iso_send.queue_lock);
                         PRINT(KERN_ERR, lynx->id, "iso send dma halted, but no queued packet");
                 } else {
@@ -1344,9 +1603,10 @@ static irqreturn_t lynx_irq_handler(int 
                                                  packet->data_size, PCI_DMA_TODEVICE);
                         }
 
-                        if (!list_empty(&lynx->iso_send.queue)) {
-                                send_next(lynx, hpsb_iso);
-                        }
+			if (!list_empty(&lynx->iso_send.queue) ||
+			    lynx->rawiso_queued) {
+				send_next(lynx, hpsb_iso);
+			}
 
                         spin_unlock(&lynx->iso_send.queue_lock);
 
@@ -1685,6 +1945,8 @@ static int __devinit add_card(struct pci
         lynx->selfid_size = -1;
         lynx->phy_reg0 = -1;
 
+	lynx->rawiso_active_send = -1;
+
 	INIT_LIST_HEAD(&lynx->async.queue);
 	INIT_LIST_HEAD(&lynx->async.pcl_queue);
 	INIT_LIST_HEAD(&lynx->iso_send.queue);
@@ -1754,8 +2016,8 @@ static int __devinit add_card(struct pci
                   | LINK_INT_PHY_REG_RCVD  | LINK_INT_PHY_BUSRESET
                   | LINK_INT_ISO_STUCK     | LINK_INT_ASYNC_STUCK
                   | LINK_INT_SENT_REJECT   | LINK_INT_TX_INVALID_TC
-                  | LINK_INT_GRF_OVERFLOW  | LINK_INT_ITF_UNDERFLOW
-                  | LINK_INT_ATF_UNDERFLOW);
+		  | LINK_INT_CYC_START     | LINK_INT_GRF_OVERFLOW
+		  | LINK_INT_ITF_UNDERFLOW | LINK_INT_ATF_UNDERFLOW);
 
         reg_write(lynx, DMA_WORD0_CMP_VALUE(CHANNEL_ASYNC_RCV), 0);
         reg_write(lynx, DMA_WORD0_CMP_ENABLE(CHANNEL_ASYNC_RCV), 0xa<<4);
@@ -1917,7 +2179,7 @@ static struct hpsb_host_driver lynx_driv
 	.set_hw_config_rom = NULL,
         .transmit_packet = lynx_transmit,
         .devctl =          lynx_devctl,
-	.isoctl =          NULL,
+	.isoctl =          lynx_isoctl,
 };
 
 MODULE_AUTHOR("Andreas E. Bombe <andreas.bombe@munich.netsurf.de>");
Index: 1394-2.6/drivers/ieee1394/pcilynx.h
===================================================================
--- 1394-2.6.orig/drivers/ieee1394/pcilynx.h	2005-01-27 11:12:30.000000000 -0500
+++ 1394-2.6/drivers/ieee1394/pcilynx.h	2005-01-27 17:33:16.000000000 -0500
@@ -22,6 +22,8 @@
 #define ISORCV_PER_PAGE          (PAGE_SIZE / MAX_ISORCV_SIZE)
 #define ISORCV_PAGES             (NUM_ISORCV_PCL / ISORCV_PER_PAGE)
 
+#define RAWISO_SENDS		 64
+
 #define CHANNEL_LOCALBUS         0
 #define CHANNEL_ASYNC_RCV        1
 #define CHANNEL_ISO_RCV          2
@@ -32,6 +34,23 @@
 
 typedef int pcl_t;
 
+struct lynx_iso_xmit {
+	struct ti_lynx *lynx;
+	int index;
+
+	struct hpsb_iso *iso;
+
+        void *page;
+        dma_addr_t page_dma;
+
+	int next;
+	int last;
+};
+
+struct iso_xmit_hdr {
+	u8 iso_hdr[4];
+};
+
 struct ti_lynx {
         int id; /* sequential card number */
 
@@ -117,6 +136,14 @@ struct ti_lynx {
         } iso_rcv;
 
 	u32 i2c_driven_state; /* the state we currently drive the Serial EEPROM Control register */
+
+	/* These variables are protected by iso_send->queue_lock */
+	int rawiso_active_send;
+	int rawiso_queued;
+	struct lynx_iso_xmit *rawiso_send[RAWISO_SENDS];
+	spinlock_t rawiso_send_lock;
+
+	int cycle;
 };
 
 /* the per-file data structure for mem space access */



