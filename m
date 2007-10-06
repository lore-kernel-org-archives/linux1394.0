From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 2/7] firewire: in-code doc updates.
Date: Sat, 06 Oct 2007 22:23:31 +0200
Message-ID: <20071006202331.29219.30250.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

Signed-off-by: Yann Dirson <ydirson@altern.org>
---

 drivers/firewire/fw-topology.c |    6 ++++--
 1 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-topology.c b/drivers/firewire/fw-topology.c
index 72565c5..a348aa5 100644
--- a/drivers/firewire/fw-topology.c
+++ b/drivers/firewire/fw-topology.c
@@ -162,7 +162,7 @@ static void update_hop_count(struct fw_node *node)
  * This function builds the tree representation of the topology given
  * by the self IDs from the latest bus reset.  During the construction
  * of the tree, the function checks that the self IDs are valid and
- * internally consistent.  On succcess this funtions returns the
+ * internally consistent.  On succcess this function returns the
  * fw_node corresponding to the local card otherwise NULL.
  */
 static struct fw_node *build_tree(struct fw_card *card,
@@ -211,7 +211,9 @@ static struct fw_node *build_tree(struct fw_card *card,
 		 */
 		for (i = 0, h = &stack; i < child_port_count; i++)
 			h = h->prev;
-		child = fw_node(h);
+		child = fw_node(h);	/* Meaningless when stack is empty,
+					 * but not a problem since there can
+					 * be no child in that case. */
 
 		node = fw_node_create(q, port_count, card->color);
 		if (node == NULL) {


