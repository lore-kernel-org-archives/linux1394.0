From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br> <or65cglxpy.fsf@livre.redhat.lsd.ic.unicamp.br> <or7jwwl0ai.fsf@livre.redhat.lsd.ic.unicamp.br>
In-Reply-To: <or7jwwl0ai.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Message-Id: <200404042311.47168.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  4 21:12:03 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Sunday 04 April 2004 01:33 am, Alexandre Oliva wrote:
> On Apr  3, 2004, Alexandre Oliva <oliva@lsd.ic.unicamp.br> wrote:
> 
> > Same here.  My RAID1 arrangement with two external Firewire disks
> > survived an all-nighter with this patch.  Yay!  Thanks,
> 
> Spoke too soon :-(
> 
> I ran into a problem with similar symptoms to the ones I used to have
> before early this evening: apparently one of the disks entered
> power-save mode (lots of aborted sbp2 commands messages) and its raid
> member was marked as faulty, but the system kept happily going.  A few
> hours later, the other disk experienced a similar sequence of aborted
> sbp2 commands, a SCSI error and then the whole raid device became
> unavailable, and the ext3 filesystem had a journal I/O commit error
> and was remounted R/O.
> 
> No stack trace at this time, except for the ext3 journal commit
> failure after the raid device became unavailable :-(
> 

I think you are now seeing some other problem. I was getting the aborted
messages from spb2 before, the difference is that with my fix the system
recovers fine (but since you are using RAID it can change thigs wrt
recovery).

Btw, I have better version of my patch as the first attempt could cause
memory leakage. It will give you some fuzz as it is on top of my trailing
whitespace fixes that you can fetch from:

http://www.geocities.com/dt_or/ieee1394/ieee1394-whitespace.tar.gz
 
-- 
Dmitry


===================================================================


ChangeSet@1.1724, 2004-04-04 22:55:47-05:00, dtor_core@ameritech.net
  IEEE1394: Fix race between hpsb_packet_sent, hpsb_packet_received
  	  resulting in hpsb_thread trying free the same packet twice.


 ieee1394_core.c |   20 ++++++++++++++++----
 ieee1394_core.h |    1 +
 2 files changed, 17 insertions(+), 4 deletions(-)


===================================================================



diff -Nru a/drivers/ieee1394/ieee1394_core.c b/drivers/ieee1394/ieee1394_core.c
--- a/drivers/ieee1394/ieee1394_core.c	Sun Apr  4 23:00:42 2004
+++ b/drivers/ieee1394/ieee1394_core.c	Sun Apr  4 23:00:42 2004
@@ -96,7 +96,7 @@
 	WARN_ON(packet->complete_routine != NULL);
 	packet->complete_routine = routine;
 	packet->complete_data = data;
-	return;
+	atomic_set(&packet->completion_armed, 1);
 }
 
 /**
@@ -401,6 +401,8 @@
 void hpsb_packet_sent(struct hpsb_host *host, struct hpsb_packet *packet,
                       int ackcode)
 {
+	unsigned long flags;
+
 	packet->ack_code = ackcode;
 
 	if (packet->no_waiter) {
@@ -411,7 +413,17 @@
 
 	if (ackcode != ACK_PENDING || !packet->expect_response) {
 		atomic_dec(&packet->refcnt);
-		skb_unlink(packet->skb);
+
+		/*
+		 * We could simply use skb_unlink but we have to be sure
+		 * that we are removing packet from host's pending queue,
+		 * not from completion thread's queue
+		 */
+		spin_lock_irqsave(&host->pending_packet_queue.lock, flags);
+		if (packet->skb->list == &host->pending_packet_queue)
+			__skb_unlink(packet->skb, packet->skb->list);
+		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
+
 		packet->state = hpsb_complete;
 		queue_packet_complete(packet);
 		return;
@@ -1003,13 +1015,13 @@
 
 static void queue_packet_complete(struct hpsb_packet *packet)
 {
-	if (packet->complete_routine != NULL) {
+	if (packet->complete_routine != NULL &&
+	    atomic_dec_and_test(&packet->completion_armed)) {
 		skb_queue_tail(&hpsbpkt_queue, packet->skb);
 
 		/* Signal the kernel thread to handle this */
 		up(&khpsbpkt_sig);
 	}
-	return;
 }
 
 static int hpsbpkt_thread(void *__hi)
diff -Nru a/drivers/ieee1394/ieee1394_core.h b/drivers/ieee1394/ieee1394_core.h
--- a/drivers/ieee1394/ieee1394_core.h	Sun Apr  4 23:00:42 2004
+++ b/drivers/ieee1394/ieee1394_core.h	Sun Apr  4 23:00:42 2004
@@ -69,6 +69,7 @@
 	 * packet is completed.  */
 	void (*complete_routine)(void *);
 	void *complete_data;
+	atomic_t completion_armed;
 
 	/* XXX This is just a hack at the moment */
 	struct sk_buff *skb;



