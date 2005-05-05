From: Jody McIntyre <scjody@modernduck.com>
Subject: Fix for furthur "no tlabel match" problems
Message-ID: <20050505183835.GW31050@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 11:39:52 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm still seeing premature packet expiries resulting in "no tlabel
match" problems when the reply packet comes back (the packet expires
while still in the send queue) on one of my systems.  Any thoughts on
the following patch?  It fixes the problem for me and seems clean
enough.  The highest possible split transaction timeout is just under
4 seconds, so 10 seconds should be fine.  The only alternative I can
think of is to flag a packet as "still queued" and check that in
calculate_expire().  Comments?

Jody

---
Set the initial sendtime to be 10 seconds in the future, to avoid
the packet timing out while it's still queued to be sent.  This fixes
furthur "no tlabel match" problems caused by premature expiry.

Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

Index: linus-2.6/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linus-2.6.orig/drivers/ieee1394/ieee1394_core.c	2005-05-05 14:26:41.000000000 -0400
+++ linus-2.6/drivers/ieee1394/ieee1394_core.c	2005-05-05 14:27:26.000000000 -0400
@@ -520,7 +520,7 @@ int hpsb_send_packet(struct hpsb_packet 
 
 	if (!packet->no_waiter || packet->expect_response) {
 		atomic_inc(&packet->refcnt);
-		packet->sendtime = jiffies;
+		packet->sendtime = jiffies + 10 * HZ;
 		skb_queue_tail(&host->pending_packet_queue, packet->skb);
 	}
 



