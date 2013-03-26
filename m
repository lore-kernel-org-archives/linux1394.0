From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 3/3] firewire: WARN() for PHY regs read/write failures
Date: Tue, 26 Mar 2013 11:54:08 -0400
Message-Id: <1364313248-3701-3-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
References: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The stack trace provided with WARN() is an invaluable tool in
determining the basis and cause of PHY regs read/write failures.

Use the printk format version to provide diagnostic information.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 6001bbe..7734f50 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -57,6 +57,9 @@
 #define ohci_info(ohci, f, args...)	dev_info(ohci->card.device, f, ##args)
 #define ohci_notice(ohci, f, args...)	dev_notice(ohci->card.device, f, ##args)
 #define ohci_err(ohci, f, args...)	dev_err(ohci->card.device, f, ##args)
+#define ohci_WARN(ohci, cond, f, args...)				       \
+		WARN(cond, "%s %s:" f, dev_driver_string(ohci->card.device),   \
+		     dev_name(ohci->card.device), ##args)
 
 
 #define DESCRIPTOR_OUTPUT_MORE		0
@@ -558,7 +561,7 @@ static int read_phy_reg(struct fw_ohci *ohci, int addr)
 		if (i >= 3)
 			msleep(1);
 	}
-	ohci_err(ohci, "failed to read phy reg\n");
+	ohci_WARN(ohci, 1, "failed to read phy reg %d\n", addr);
 
 	return -EBUSY;
 }
@@ -580,7 +583,7 @@ static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
 		if (i >= 3)
 			msleep(1);
 	}
-	ohci_err(ohci, "failed to write phy reg\n");
+	ohci_WARN(ohci, 1, "failed to write phy reg %d, val %u\n", addr, val);
 
 	return -EBUSY;
 }
-- 
1.8.1.2




