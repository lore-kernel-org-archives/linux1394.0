From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 7/11] [netdrvr eth1394] use netdev_priv
Message-ID: <20050201193110.GU18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:36:16 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This was missed during the merge to Linux 2.6 BK (r1235).

#   2004/08/29 17:50:16-04:00 viro@www.linux.org.uk
#   [netdrvr eth1394] use netdev_priv

Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: ieee1394/eth1394.c
===================================================================
--- ieee1394.orig/eth1394.c	2005-01-31 13:49:00.000000000 -0500
+++ ieee1394/eth1394.c	2005-01-31 13:50:15.000000000 -0500
@@ -267,7 +267,7 @@ static struct net_device_stats *ether139
 static void ether1394_tx_timeout (struct net_device *dev)
 {
 	ETH1394_PRINT (KERN_ERR, dev->name, "Timeout, resetting host %s\n",
-		       ((struct eth1394_priv *)(dev->priv))->host->driver->name);
+		       ((struct eth1394_priv *)netdev_priv(dev))->host->driver->name);
 
 	highlevel_host_reset (((struct eth1394_priv *)netdev_priv(dev))->host);
 
@@ -707,7 +707,7 @@ static void ether1394_host_reset (struct
 		return;
 
 	dev = hi->dev;
-	priv = (struct eth1394_priv *)dev->priv;
+	priv = (struct eth1394_priv *)netdev_priv(dev);
 
 	/* Reset our private host data, but not our mtu */
 	netif_stop_queue (dev);



