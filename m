From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 1/7] firewire: hack to prevent attempts to use a NULL irm_node.
Date: Sat, 06 Oct 2007 22:23:26 +0200
Message-ID: <20071006202325.29219.47690.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

In the end we should probably allow a bus not to have any
isochronous support, but this kludge is still better than
dereferencing a NULL pointer on every occasion.

Signed-off-by: Yann Dirson <ydirson@altern.org>
---

 drivers/firewire/fw-topology.c |    7 ++++++-
 1 files changed, 6 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-topology.c b/drivers/firewire/fw-topology.c
index 39e5cd1..72565c5 100644
--- a/drivers/firewire/fw-topology.c
+++ b/drivers/firewire/fw-topology.c
@@ -293,7 +293,12 @@ static struct fw_node *build_tree(struct fw_card *card,
 	}
 
 	card->root_node = node;
-	card->irm_node = irm_node;
+	if (irm_node)
+		card->irm_node = irm_node;
+	else {
+		fw_error ("no IRM - faking irm_node to root (0x%04x).\n", node->node_id);
+		card->irm_node = node;
+	}
 	card->gap_count = gap_count;
 	card->beta_repeaters_present = beta_repeaters_present;
 


