From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 8/11] Fix whitespace to match Linux 2.6 BK.
Message-ID: <20050201193148.GV18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:34:50 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Fix whitespace to match Linux 2.6 BK.

Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: ieee1394/eth1394.c
===================================================================
--- ieee1394.orig/eth1394.c	2005-01-31 13:50:51.000000000 -0500
+++ ieee1394/eth1394.c	2005-01-31 15:14:23.000000000 -0500
@@ -168,7 +168,7 @@ MODULE_LICENSE("GPL");
  * consume in the event that some partial datagrams are never completed.
  */
 static int max_partial_datagrams = 25;
-module_param(max_partial_datagrams, int,  S_IRUGO | S_IWUSR);
+module_param(max_partial_datagrams, int, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(max_partial_datagrams,
 		 "Maximum number of partially received fragmented datagrams "
 		 "(default = 25).");
@@ -303,7 +303,6 @@ static inline void purge_partial_datagra
 	kfree(pd);
 }
 
-
 /******************************************
  * 1394 bus activity functions
  ******************************************/
@@ -1779,7 +1778,7 @@ static void ether1394_get_drvinfo(struct
 static struct ethtool_ops ethtool_ops = {
 	.get_drvinfo = ether1394_get_drvinfo
 };
-	
+
 static int __init ether1394_init_module (void)
 {
 	packet_task_cache = kmem_cache_create("packet_task", sizeof(struct packet_task),
Index: ieee1394/ohci1394.c
===================================================================
--- ieee1394.orig/ohci1394.c	2005-01-28 19:02:18.000000000 -0500
+++ ieee1394/ohci1394.c	2005-01-31 15:15:46.000000000 -0500
@@ -2946,7 +2946,8 @@ alloc_dma_rcv_ctx(struct ti_ohci *ohci, 
 	memset(d->buf_cpu, 0, d->num_desc * sizeof(quadlet_t*));
 	memset(d->buf_bus, 0, d->num_desc * sizeof(dma_addr_t));
 
-	d->prg_cpu = kmalloc(d->num_desc * sizeof(struct dma_cmd*), GFP_ATOMIC);
+	d->prg_cpu = kmalloc(d->num_desc * sizeof(struct dma_cmd*),
+				GFP_ATOMIC);
 	d->prg_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_ATOMIC);
 
 	if (d->prg_cpu == NULL || d->prg_bus == NULL) {



