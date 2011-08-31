From: ming.lei@canonical.com
Subject: [PATCH] fireware: ohci: add no msi quirk for o2micro controller
Date: Wed, 31 Aug 2011 10:45:46 +0800
Message-Id: <1314758746-5254-1-git-send-email-ming.lei@canonical.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sourceforge.net

From: Ming Lei <ming.lei@canonical.com>

This patch fixes the bug reported in the link below:

	https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719

Signed-off-by: Ming Lei <ming.lei@canonical.com>
---
 drivers/firewire/ohci.c |    2 ++
 1 files changed, 2 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 57cd3a4..2ac8351 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -301,6 +301,8 @@ static const struct {
 
 	{PCI_VENDOR_ID_VIA, PCI_ANY_ID, PCI_ANY_ID,
 		QUIRK_CYCLE_TIMER | QUIRK_NO_MSI},
+	{PCI_VENDOR_ID_O2, PCI_ANY_ID, PCI_ANY_ID,
+		QUIRK_NO_MSI},
 };
 
 /* This overrides anything that was found in ohci_quirks[]. */
-- 
1.7.4.1




