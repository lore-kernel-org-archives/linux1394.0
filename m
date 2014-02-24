From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 5/5] firewire: core: Remove alloc/OOM message
Date: Mon, 24 Feb 2014 16:41:55 -0500
Message-Id: <1393278115-4269-6-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

The out-of-memory message in build_tree() is redundant with
mm log messages.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-topology.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 391acda..0b47d8e 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -233,10 +233,8 @@ static struct fw_node *build_tree(struct fw_card *card,
 		child = fw_node(h);
 
 		node = fw_node_create(q, port_count, card->color);
-		if (node == NULL) {
-			fw_err(card, "out of memory while building topology\n");
+		if (node == NULL)
 			return NULL;
-		}
 
 		if (phy_id == (card->node_id & 0x3f))
 			local_node = node;
-- 
1.8.1.2




