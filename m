From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH v2 1/2] firewire: core: use designated initializer for dummy
 driver on card removal
Date: Sun, 18 Oct 2026 22:29:54 +0900
Message-ID: <20261018132955.391090-2-o-takashi@sakamocchi.jp>
In-Reply-To: <20261018132955.391090-1-o-takashi@sakamocchi.jp>
References: <20261018132955.391090-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

The dummy driver used during card removal contains mutable variables.
Use a designated initializer instead of a static constant assignment.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/core-card.c | 44 ++++++++++++++++++------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index a43fc3a278f2..83be100a1f4b 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -763,23 +763,6 @@ static int dummy_flush_iso_completions(struct fw_iso_context *ctx)
 	return -ENODEV;
 }
 
-static const struct fw_card_driver dummy_driver_template = {
-	.read_phy_reg		= dummy_read_phy_reg,
-	.update_phy_reg		= dummy_update_phy_reg,
-	.send_request		= dummy_send_request,
-	.send_response		= dummy_send_response,
-	.cancel_packet		= dummy_cancel_packet,
-	.enable_phys_dma	= dummy_enable_phys_dma,
-	.read_csr		= dummy_read_csr,
-	.write_csr		= dummy_write_csr,
-	.allocate_iso_context	= dummy_allocate_iso_context,
-	.start_iso		= dummy_start_iso,
-	.set_iso_channels	= dummy_set_iso_channels,
-	.queue_iso		= dummy_queue_iso,
-	.flush_queue_iso	= dummy_flush_queue_iso,
-	.flush_iso_completions	= dummy_flush_iso_completions,
-};
-
 void fw_card_release(struct kref *kref)
 {
 	struct fw_card *card = container_of(kref, struct fw_card, kref);
@@ -790,7 +773,28 @@ EXPORT_SYMBOL_GPL(fw_card_release);
 
 void fw_core_remove_card(struct fw_card *card)
 {
-	struct fw_card_driver dummy_driver = dummy_driver_template;
+	// Switch off most of the card driver interface.
+	const struct fw_card_driver dummy_driver = {
+		.enable			= NULL,
+		.disable		= card->driver->disable,
+		.read_phy_reg		= dummy_read_phy_reg,
+		.update_phy_reg		= dummy_update_phy_reg,
+		.set_config_rom		= NULL,
+		.send_request		= dummy_send_request,
+		.send_response		= dummy_send_response,
+		.cancel_packet		= dummy_cancel_packet,
+		.enable_phys_dma	= dummy_enable_phys_dma,
+		.read_csr		= dummy_read_csr,
+		.write_csr		= dummy_write_csr,
+		.allocate_iso_context	= dummy_allocate_iso_context,
+		.free_iso_context	= card->driver->free_iso_context,
+		.start_iso		= dummy_start_iso,
+		.set_iso_channels	= dummy_set_iso_channels,
+		.queue_iso		= dummy_queue_iso,
+		.flush_queue_iso	= dummy_flush_queue_iso,
+		.flush_iso_completions	= dummy_flush_iso_completions,
+		.stop_iso		= card->driver->stop_iso,
+	};
 
 	might_sleep();
 
@@ -801,10 +805,6 @@ void fw_core_remove_card(struct fw_card *card)
 	scoped_guard(mutex, &card_mutex)
 		list_del_init(&card->link);
 
-	/* Switch off most of the card driver interface. */
-	dummy_driver.free_iso_context	= card->driver->free_iso_context;
-	dummy_driver.stop_iso		= card->driver->stop_iso;
-	dummy_driver.disable		= card->driver->disable;
 	// Ensure the entire contents of the driver are visible to other CPUs.
 	smp_store_release(&card->driver, &dummy_driver);
 
-- 
2.53.0




