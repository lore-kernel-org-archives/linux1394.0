MIME-Version: 1.0
Message-ID: <16535.35963.980340.942613@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: [PATCH] fix races in ieee1394_core.c
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 05:30:17 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: bcollins@debian.org, linux1394-devel@lists.sf.net
Cc: torvalds@osdl.org, akpm@osdl.org

I have been having intermittent problems and general flakiness with
the ieee1394 stack on my dual G5 powermac, including what looked like
a memory leak that resulted in my having hardly any memory available
after a few days.  I have a firewire hard disk that I use pretty
heavily; I have copies of all my kernel trees on it for instance.

I dived into the ieee1394_core.c code and found that the sending side
of the code has some SMP races.

The SMP races are there because the code assumes that packet->state
reflects whether the packet is on the host->pending_packet_queue list
or not.  In general it does, but handle_packet_response() sets
packet->state with no lock held, having previously removed the packet
from the list.  Thus AFAICS it is possible for one CPU executing
hpsb_packet_sent() to see an old value of packet->state while another
CPU is executing in handle_packet_response() and modifying the state.

The patch below fixes this basically by including the changes to
packet->state, and the code that tests that state, in the regions
under the host->pending_packet_queue lock.

It seems to me also that the existing code would do the wrong thing in
the case where handle_packet_response() gets called before
hpsb_packet_sent() but the condition

	if (ackcode != ACK_PENDING || !packet->expect_response)

is true.  Maybe that can never happen, but it is easy to move the
processing of the packet->state == hpsb_complete case in with the
packet->no_waiter case and avoid any potential problem.

I also included code to handle the packet->no_waiter case in
queue_packet_complete(), because that can happen in the
abort_requests() and abort_timedouts() cases AFAICS.

Comments?  This patch does make firewire work better for me, although
still not perfectly (it gets timeouts on the sbp2 login far too often,
as well as aborted sbp2 commands from time to time).

Paul.

diff -urN linux-2.5/drivers/ieee1394/ieee1394_core.c g5-ppc64/drivers/ieee1394/ieee1394_core.c
--- linux-2.5/drivers/ieee1394/ieee1394_core.c	2004-04-19 08:07:02.000000000 +1000
+++ g5-ppc64/drivers/ieee1394/ieee1394_core.c	2004-05-03 22:53:03.000000000 +1000
@@ -400,31 +400,35 @@
 void hpsb_packet_sent(struct hpsb_host *host, struct hpsb_packet *packet,
                       int ackcode)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&host->pending_packet_queue.lock, flags);
+
 	packet->ack_code = ackcode;
 
-	if (packet->no_waiter) {
-		/* must not have a tlabel allocated */
+	if (packet->no_waiter || packet->state == hpsb_complete) {
+		/* if packet->no_waiter, must not have a tlabel allocated */
+		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
 		hpsb_free_packet(packet);
 		return;
 	}
 
+	atomic_dec(&packet->refcnt);	/* drop HC's reference */
+	/* here the packet must be on the host->pending_packet_queue */
+
 	if (ackcode != ACK_PENDING || !packet->expect_response) {
-		atomic_dec(&packet->refcnt);
-		skb_unlink(packet->skb);
 		packet->state = hpsb_complete;
+		__skb_unlink(packet->skb, &host->pending_packet_queue);
+		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
 		queue_packet_complete(packet);
 		return;
 	}
 
-	if (packet->state == hpsb_complete) {
-		hpsb_free_packet(packet);
-		return;
-	}
-
-	atomic_dec(&packet->refcnt);
 	packet->state = hpsb_pending;
 	packet->sendtime = jiffies;
 
+	spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
+
 	mod_timer(&host->timeout, jiffies + host->timeout_interval);
 }
 
@@ -658,14 +662,13 @@
         }
 
         if (!tcode_match) {
+		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
                 HPSB_INFO("unsolicited response packet received - tcode mismatch");
                 dump_packet("contents:", data, 16);
-		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
                 return;
         }
 
 	__skb_unlink(skb, skb->list);
-	spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
 
 	if (packet->state == hpsb_queued) {
 		packet->sendtime = jiffies;
@@ -673,6 +676,8 @@
 	}
 
 	packet->state = hpsb_complete;
+	spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
+
 	queue_packet_complete(packet);
 }
 
@@ -1002,6 +1007,10 @@
 
 static void queue_packet_complete(struct hpsb_packet *packet)
 {
+	if (packet->no_waiter) {
+		hpsb_free_packet(packet);
+		return;
+	}
 	if (packet->complete_routine != NULL) {
 		skb_queue_tail(&hpsbpkt_queue, packet->skb);
 

