From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: Call for patches
References: <20040405201350.24104.qmail@web80508.mail.yahoo.com> <20040405210926.GA1466@phunnypharm.org>
In-Reply-To: <20040405210926.GA1466@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200404060055.08352.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 22:56:01 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Monday 05 April 2004 04:09 pm, Ben Collins wrote:
> > Because hpsb_packet_sent is asynchronous - it's a response from the
> > hardware that packet has been sent to a device and it is executed in IRQ
> > context (tasklet actually). Sequence:
> > 
> > Driver code(Sbp2) -> hpsb_send_packet -> device's transmit code
> > ....
> > device accepts packet (IRQ context) -> dma_trm_tasklet ->hpsb_packet_sent
> > 
> > Now, if send failed or something else happened (so it's not pending) we
> > need to free resources so we schedule packet for completion. We don't
> > expect a response, we just need to do cleanup. The original thread that
> > called hpsb_send_packet does not have to wait so it may be long gone off
> > to do some other task.
> 
> So we've hit our old problem that was supposed to be fixed by all this
> weird code.
> 
> This patch should fix it, until I figure out something better. I want to
> clean this up correctly one and for all.
> 
Ok, if you feel this way... I think I may have something reasonable in couple
of days. In the meantime, would you consider a tiny patch that keeps refcount
somewhat straight:

===================================================================


ChangeSet@1.1725, 2004-04-06 00:51:54-05:00, dtor_core@ameritech.net
  IEEE1394: Refcount fixes:
            1. Do not drop reference in hpsb_packet_sent until
               packet is sent to the completion queue.
  	  2. Remove packet from host's pending queue and decrement
               refcount if driver's trasmit fails


 ieee1394_core.c |   27 +++++++++++++++++++--------
 1 files changed, 19 insertions(+), 8 deletions(-)


===================================================================



diff -Nru a/drivers/ieee1394/ieee1394_core.c b/drivers/ieee1394/ieee1394_core.c
--- a/drivers/ieee1394/ieee1394_core.c	Tue Apr  6 00:53:12 2004
+++ b/drivers/ieee1394/ieee1394_core.c	Tue Apr  6 00:53:12 2004
@@ -409,11 +409,9 @@
 	}
 
 	if (ackcode != ACK_PENDING || !packet->expect_response) {
-		atomic_dec(&packet->refcnt);
 		skb_unlink(packet->skb);
 		packet->state = hpsb_complete;
 		queue_packet_complete(packet);
-		return;
 	}
 
 	if (packet->state == hpsb_complete) {
@@ -493,6 +491,7 @@
 int hpsb_send_packet(struct hpsb_packet *packet)
 {
 	struct hpsb_host *host = packet->host;
+	int rc;
 
         if (host->is_shutdown)
 		return -EINVAL;
@@ -505,11 +504,6 @@
 	/* This just seems silly to me */
 	WARN_ON(packet->no_waiter && packet->expect_response);
 
-	if (!packet->no_waiter || packet->expect_response) {
-		atomic_inc(&packet->refcnt);
-		skb_queue_tail(&host->pending_packet_queue, packet->skb);
-	}
-
         if (packet->node_id == host->node_id) {
 		/* it is a local request, so handle it locally */
 
@@ -530,6 +524,11 @@
                 dump_packet("send packet local:", packet->header,
                             packet->header_size);
 
+		if (!packet->no_waiter) {
+			atomic_inc(&packet->refcnt);
+			skb_queue_tail(&host->pending_packet_queue, packet->skb);
+		}
+
                 hpsb_packet_sent(host, packet, packet->expect_response ? ACK_PENDING : ACK_COMPLETE);
                 hpsb_packet_received(host, data, size, 0);
 
@@ -560,7 +559,19 @@
         }
 #endif
 
-        return host->driver->transmit_packet(host, packet);
+	if (!packet->no_waiter) {
+		atomic_inc(&packet->refcnt);
+		skb_queue_tail(&host->pending_packet_queue, packet->skb);
+	}
+
+	rc = host->driver->transmit_packet(host, packet);
+
+	if (rc < 0 && !packet->no_waiter) {
+		skb_unlink(packet->skb);
+		atomic_dec(&packet->refcnt);
+	}
+
+	return rc;
 }
 
 /* We could just use complete() directly as the packet complete



