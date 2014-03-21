From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH] firewire: core: Wait for bus reset completion on card removal
Date: Thu, 20 Mar 2014 22:49:13 -0400
Message-Id: <1395370153-6073-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

On card removal, a bus reset is initiated but then the dummy driver
is immediately swapped in. Thus, if br_work hasn't already run,
the bus reset will never actually occur.

Wait for br_work to complete before dummy driver swap-in.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-card.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index 928921d..e59814a 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -730,6 +730,7 @@ void fw_core_remove_card(struct fw_card *card)
 	card->driver->update_phy_reg(card, 4,
 				     PHY_LINK_ACTIVE | PHY_CONTENDER, 0);
 	fw_schedule_bus_reset(card, false, true);
+	flush_delayed_work(&card->br_work);
 
 	mutex_lock(&card_mutex);
 	list_del_init(&card->link);
-- 
1.8.1.2




