Date: Sun, 7 Oct 2007 02:21:29 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] firewire: in-code doc updates.
In-Reply-To: <47081856.3000307@s5r6.in-berlin.de>
Message-ID: <tkrat.6966b0e0fb02b4d3@s5r6.in-berlin.de>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202331.29219.30250.stgit@gandelf.nowhere.earth>
	<47080FF4.5010901@s5r6.in-berlin.de>
	<20071006230249.GU26436@nan92-1-81-57-214-146.fbx.proxad.net>
	<47081856.3000307@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

From: Yann Dirson <ydirson@altern.org>

Signed-off-by: Yann Dirson <ydirson@altern.org>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de> (update)
---
 drivers/firewire/fw-topology.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

Index: linux/drivers/firewire/fw-topology.c
===================================================================
--- linux.orig/drivers/firewire/fw-topology.c
+++ linux/drivers/firewire/fw-topology.c
@@ -166,7 +166,7 @@ static inline struct fw_node *fw_node(st
  * This function builds the tree representation of the topology given
  * by the self IDs from the latest bus reset.  During the construction
  * of the tree, the function checks that the self IDs are valid and
- * internally consistent.  On succcess this funtions returns the
+ * internally consistent.  On succcess this function returns the
  * fw_node corresponding to the local card otherwise NULL.
  */
 static struct fw_node *build_tree(struct fw_card *card,
@@ -215,6 +215,10 @@ static struct fw_node *build_tree(struct
 		 */
 		for (i = 0, h = &stack; i < child_port_count; i++)
 			h = h->prev;
+		/*
+		 * When the stack is empty, this yields an invalid value,
+		 * but that pointer will never be dereferenced.
+		 */
 		child = fw_node(h);
 
 		node = fw_node_create(q, port_count, card->color);

-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/


