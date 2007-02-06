From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 6/11] Schedule topology work before calling driver update
	functions.
Date: Tue,  6 Feb 2007 14:49:35 -0500
Message-Id: <1170791386670-git-send-email-krh@redhat.com>
In-Reply-To: <1170791386371-git-send-email-krh@redhat.com>
References: <1170791380180-git-send-email-krh@redhat.com>
	<11707913851258-git-send-email-krh@redhat.com>
	<11707913862039-git-send-email-krh@redhat.com>
	<11707913862619-git-send-email-krh@redhat.com>
	<1170791386371-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

This prevents superfluous bus traffic as fw-sbp2 logs in only to
get kicked off the device by another bus reset as the driver core
does bus management.  Scheduling it this way lets the driver core
finish bus management before higher level drivers get the update
callback.

Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-topology.c |    3 +--
 1 files changed, 1 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-topology.c b/drivers/firewire/fw-topology.c
index 27c6cb9..36c9be7 100644
--- a/drivers/firewire/fw-topology.c
+++ b/drivers/firewire/fw-topology.c
@@ -483,6 +483,7 @@ fw_core_handle_bus_reset(struct fw_card *card,
 	card->generation = generation;
 	memcpy(card->self_ids, self_ids, self_id_count * 4);
 	card->reset_jiffies = jiffies;
+	schedule_delayed_work(&card->work, 0);
 
 	local_node = build_tree(card);
 
@@ -498,8 +499,6 @@ fw_core_handle_bus_reset(struct fw_card *card,
 		update_tree(card, local_node);
 	}
 
-	schedule_delayed_work(&card->work, 0);
-
 	spin_unlock_irqrestore(&card->lock, flags);
 }
 EXPORT_SYMBOL(fw_core_handle_bus_reset);
-- 
1.4.4.2




