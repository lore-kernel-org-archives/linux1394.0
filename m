Date: Thu, 25 Jan 2007 01:52:17 -0500
From: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@redhat.com>
Subject: [PATCH 13/13] Fix off-by-one typo in fw_send_phy_config().
Message-ID: <20070125065217.GM2840@dinky.bitplanet.net>
Mime-Version: 1.0
Sender: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@dinky.bitplanet.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Signed-off-by: Kristian Høgsberg <krh@redhat.com>
---
 drivers/firewire/fw-transaction.c |    8 ++++----
 drivers/firewire/fw-transaction.h |    2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/firewire/fw-transaction.c b/drivers/firewire/fw-transaction.c
index f630486..1ebb3e7 100644
--- a/drivers/firewire/fw-transaction.c
+++ b/drivers/firewire/fw-transaction.c
@@ -275,14 +275,14 @@ static void send_phy_packet(struct fw_card *card, u32 data, int generation)
 }
 
 void fw_send_phy_config(struct fw_card *card,
-			int node_id, int generation, int gap_count)
+			int phy_id, int generation, int gap_count)
 {
 	u32 q;
 
 	q = phy_identifier(PHY_PACKET_CONFIG);
-	if (node_id > 0)
-		q |= phy_config_root_id(node_id);
-	if (gap_count > 0)
+	if (phy_id >= 0)
+		q |= phy_config_root_id(phy_id);
+	if (gap_count >= 0)
 		q |= phy_config_gap_count(gap_count);
 
 	send_phy_packet(card, q, generation);
diff --git a/drivers/firewire/fw-transaction.h b/drivers/firewire/fw-transaction.h
index 901ff53..4cc0d98 100644
--- a/drivers/firewire/fw-transaction.h
+++ b/drivers/firewire/fw-transaction.h
@@ -423,7 +423,7 @@ fw_send_request(struct fw_card *card, struct fw_transaction *t,
 void fw_flush_transactions(struct fw_card *card);
 
 void fw_send_phy_config(struct fw_card *card,
-			int node_id, int generation, int gap_count);
+			int phy_id, int generation, int gap_count);
 
 /* Called by the topology code to inform the device code of node
  * activity; found, lost, or updated nodes */
-- 
1.4.4.2



