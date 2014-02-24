From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 1/5] firewire: core: Document for_each_fw_node() and
	update_tree()
Date: Mon, 24 Feb 2014 16:41:51 -0500
Message-Id: <1393278115-4269-2-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

The algorithm used by for_each_fw_node() and update_tree() to
visit the nodes of the topology tree has subtle and undocumented
requirements and side-effects; document them.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-topology.c | 49 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 46 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 34a17a1..7571d36 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -318,6 +318,35 @@ static struct fw_node *build_tree(struct fw_card *card,
 	return local_node;
 }
 
+/**
+ * for_each_fw_node() - visit each fw_node in the topology
+ * @card		fw_card for given topology
+ * @root		node to begin visit at
+ * @callback		function to invoke for each node
+ *
+ * Invokes @callback for each node in the topology, starting with
+ * the given node @root.  @root need not be the root node; commonly
+ * the start node is the local node.
+ *
+ * @callback is called with @card, the current visited @node, and
+ * the node to which @node is connected, @parent (confusingly named
+ * since @parent is only the 'parent' node when local_node == root_node).
+ *
+ * Before calling, the caller must increment card->color while
+ * holding card->lock and must continue to hold card->lock until
+ * complete with that topology.
+ *
+ * The topology is visited breadth-first; each node connected to
+ * @root is visited, then each node connected to those nodes are
+ * visited, and so on. The incremented color is an intrusive
+ * marker to indicate which nodes have been visited (to avoid
+ * infinite cycles).
+ *
+ * The list of nodes to visit is built intrusively using each
+ * node's 'link' field; thus multiple concurrent topology visits
+ * are not possible (which is enforced by holding the card->lock).
+ */
+
 typedef void (*fw_node_callback_t)(struct fw_card * card,
 				   struct fw_node * node,
 				   struct fw_node * parent);
@@ -414,10 +443,24 @@ static void move_tree(struct fw_node *node0, struct fw_node *node1, int port)
 	}
 }
 
-/*
- * Compare the old topology tree for card with the new one specified by root.
+/**
+ * update_tree() - compare the old and new topology
+ * @card		fw_card for given topology
+ * @root		local node for @card
+ *
+ * Compare the old topology tree for @card, starting at the local
+ * node, with the new topology beginning at the new local node, @root.
  * Queue the nodes and mark them as either found, lost or updated.
- * Update the nodes in the card topology tree as we go.
+ * The nodes in the old topology tree are updated in-place, while
+ * nodes in the new topology are discarded.
+ *
+ * The new topology must be the immediate successor of the old
+ * topology; otherwise swapping a connected node may be overlooked.
+ *
+ * As with for_each_fw_node(), the caller must increment card->color
+ * while holding card->lock and continue to hold card->lock until
+ * update_tree() returns. And like for_each_fw_node(), the list of
+ * nodes to visit is built intrusively using each node's 'link' field.
  */
 static void update_tree(struct fw_card *card, struct fw_node *root)
 {
-- 
1.8.1.2




