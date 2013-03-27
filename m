From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2] firewire: Enable physical DMA above 4GB
Date: Wed, 27 Mar 2013 06:53:08 -0400
Message-Id: <1364381588-5801-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1364307734-27709-1-git-send-email-peter@hurleysoftware.com>
References: <1364307734-27709-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Quadlet reads to memory above 4GB is painfully slow when serviced
by the AR DMA context. In addition, the CPU(s) may be locked-up,
preventing any transfer at all.

Write the PhyUpperBound register with the end-of-memory value. If
end-of-memory is beyond 128TB (0x0000800000000000) clamp to that value.
Separate phys DMA from AR DMA at this same fixed boundary,

Cc: Clemens Ladisch <clemens@ladisch.de>
Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-transaction.c | 8 +++++---
 drivers/firewire/ohci.c             | 6 +++++-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index 28a94c7..6ed07ab 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -522,12 +522,14 @@ static struct fw_address_handler *lookup_enclosing_address_handler(
 static DEFINE_SPINLOCK(address_handler_list_lock);
 static LIST_HEAD(address_handler_list);
 
+#define MAX_PHYS_ADDR 0x800000000000ULL
+
 const struct fw_address_region fw_high_memory_region =
-	{ .start = 0x000100000000ULL, .end = 0xffffe0000000ULL,  };
+	{ .start = MAX_PHYS_ADDR, .end = 0xffffe0000000ULL,  };
 EXPORT_SYMBOL(fw_high_memory_region);
 
 static const struct fw_address_region low_memory_region =
-	{ .start = 0x000000000000ULL, .end = 0x000100000000ULL,  };
+	{ .start = 0x000000000000ULL, .end = MAX_PHYS_ADDR,  };
 
 #if 0
 const struct fw_address_region fw_private_region =
@@ -1217,7 +1219,7 @@ static void handle_low_memory(struct fw_card *card, struct fw_request *request,
 }
 
 static struct fw_address_handler low_memory = {
-	.length			= 0x000100000000ULL,
+	.length			= MAX_PHYS_ADDR,
 	.address_callback	= handle_low_memory,
 };
 
diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 044ace3..f48c1f3 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2249,6 +2249,7 @@ static int ohci_enable(struct fw_card *card,
 	struct pci_dev *dev = to_pci_dev(card->device);
 	u32 lps, version, irqs;
 	int i, ret;
+	u32 phys_upper;
 
 	if (software_reset(ohci)) {
 		dev_err(card->device, "failed to reset ohci card\n");
@@ -2323,7 +2324,10 @@ static int ohci_enable(struct fw_card *card,
 	reg_write(ohci, OHCI1394_FairnessControl, 0);
 	card->priority_budget_implemented = ohci->pri_req_max != 0;
 
-	reg_write(ohci, OHCI1394_PhyUpperBound, 0x00010000);
+	phys_upper = min(fw_high_memory_region.start >> 16,
+			 (dma_get_required_mask(card->device) >> 16) + 1);
+	reg_write(ohci, OHCI1394_PhyUpperBound, max(phys_upper, 0x00010000U));
+
 	reg_write(ohci, OHCI1394_IntEventClear, ~0);
 	reg_write(ohci, OHCI1394_IntMaskClear, ~0);
 
-- 
1.8.1.2




