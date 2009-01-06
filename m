Date: Tue, 6 Jan 2009 14:55:54 -0800
From: Stephen Hemminger <shemminger@vyatta.com>
Subject: [PATCH 2/3] ieee1394: remove unneeded last_rx
Message-ID: <20090106145554.53ef1ccc@extreme>
In-Reply-To: <20090106145456.37ecedaa@extreme>
References: <20090106145456.37ecedaa@extreme>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: krh@redhat.com, stefanr@s5r6.in-berlin.de, David Miller <davem@davemloft.net>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Last_rx is now done if needed inside bonding.

Signed-off-by: Stephen Hemminger <shemminger@vyatta.com>

--- a/drivers/ieee1394/eth1394.c	2009-01-03 20:19:30.123514679 -0800
+++ b/drivers/ieee1394/eth1394.c	2009-01-03 20:21:51.018766544 -0800
@@ -1234,8 +1238,6 @@ bad_proto:
 	if (netif_queue_stopped(dev))
 		netif_wake_queue(dev);
 
-	dev->last_rx = jiffies;
-
 	return 0;
 }
 



