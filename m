From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH] Re: incorrect "unsolicited response packet received" on connection
Message-ID: <20050113191904.GF25389@conscoop.ottawa.on.ca>
References: <b2971d463d6eb2f2641fa7e38b9d157a@localhost> <20050111212832.GJ17120@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050111212832.GJ17120@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 13 11:20:09 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

The root cause of this problem is packets being removed in
abort_timedouts() because packet->sendtime is not set until
hpsb_packet_sent().  This patch fixes the problem by setting
packet->sendtime before adding the packet to the queue.  The time will
be updated in hpsb_packet_sent().  An alternative to this fix is to
ignore packets with sendtime == 0 in abort_timedouts() but that requires
special handling for jiffies == 0.

Jody


Sets the sendtime of a packet _before_ adding it to pending_packet_queue,
to prevent premature expiry (which leads to "unsolicited response packet"
errors, among other things).

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c	2005-01-13 13:56:51.000000000 -0500
+++ linux/drivers/ieee1394/ieee1394_core.c	2005-01-13 13:59:13.000000000 -0500
@@ -520,6 +520,7 @@ int hpsb_send_packet(struct hpsb_packet 
 
 	if (!packet->no_waiter || packet->expect_response) {
 		atomic_inc(&packet->refcnt);
+		packet->sendtime = jiffies;
 		skb_queue_tail(&host->pending_packet_queue, packet->skb);
 	}
 



