Subject: [PATCH] Re: OHCI and "unsolicited response packet received"
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1075221610.14283.23.camel@stevek.sncorp.intranet.com>
References: <20040127035405.61552.qmail@web40603.mail.yahoo.com>
	 <1075221610.14283.23.camel@stevek.sncorp.intranet.com>
Message-Id: <1075316459.6592.49.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-iucAttpgz2YON75GWvnZ"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 16:04:06 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
Cc: Ben Collins <bcollins@debian.org>

--=-iucAttpgz2YON75GWvnZ
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

I've attached a patch that fixes my problem.  It should also allow the
ohci1394.c's transmit complete tasklet to become a tasklet again rather
than be directly called from the interrupt.  I am hoping to get feedback
on this patch prior to committing it.

The main thing this patch does is it puts packets in the
host->pending_packets list prior to actually sending the packet out. 
This allows the response handler to find the associated request in the
event that the sent indication comes after the response is received. 
This is all based on the observation that if a response is received,
then the ack code for the associated request cannot be one of the
busy/error codes.

Thanks,
Steve

On Tue, 2004-01-27 at 08:40, Steve Kinneberg wrote:
> I'm thinking that the best way to handle my OHCI problem is to do
> something along the lines of using a response packet as an ACK_COMPLETE
> in addition to the normal response packet handling.  I think this
> approach would also allow the transmit complete tasklet in ohci1394.c
> revert to actually being a tasklet rather than called directly from the
> interrupt handler.
> 
[... stuff deleted...]
> > --- Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:
> > > I think I've found a particularly unpleasant bug in TI's TSB12LV26 OHCI
> > > chip.  What I've found is that if a response packet is sufficiently
> > > close to its associated request packet, that the TSB12LV26 will generate
> > > and interrupt for the response packet, then generate another interrupt
> > > for the request's ack packet after the response packet interrupt.
[... stuff deleted ...]

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com


--=-iucAttpgz2YON75GWvnZ
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=unsol_resp.patch
Content-Type: text/x-patch; name=unsol_resp.patch; charset=

Index: trunk/ieee1394_core.c
===================================================================
--- trunk/ieee1394_core.c	(revision 1111)
+++ trunk/ieee1394_core.c	(working copy)
@@ -31,6 +31,7 @@
 #include <linux/moduleparam.h>
 #include <linux/bitops.h>
 #include <linux/kdev_t.h>
+#include <asm/atomic.h>
 #include <asm/byteorder.h>
 #include <asm/semaphore.h>
 
@@ -156,6 +157,7 @@
 	packet->complete_data = NULL;
         packet->state = hpsb_unused;
         packet->generation = -1;
+ 	atomic_set(&packet->refcnt, 1);
 
         return packet;
 }
@@ -172,8 +174,10 @@
 {
         if (!packet) return;
 
-        kfree(packet->data);
-        kmem_cache_free(hpsb_packet_cache, packet);
+	if (atomic_dec_and_test(&packet->refcnt)) {
+		kfree(packet->data);
+		kmem_cache_free(hpsb_packet_cache, packet);
+	}
 }
 
 
@@ -412,8 +416,6 @@
 void hpsb_packet_sent(struct hpsb_host *host, struct hpsb_packet *packet, 
                       int ackcode)
 {
-        unsigned long flags;
-
         packet->ack_code = ackcode;
 
         if (packet->no_waiter) {
@@ -423,18 +425,22 @@
         }
 
         if (ackcode != ACK_PENDING || !packet->expect_response) {
+		atomic_dec(&packet->refcnt);
+		list_del(&packet->list);
                 packet->state = hpsb_complete;
                 run_packet_complete(packet);
                 return;
         }
 
+ 	if (packet->state == hpsb_complete) {
+ 		hpsb_free_packet(packet);
+ 		return;
+ 	}
+ 
+ 	atomic_dec(&packet->refcnt);
         packet->state = hpsb_pending;
         packet->sendtime = jiffies;
 
-        spin_lock_irqsave(&host->pending_pkt_lock, flags);
-        list_add_tail(&packet->list, &host->pending_packets);
-        spin_unlock_irqrestore(&host->pending_pkt_lock, flags);
-
 	mod_timer(&host->timeout, jiffies + host->timeout_interval);
 }
 
@@ -503,6 +509,7 @@
 int hpsb_send_packet(struct hpsb_packet *packet)
 {
         struct hpsb_host *host = packet->host;
+	unsigned long flags;
 
         if (host->is_shutdown)
 		return -EINVAL;
@@ -512,6 +519,13 @@
 
         packet->state = hpsb_queued;
 
+	if (!packet->no_waiter || packet->expect_response) {
+		atomic_inc(&packet->refcnt);
+		spin_lock_irqsave(&host->pending_pkt_lock, flags);
+		list_add_tail(&packet->list, &host->pending_packets);
+		spin_unlock_irqrestore(&host->pending_pkt_lock, flags);
+	}
+
         if (packet->node_id == host->node_id)
         { /* it is a local request, so handle it locally */
                 quadlet_t *data;
@@ -668,6 +682,10 @@
                 break;
         }
 
+	if (packet->state == hpsb_queued) {
+		packet->sendtime = jiffies;
+		packet->ack_code = ACK_PENDING;
+	}
         packet->state = hpsb_complete;
 	run_packet_complete(packet);
 }
Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 1111)
+++ trunk/ohci1394.c	(working copy)
@@ -2361,10 +2361,6 @@
 		event &= ~OHCI1394_busReset;
 	}
 
-	/* XXX: We need a way to also queue the OHCI1394_reqTxComplete,
-	 * but for right now we simply run it upon reception, to make sure
-	 * we get sent acks before response packets. This sucks mainly
-	 * because it halts the interrupt handler.  */
 	if (event & OHCI1394_reqTxComplete) {
 		struct dma_trm_ctx *d = &ohci->at_req_context;
 		DBGMSG(ohci->id, "Got reqTxComplete interrupt "
@@ -2373,7 +2369,7 @@
 			ohci1394_stop_context(ohci, d->ctrlClear,
 					      "reqTxComplete");
 		else
-			dma_trm_tasklet ((unsigned long)d);
+			tasklet_schedule(&d->task);
 		event &= ~OHCI1394_reqTxComplete;
 	}
 	if (event & OHCI1394_respTxComplete) {
Index: trunk/ieee1394_core.h
===================================================================
--- trunk/ieee1394_core.h	(revision 1111)
+++ trunk/ieee1394_core.h	(working copy)
@@ -4,6 +4,7 @@
 
 #include <linux/slab.h>
 #include <linux/devfs_fs_kernel.h>
+#include <asm/atomic.h>
 #include <asm/semaphore.h>
 #include "hosts.h"
 
@@ -59,6 +60,8 @@
         struct hpsb_host *host;
         unsigned int generation;
 
+ 	atomic_t refcnt;
+
 	/* Function (and possible data to pass to it) to call when this
 	 * packet is completed.  */
 	void (*complete_routine)(void *);
Index: branches/config-rom-2.4/ieee1394_core.c
===================================================================
--- branches/config-rom-2.4/ieee1394_core.c	(revision 1111)
+++ branches/config-rom-2.4/ieee1394_core.c	(working copy)
@@ -30,6 +30,7 @@
 #include <linux/module.h>
 #include <linux/proc_fs.h>
 #include <linux/bitops.h>
+#include <asm/atomic.h>
 #include <asm/byteorder.h>
 #include <asm/semaphore.h>
 
@@ -157,6 +158,7 @@
         packet->state = hpsb_unused;
         packet->generation = -1;
         packet->data_be = 1;
+	atomic_set(&packet->refcnt, 1);
 
         return packet;
 }
@@ -173,8 +175,10 @@
 {
         if (!packet) return;
 
-        kfree(packet->data);
-        kmem_cache_free(hpsb_packet_cache, packet);
+	if (atomic_dec_and_test(&packet->refcnt)) {
+		kfree(packet->data);
+		kmem_cache_free(hpsb_packet_cache, packet);
+	}
 }
 
 
@@ -413,8 +417,6 @@
 void hpsb_packet_sent(struct hpsb_host *host, struct hpsb_packet *packet, 
                       int ackcode)
 {
-        unsigned long flags;
-
         packet->ack_code = ackcode;
 
         if (packet->no_waiter) {
@@ -424,6 +426,8 @@
         }
 
         if (ackcode != ACK_PENDING || !packet->expect_response) {
+		atomic_dec(&packet->refcnt);
+		list_del(&packet->list);
                 packet->state = hpsb_complete;
                 up(&packet->state_change);
                 up(&packet->state_change);
@@ -431,13 +435,15 @@
                 return;
         }
 
+	if (packet->state == hpsb_complete) {
+		free_hpsb_packet(packet);
+		return;
+	}
+
+	atomic_dec(&packet->refcnt);
         packet->state = hpsb_pending;
         packet->sendtime = jiffies;
 
-        spin_lock_irqsave(&host->pending_pkt_lock, flags);
-        list_add_tail(&packet->list, &host->pending_packets);
-        spin_unlock_irqrestore(&host->pending_pkt_lock, flags);
-
         up(&packet->state_change);
 	mod_timer(&host->timeout, jiffies + host->timeout_interval);
 }
@@ -515,6 +521,7 @@
 int hpsb_send_packet(struct hpsb_packet *packet)
 {
         struct hpsb_host *host = packet->host;
+	unsigned long flags;
 
         if (host->is_shutdown || host->in_bus_reset
             || (packet->generation != get_hpsb_generation(host))) {
@@ -523,6 +530,13 @@
 
         packet->state = hpsb_queued;
 
+	if (!packet->no_waiter || packet->expect_response) {
+		atomic_inc(&packet->refcnt);
+		spin_lock_irqsave(&host->pending_pkt_lock, flags);
+		list_add_tail(&packet->list, &host->pending_packets);
+		spin_unlock_irqrestore(&host->pending_pkt_lock, flags);
+	}
+
         if (packet->node_id == host->node_id)
         { /* it is a local request, so handle it locally */
                 quadlet_t *data;
@@ -666,6 +680,11 @@
                 break;
         }
 
+	if (packet->state == hpsb_queued) {
+		packet->sendtime = jiffies;
+		packet->ack_code = ACK_PENDING;
+		up(&packet->state_change);
+	}
         packet->state = hpsb_complete;
         up(&packet->state_change);
 	run_packet_complete(packet);
Index: branches/config-rom-2.4/ohci1394.c
===================================================================
--- branches/config-rom-2.4/ohci1394.c	(revision 1111)
+++ branches/config-rom-2.4/ohci1394.c	(working copy)
@@ -2351,10 +2351,6 @@
 		event &= ~OHCI1394_busReset;
 	}
 
-	/* XXX: We need a way to also queue the OHCI1394_reqTxComplete,
-	 * but for right now we simply run it upon reception, to make sure
-	 * we get sent acks before response packets. This sucks mainly
-	 * because it halts the interrupt handler.  */
 	if (event & OHCI1394_reqTxComplete) {
 		struct dma_trm_ctx *d = &ohci->at_req_context;
 		DBGMSG(ohci->id, "Got reqTxComplete interrupt "
@@ -2363,7 +2359,7 @@
 			ohci1394_stop_context(ohci, d->ctrlClear,
 					      "reqTxComplete");
 		else
-			dma_trm_tasklet ((unsigned long)d);
+			tasklet_schedule(&d->task);
 		event &= ~OHCI1394_reqTxComplete;
 	}
 	if (event & OHCI1394_respTxComplete) {
Index: branches/config-rom-2.4/ieee1394_core.h
===================================================================
--- branches/config-rom-2.4/ieee1394_core.h	(revision 1111)
+++ branches/config-rom-2.4/ieee1394_core.h	(working copy)
@@ -5,6 +5,7 @@
 #include <linux/slab.h>
 #include <linux/devfs_fs_kernel.h>
 #include <linux/proc_fs.h>
+#include <asm/atomic.h>
 #include <asm/semaphore.h>
 #include "hosts.h"
 
@@ -67,6 +68,7 @@
 
         /* Very core internal, don't care. */
         struct semaphore state_change;
+	atomic_t refcnt;
 
 	/* Function (and possible data to pass to it) to call when this
 	 * packet is completed.  */

--=-iucAttpgz2YON75GWvnZ--




