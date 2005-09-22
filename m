Message-Id: <20050922232531.967132000@conifer.conscoop.ottawa.on.ca>
References: <20050922232437.426645000@conifer.conscoop.ottawa.on.ca>
From: scjody@modernduck.com
Subject: [patch 08/10] Kill skb->list
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:28:28 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=kill_skb_list.patch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

tree 2fd51ff3b7097eb3ffc41ea3a1d8b3ba04715b4c
parent 6869c4d8e066e21623c812c448a05f1ed931c9c6
author David S. Miller <davem@davemloft.net> Wed, 10 Aug 2005 09:25:21 -0700
committer David S. Miller <davem@sunset.davemloft.net> Tue, 30 Aug 2005 05:31:14 -0700

[NET]: Kill skb->list

Remove the "list" member of struct sk_buff, as it is entirely
redundant.  All SKB list removal callers know which list the
SKB is on, so storing this in sk_buff does nothing other than
taking up some space.

Two tricky bits were SCTP, which I took care of, and two ATM
drivers which Francois Romieu <romieu@fr.zoreil.com> fixed
up.

Signed-off-by: David S. Miller <davem@davemloft.net>
Signed-off-by: Francois Romieu <romieu@fr.zoreil.com>
Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

 drivers/ieee1394/ieee1394_core.c |    4 

Index: ieee1394/ieee1394_core.c
===================================================================
--- ieee1394.orig/ieee1394_core.c
+++ ieee1394/ieee1394_core.c
@@ -669,7 +669,7 @@ static void handle_packet_response(struc
                 return;
         }
 
-	__skb_unlink(skb, skb->list);
+	__skb_unlink(skb, &host->pending_packet_queue);
 
 	if (packet->state == hpsb_queued) {
 		packet->sendtime = jiffies;
@@ -977,7 +977,7 @@ void abort_timedouts(unsigned long __opa
 		packet = (struct hpsb_packet *)skb->data;
 
 		if (time_before(packet->sendtime + expire, jiffies)) {
-			__skb_unlink(skb, skb->list);
+			__skb_unlink(skb, &host->pending_packet_queue);
 			packet->state = hpsb_complete;
 			packet->ack_code = ACKX_TIMEOUT;
 			queue_packet_complete(packet);

--



