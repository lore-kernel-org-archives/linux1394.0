From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2 3/3] firewire: dump_stack() for PHY regs read/write failures
Date: Wed, 27 Mar 2013 06:57:40 -0400
Message-Id: <1364381860-5955-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <20130326211456.269dc75d@stein>
References: <20130326211456.269dc75d@stein>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

A stack trace is an invaluable tool in determining the basis
and cause of PHY regs read/write failures.

Include PHY reg addr (and value for writes) in the diagnostic.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 2ff5270..6671c55 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -558,8 +558,8 @@ static int read_phy_reg(struct fw_ohci *ohci, int addr)
 		if (i >= 3)
 			msleep(1);
 	}
-	ohci_err(ohci, "failed to read phy reg\n");
-
+	ohci_err(ohci, "failed to read phy reg %d\n", addr);
+	dump_stack();
 	return -EBUSY;
 }
 
@@ -580,8 +580,8 @@ static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
 		if (i >= 3)
 			msleep(1);
 	}
-	ohci_err(ohci, "failed to write phy reg\n");
-
+	ohci_err(ohci, "failed to write phy reg %d, val %u\n", addr, val);
+	dump_stack();
 	return -EBUSY;
 }
 
-- 
1.8.1.2




