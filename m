Message-Id: <200512041040.jB4Aei7B018350@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: remove nonexistent functions from nodemgr.h
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  4 02:41:03 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ieee1394: remove nonexistent functions from nodemgr.h

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

---
 nodemgr.h |   18 ------------------
 1 files changed, 18 deletions(-)

--- linux-2.6.14.3/drivers/ieee1394-11/nodemgr.h	2005-11-24 23:10:21.000000000 +0100
+++ linux-2.6.14.3/drivers/ieee1394/nodemgr.h	2005-12-04 11:33:42.000000000 +0100
@@ -151,24 +151,6 @@ static inline int hpsb_node_entry_valid(
 }
 
 /*
- * Returns a node entry (which has its reference count incremented) or NULL if
- * the GUID in question is not known.  Getting a valid entry does not mean that
- * the node with this GUID is currently accessible (might be powered down).
- */
-struct node_entry *hpsb_guid_get_entry(u64 guid);
-
-/* Same as above, but use the nodeid to get an node entry. This is not
- * fool-proof by itself, since the nodeid can change.  */
-struct node_entry *hpsb_nodeid_get_entry(struct hpsb_host *host, nodeid_t nodeid);
-
-/*
- * If the entry refers to a local host, this function will return the pointer
- * to the hpsb_host structure.  It will return NULL otherwise.  Once you have
- * established it is a local host, you can use that knowledge from then on (the
- * GUID won't wander to an external node).  */
-struct hpsb_host *hpsb_get_host_by_ne(struct node_entry *ne);
-
-/*
  * This will fill in the given, pre-initialised hpsb_packet with the current
  * information from the node entry (host, node ID, generation number).  It will
  * return false if the node owning the GUID is not accessible (and not modify the





