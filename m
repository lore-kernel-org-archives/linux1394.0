Message-ID: <3F7710D5.1090301@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: [PATCH] Remove packet->state_change semaphore
Content-Type: multipart/mixed;
 boundary="------------090800070103070309020506"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 28 09:51:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------090800070103070309020506
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ben,

This is the last clean-up patch from me for now.  This one removes the 
state_change semaphore from the hpsb_packet struct.  It is redundant to 
have both the semaphore and the callback. With the callback you can 
still get the blocking behaviour used in hpsb_read(), hpsb_write() etc. 
by using the callback to complete a completion struct.

You had to down the semaphore twice to wait for a complete transaction: 
once for sending the packet and once for receiving the response 
subaction.  However, that flexibility was never used, and I don't think 
it will be - if you can afford to block (i.e. process context) you want 
to wait for the whole transaction, and if you can't wait (irq context), 
well nothing has changed.

This patch depends on the previous patch (that renamed alloc_hpsb_packet()).

regards,
Kristian

--------------090800070103070309020506
Content-Type: text/plain;
 name="state-change-removed"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="state-change-removed"

diff -u ieee1394-alloc-renamed/ieee1394_core.c ieee1394/ieee1394_core.c
--- ieee1394-alloc-renamed/ieee1394_core.c	2003-09-28 17:36:19.000000000 +0200
+++ ieee1394/ieee1394_core.c	2003-09-28 17:47:27.000000000 +0200
@@ -152,7 +152,6 @@
         }
 
         INIT_LIST_HEAD(&packet->list);
-        sema_init(&packet->state_change, 0);
 	packet->complete_routine = NULL;
 	packet->complete_data = NULL;
         packet->state = hpsb_unused;
@@ -425,8 +424,6 @@
 
         if (ackcode != ACK_PENDING || !packet->expect_response) {
                 packet->state = hpsb_complete;
-                up(&packet->state_change);
-                up(&packet->state_change);
                 run_packet_complete(packet);
                 return;
         }
@@ -438,7 +435,6 @@
         list_add_tail(&packet->list, &host->pending_packets);
         spin_unlock_irqrestore(&host->pending_pkt_lock, flags);
 
-        up(&packet->state_change);
 	mod_timer(&host->timeout, jiffies + host->timeout_interval);
 }
 
@@ -484,15 +480,7 @@
 
 	packet->generation = get_hpsb_generation(host);
 
-	if (hpsb_send_packet(packet) < 0) {
-		retval = -EINVAL;
-		goto fail;
-	}
-
-	down(&packet->state_change);
-	down(&packet->state_change);
-
-fail:
+	retval = hpsb_send_packet_and_wait(packet);
 	hpsb_free_packet(packet);
 
 	return retval;
@@ -574,6 +562,25 @@
         return host->driver->transmit_packet(host, packet);
 }
 
+static void complete_packet(void *data)
+{
+	complete((struct completion *) data);
+}
+
+int hpsb_send_packet_and_wait(struct hpsb_packet *packet)
+{
+	struct completion done;
+	int retval;
+
+	init_completion(&done);
+	hpsb_set_packet_complete_task(packet, complete_packet, &done);
+	retval = hpsb_send_packet(packet);
+	if (retval == 0)
+		wait_for_completion(&done);
+
+	return retval;
+}
+
 static void send_packet_nocare(struct hpsb_packet *packet)
 {
         if (hpsb_send_packet(packet) < 0) {
@@ -658,7 +665,6 @@
         }
 
         packet->state = hpsb_complete;
-        up(&packet->state_change);
 	run_packet_complete(packet);
 }
 
@@ -941,7 +947,6 @@
                 list_del(&packet->list);
                 packet->state = hpsb_complete;
                 packet->ack_code = ACKX_ABORTED;
-                up(&packet->state_change);
 		run_packet_complete(packet);
         }
 }
@@ -979,7 +984,6 @@
                 list_del(&packet->list);
                 packet->state = hpsb_complete;
                 packet->ack_code = ACKX_TIMEOUT;
-                up(&packet->state_change);
 		run_packet_complete(packet);
         }
 }
@@ -1215,6 +1219,7 @@
 EXPORT_SYMBOL(hpsb_free_packet);
 EXPORT_SYMBOL(hpsb_send_phy_config);
 EXPORT_SYMBOL(hpsb_send_packet);
+EXPORT_SYMBOL(hpsb_send_packet_and_wait);
 EXPORT_SYMBOL(hpsb_reset_bus);
 EXPORT_SYMBOL(hpsb_bus_reset);
 EXPORT_SYMBOL(hpsb_selfid_received);
diff -u ieee1394-alloc-renamed/ieee1394_core.h ieee1394/ieee1394_core.h
--- ieee1394-alloc-renamed/ieee1394_core.h	2003-09-28 17:36:19.000000000 +0200
+++ ieee1394/ieee1394_core.h	2003-09-28 17:47:45.000000000 +0200
@@ -59,9 +59,6 @@
         struct hpsb_host *host;
         unsigned int generation;
 
-        /* Very core internal, don't care. */
-        struct semaphore state_change;
-
 	/* Function (and possible data to pass to it) to call when this
 	 * packet is completed.  */
 	void (*complete_routine)(void *);
@@ -114,6 +111,12 @@
  */
 int hpsb_send_packet(struct hpsb_packet *packet);
 
+/*
+ * Queue packet for transmitting, and block until the transaction
+ * completes. Return 0 on success, negative errno on failure.
+ */
+int hpsb_send_packet_and_wait(struct hpsb_packet *packet);
+
 /* Initiate bus reset on the given host.  Returns 1 if bus reset already in
  * progress, 0 otherwise. */
 int hpsb_reset_bus(struct hpsb_host *host, int type);
diff -u ieee1394-alloc-renamed/ieee1394_transactions.c ieee1394/ieee1394_transactions.c
--- ieee1394-alloc-renamed/ieee1394_transactions.c	2003-09-28 17:36:19.000000000 +0200
+++ ieee1394/ieee1394_transactions.c	2003-09-28 17:42:17.000000000 +0200
@@ -478,12 +478,10 @@
         }
 
 	packet->generation = generation;
-        retval = hpsb_send_packet(packet);
+        retval = hpsb_send_packet_and_wait(packet);
 	if (retval < 0)
 		goto hpsb_read_fail;
 
-        down(&packet->state_change);
-        down(&packet->state_change);
         retval = hpsb_packet_success(packet);
 
         if (retval == 0) {
@@ -519,12 +517,10 @@
 		return -ENOMEM;
 
 	packet->generation = generation;
-        retval = hpsb_send_packet(packet);
+        retval = hpsb_send_packet_and_wait(packet);
 	if (retval < 0)
 		goto hpsb_write_fail;
 
-        down(&packet->state_change);
-        down(&packet->state_change);
         retval = hpsb_packet_success(packet);
 
 hpsb_write_fail:
@@ -548,12 +544,10 @@
                 return -ENOMEM;
 
 	packet->generation = generation;
-        retval = hpsb_send_packet(packet);
+        retval = hpsb_send_packet_and_wait(packet);
 	if (retval < 0)
 		goto hpsb_lock_fail;
 
-        down(&packet->state_change);
-        down(&packet->state_change);
         retval = hpsb_packet_success(packet);
 
         if (retval == 0) {
@@ -580,12 +574,10 @@
 		return -ENOMEM;
 
 	packet->generation = generation;
-	retval = hpsb_send_packet(packet);
+	retval = hpsb_send_packet_and_wait(packet);
 	if (retval < 0)
 		goto hpsb_lock64_fail;
 
-	down(&packet->state_change);
-	down(&packet->state_change);
 	retval = hpsb_packet_success(packet);
 
 	if (retval == 0)

--------------090800070103070309020506--




