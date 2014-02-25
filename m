From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2 1/3] firewire: ohci: Refactor software reset
Date: Tue, 25 Feb 2014 09:57:42 -0500
Message-Id: <1393340264-5537-2-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Prepare for interrupts-disabled reset and LPS enable;
add software_reset_enable() specifically for ohci probe/resume path.
For no-response register read, emit diagnostic and return -ENODEV
to ohci_probe().

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 7afe3df..b122a78 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2194,6 +2194,32 @@ static int software_reset(struct fw_ohci *ohci)
 	return -EBUSY;
 }
 
+static int software_reset_enable(struct fw_ohci *ohci)
+{
+	u32 val;
+	int i;
+
+	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_softReset);
+	for (i = 0; i < 500; i--) {
+		val = reg_read(ohci, OHCI1394_HCControlSet);
+		if (!~val)
+			goto no_dev;
+
+		if (!(val & OHCI1394_HCControl_softReset))
+			return 0;
+
+		msleep(1);
+	}
+
+	/* reset never completed */
+	ohci_err(ohci, "failed to reset ohci card\n");
+	return -EBUSY;
+
+no_dev:
+	ohci_err(ohci, "no ohci card\n");
+	return -ENODEV; /* Card was ejected. */
+}
+
 static void copy_config_rom(__be32 *dest, const __be32 *src, size_t length)
 {
 	size_t size = length * 4;
@@ -2288,10 +2314,9 @@ static int ohci_enable(struct fw_card *card,
 	u32 lps, version, irqs;
 	int i, ret;
 
-	if (software_reset(ohci)) {
-		ohci_err(ohci, "failed to reset ohci card\n");
-		return -EBUSY;
-	}
+	ret = software_reset_enable(ohci);
+	if (ret)
+		return ret;
 
 	/*
 	 * Now enable LPS, which we need in order to start accessing
-- 
1.8.1.2




