Date: Sun, 27 May 2007 23:14:05 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: eth1394: revert parent device to that in 2.6.20
In-Reply-To: <tkrat.66e0725492c2dbc3@s5r6.in-berlin.de>
Message-ID: <tkrat.43b8f251d46596d1@s5r6.in-berlin.de>
References: <1180086653.4226.10.camel@lov.localdomain>
	<tkrat.66e0725492c2dbc3@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After ieee1394 was converted away from class_device like the networking
subsystem was already in 2.6.21, eth1394's device may point to the
fw-host device as its parent again like in 2.6.20.

This affects userspace tools which examine the sysfs representation of
eth1394's device.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Depends on patch 'ieee1394: convert ieee1394 from "struct class_device"
to "struct device"'

 drivers/ieee1394/eth1394.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

Index: linux/drivers/ieee1394/eth1394.c
===================================================================
--- linux.orig/drivers/ieee1394/eth1394.c
+++ linux/drivers/ieee1394/eth1394.c
@@ -599,9 +599,7 @@ static void ether1394_add_host(struct hp
 	}
 
 	SET_MODULE_OWNER(dev);
-
-	/* This used to be &host->device in Linux 2.6.20 and before. */
-	SET_NETDEV_DEV(dev, host->device.parent);
+	SET_NETDEV_DEV(dev, &host->device);
 
 	priv = netdev_priv(dev);
 	INIT_LIST_HEAD(&priv->ip_node_list);

-- 
Stefan Richter
-=====-=-=== -=-= ==-==
http://arcgraph.de/sr/




