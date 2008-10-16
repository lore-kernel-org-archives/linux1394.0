Date: Thu, 16 Oct 2008 18:00:15 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] fix struct fw_node memory leak
Message-ID: <20081016220015.GB3369@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 fw-topology.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)


This patch has been lightly tested, but I haven't gotten a good stress
test going on it yet.  It's survived a couple of thousand bus resets,
but the expect script in my topology-tree-change test keeps hanging.

--

With the bus_resets patch applied, it is easy to see this memory leak
by repeatedly resetting the firewire bus while running slabtop in
another window.  Just watch kmalloc-32 grow and grow...

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- linux-for-next/drivers/firewire/fw-topology.c	2008-10-07 13:43:46.000000000 -0400
+++ node-leak/drivers/firewire/fw-topology.c	2008-10-16 15:59:18.000000000 -0400
@@ -413,7 +413,7 @@ static void
 update_tree(struct fw_card *card, struct fw_node *root)
 {
 	struct list_head list0, list1;
-	struct fw_node *node0, *node1;
+	struct fw_node *node0, *node1, *next1;
 	int i, event;
 
 	INIT_LIST_HEAD(&list0);
@@ -485,7 +485,9 @@ update_tree(struct fw_card *card, struct
 		}
 
 		node0 = fw_node(node0->link.next);
-		node1 = fw_node(node1->link.next);
+		next1 = fw_node(node1->link.next);
+		fw_node_put(node1);
+		node1 = next1;
 	}
 }
 



