Date: Sat, 21 Apr 2007 18:36:26 +0900
From: Akinobu Mita <akinobu.mita@gmail.com>
Subject: [PATCH] eth1394: fix error path in module_init
Message-ID: <20070421093626.GA11391@APFDCB5C>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

This patch fixes some error handlings in eth1394:

- check return value of kmem_cache_create()
- cleanup resources if hpsb_register_protocol() fails

Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>

---
 drivers/ieee1394/eth1394.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

Index: 2.6-mm/drivers/ieee1394/eth1394.c
===================================================================
--- 2.6-mm.orig/drivers/ieee1394/eth1394.c
+++ 2.6-mm/drivers/ieee1394/eth1394.c
@@ -1755,13 +1755,24 @@ static struct ethtool_ops ethtool_ops = 
 
 static int __init ether1394_init_module (void)
 {
-	packet_task_cache = kmem_cache_create("packet_task", sizeof(struct packet_task),
+	int err;
+
+	packet_task_cache = kmem_cache_create("packet_task",
+					      sizeof(struct packet_task),
 					      0, 0, NULL, NULL);
+	if (!packet_task_cache)
+		return -ENOMEM;
 
 	/* Register ourselves as a highlevel driver */
 	hpsb_register_highlevel(&eth1394_highlevel);
 
-	return hpsb_register_protocol(&eth1394_proto_driver);
+	err = hpsb_register_protocol(&eth1394_proto_driver);
+	if (err) {
+		hpsb_unregister_highlevel(&eth1394_highlevel);
+		kmem_cache_destroy(packet_task_cache);
+	}
+
+	return err;
 }
 
 static void __exit ether1394_exit_module (void)



