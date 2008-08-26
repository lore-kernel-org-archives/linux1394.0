Date: Wed, 27 Aug 2008 01:23:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/2] ieee1394: add hpsb_node_read() and hpsb_node_lock()
In-Reply-To: <tkrat.fb0fc14c5769e2f5@s5r6.in-berlin.de>
Message-ID: <tkrat.64a1712287b43263@s5r6.in-berlin.de>
References: <tkrat.fb0fc14c5769e2f5@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

These will be used by the firedtv driver.  Like hpsb_node_write() they
are much better APIs for high-level drivers than hpsb_write() and its
siblings --- easier to use correctly and also terser.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

It's customary to also submit the code which uses new symbols together
with the addition of the symbols.  I will do so when I post a updated
version of firedtv for general review.  I.e. this will be part of the
firedtv patchqueue or be folded into the firedtv patch.

 drivers/ieee1394/ieee1394_core.c |    2 ++
 drivers/ieee1394/nodemgr.c       |   27 +++++++++++++++++++++------
 drivers/ieee1394/nodemgr.h       |    6 ++++--
 3 files changed, 27 insertions(+), 8 deletions(-)

Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c
+++ linux/drivers/ieee1394/ieee1394_core.c
@@ -1332,7 +1332,9 @@ EXPORT_SYMBOL(hpsb_set_hostinfo);
 
 /** nodemgr.c **/
 EXPORT_SYMBOL(hpsb_node_fill_packet);
+EXPORT_SYMBOL(hpsb_node_read);
 EXPORT_SYMBOL(hpsb_node_write);
+EXPORT_SYMBOL(hpsb_node_lock);
 EXPORT_SYMBOL(__hpsb_register_protocol);
 EXPORT_SYMBOL(hpsb_unregister_protocol);
 
Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c
+++ linux/drivers/ieee1394/nodemgr.c
@@ -1528,8 +1528,7 @@ static void nodemgr_irm_write_bc(struct 
 	bc_local = cpu_to_be32(ne->host->csr.broadcast_channel);
 
 	/* Check if the register is implemented and 1394a compliant. */
-	error = hpsb_read(ne->host, ne->nodeid, generation, bc_addr, &bc_remote,
-			  sizeof(bc_remote));
+	error = hpsb_node_read(ne, bc_addr, &bc_remote, sizeof(bc_remote));
 	if (!error && bc_remote & cpu_to_be32(0x80000000) &&
 	    bc_remote != bc_local)
 		hpsb_node_write(ne, bc_addr, &bc_local, sizeof(bc_local));
@@ -1874,14 +1873,30 @@ void hpsb_node_fill_packet(struct node_e
 	packet->node_id = ne->nodeid;
 }
 
-int hpsb_node_write(struct node_entry *ne, u64 addr,
-		    quadlet_t *buffer, size_t length)
+int hpsb_node_read(struct node_entry *ne, u64 addr, quadlet_t *buf, size_t len)
 {
 	unsigned int generation = ne->generation;
 
 	smp_rmb();
-	return hpsb_write(ne->host, ne->nodeid, generation,
-			  addr, buffer, length);
+	return hpsb_read(ne->host, ne->nodeid, generation, addr, buf, len);
+}
+
+int hpsb_node_write(struct node_entry *ne, u64 addr, quadlet_t *buf, size_t len)
+{
+	unsigned int generation = ne->generation;
+
+	smp_rmb();
+	return hpsb_write(ne->host, ne->nodeid, generation, addr, buf, len);
+}
+
+int hpsb_node_lock(struct node_entry *ne, u64 addr, int extcode,
+		   quadlet_t *data, quadlet_t arg)
+{
+	unsigned int generation = ne->generation;
+
+	smp_rmb();
+	return hpsb_lock(ne->host, ne->nodeid, generation, addr, extcode,
+			 data, arg);
 }
 
 static void nodemgr_add_host(struct hpsb_host *host)
Index: linux/drivers/ieee1394/nodemgr.h
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.h
+++ linux/drivers/ieee1394/nodemgr.h
@@ -155,8 +155,10 @@ static inline int hpsb_node_entry_valid(
 	return ne->generation == get_hpsb_generation(ne->host);
 }
 void hpsb_node_fill_packet(struct node_entry *ne, struct hpsb_packet *packet);
-int hpsb_node_write(struct node_entry *ne, u64 addr,
-		    quadlet_t *buffer, size_t length);
+int hpsb_node_read(struct node_entry *ne, u64 addr, quadlet_t *buf, size_t len);
+int hpsb_node_write(struct node_entry *ne, u64 addr, quadlet_t *buf, size_t len);
+int hpsb_node_lock(struct node_entry *ne, u64 addr, int extcode,
+		   quadlet_t *data, quadlet_t arg);
 int nodemgr_for_each_host(void *data, int (*cb)(struct hpsb_host *, void *));
 
 int init_ieee1394_nodemgr(void);

-- 
Stefan Richter
-=====-==--- =--- ==-==
http://arcgraph.de/sr/




