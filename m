Date: Sun, 8 Jul 2007 13:34:21 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: first minimal NUMA awareness
Message-ID: <tkrat.a9c71958a0779a73@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: netdev@vger.kernel.org

Association of a host device with a node on NUMA machines optimizes
allocations of skbs given from the networking stack to eth1394.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Note, in Linux 2.6.20 and earlier and 2.6.23 and later, eth1394 calls
or will call SET_NETDEV_DEV(eth1394_netdev, &h->device).

 drivers/ieee1394/hosts.c |    1 +
 1 file changed, 1 insertion(+)

Index: linux-2.6.22-rc7/drivers/ieee1394/hosts.c
===================================================================
--- linux-2.6.22-rc7.orig/drivers/ieee1394/hosts.c
+++ linux-2.6.22-rc7/drivers/ieee1394/hosts.c
@@ -154,6 +154,7 @@ struct hpsb_host *hpsb_alloc_host(struct
 
 	memcpy(&h->device, &nodemgr_dev_template_host, sizeof(h->device));
 	h->device.parent = dev;
+	set_dev_node(&h->device, dev_to_node(dev));
 	snprintf(h->device.bus_id, BUS_ID_SIZE, "fw-host%d", h->id);
 
 	h->host_dev.parent = &h->device;

-- 
Stefan Richter
-=====-=-=== -=== -=---
http://arcgraph.de/sr/




