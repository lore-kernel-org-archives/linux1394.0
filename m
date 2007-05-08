From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 04/10] Convert card_rwsem to a regular mutex.
Date: Mon,  7 May 2007 20:33:33 -0400
Message-Id: <11785844253359-git-send-email-krh@redhat.com>
In-Reply-To: <11785844252147-git-send-email-krh@redhat.com>
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Signed-off-by: Kristian Hoegsberg <krh@redhat.com>
---
 drivers/firewire/fw-card.c |   20 ++++++++++----------
 1 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/firewire/fw-card.c b/drivers/firewire/fw-card.c
index b2aa855..3322d61 100644
--- a/drivers/firewire/fw-card.c
+++ b/drivers/firewire/fw-card.c
@@ -19,7 +19,7 @@
 #include <linux/module.h>
 #include <linux/errno.h>
 #include <linux/device.h>
-#include <linux/rwsem.h>
+#include <linux/mutex.h>
 #include <linux/crc-itu-t.h>
 #include "fw-transaction.h"
 #include "fw-topology.h"
@@ -38,7 +38,7 @@ int fw_compute_block_crc(u32 *block)
 	return length;
 }
 
-static DECLARE_RWSEM(card_rwsem);
+static DEFINE_MUTEX(card_mutex);
 static LIST_HEAD(card_list);
 
 static LIST_HEAD(descriptor_list);
@@ -154,7 +154,7 @@ fw_core_add_descriptor (struct fw_descriptor *desc)
 	if (i != desc->length)
 		return -EINVAL;
 
-	down_write(&card_rwsem);
+	mutex_lock(&card_mutex);
 
 	list_add_tail (&desc->link, &descriptor_list);
 	descriptor_count++;
@@ -162,7 +162,7 @@ fw_core_add_descriptor (struct fw_descriptor *desc)
 		descriptor_count++;
 	update_config_roms();
 
-	up_write(&card_rwsem);
+	mutex_unlock(&card_mutex);
 
 	return 0;
 }
@@ -171,7 +171,7 @@ EXPORT_SYMBOL(fw_core_add_descriptor);
 void
 fw_core_remove_descriptor (struct fw_descriptor *desc)
 {
-	down_write(&card_rwsem);
+	mutex_lock(&card_mutex);
 
 	list_del(&desc->link);
 	descriptor_count--;
@@ -179,7 +179,7 @@ fw_core_remove_descriptor (struct fw_descriptor *desc)
 		descriptor_count--;
 	update_config_roms();
 
-	up_write(&card_rwsem);
+	mutex_unlock(&card_mutex);
 }
 EXPORT_SYMBOL(fw_core_remove_descriptor);
 
@@ -418,10 +418,10 @@ fw_card_add(struct fw_card *card,
 	 */
 	fw_card_get(card);
 
-	down_write(&card_rwsem);
+	mutex_lock(&card_mutex);
 	config_rom = generate_config_rom (card, &length);
 	list_add_tail(&card->link, &card_list);
-	up_write(&card_rwsem);
+	mutex_unlock(&card_mutex);
 
 	return card->driver->enable(card, config_rom, length);
 }
@@ -505,9 +505,9 @@ fw_core_remove_card(struct fw_card *card)
 				     PHY_LINK_ACTIVE | PHY_CONTENDER, 0);
 	fw_core_initiate_bus_reset(card, 1);
 
-	down_write(&card_rwsem);
+	mutex_lock(&card_mutex);
 	list_del(&card->link);
-	up_write(&card_rwsem);
+	mutex_unlock(&card_mutex);
 
 	/* Set up the dummy driver. */
 	card->driver = &dummy_driver;
-- 
1.5.0.6




