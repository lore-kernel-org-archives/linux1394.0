From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2 2/3] firewire: ohci: Refactor LPS enable
Date: Tue, 25 Feb 2014 09:57:43 -0500
Message-Id: <1393340264-5537-3-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Prepare for interrupts-disabled reset and LPS enable; refactor
LPS enable and wait into enable_lps() and wait_for_lps(), and
incorporate into software_reset_enable(). Functionally equivalent.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 91 ++++++++++++++++++++++++++++---------------------
 1 file changed, 53 insertions(+), 38 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index b122a78..380c6ba 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2194,6 +2194,53 @@ static int software_reset(struct fw_ohci *ohci)
 	return -EBUSY;
 }
 
+static void enable_lps(struct fw_ohci *ohci)
+{
+	/*
+	 * Now enable LPS, which we need in order to start accessing
+	 * most of the registers.  In fact, on some cards (ALI M5251),
+	 * accessing registers in the SClk domain without LPS enabled
+	 * will lock up the machine.
+	 */
+	reg_write(ohci, OHCI1394_HCControlSet,
+		  OHCI1394_HCControl_LPS |
+		  OHCI1394_HCControl_postedWriteEnable);
+	flush_writes(ohci);
+}
+
+static int wait_for_lps(struct fw_ohci *ohci)
+{
+	u32 lps;
+	int i;
+
+	/*
+	 * Wait 50msec to make sure we have full link enabled. However,
+	 * with some cards (well, at least a JMicron PCIe card), we have
+	 * to try again sometimes.
+	 *
+	 * TI TSB82AA2 + TSB81BA3(A) cards signal LPS enabled early but
+	 * cannot actually use the phy at that time.  These need tens of
+	 * millisecods pause between LPS write and first phy access too.
+	 *
+	 * But do not wait for 50msec on Agere/LSI cards.  Their phy
+	 * arbitration state machine may time out during such a long wait.
+	 */
+
+	if (!(ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT))
+		msleep(50);
+
+	for (i = 0; i < 150; i++) {
+		msleep(1);
+		lps = reg_read(ohci, OHCI1394_HCControlSet) &
+		      OHCI1394_HCControl_LPS;
+		if (lps)
+			return 0;
+	}
+
+	ohci_err(ohci, "failed to set Link Power Status\n");
+	return -EIO;
+}
+
 static int software_reset_enable(struct fw_ohci *ohci)
 {
 	u32 val;
@@ -2205,8 +2252,10 @@ static int software_reset_enable(struct fw_ohci *ohci)
 		if (!~val)
 			goto no_dev;
 
-		if (!(val & OHCI1394_HCControl_softReset))
-			return 0;
+		if (!(val & OHCI1394_HCControl_softReset)) {
+			enable_lps(ohci);
+			return wait_for_lps(ohci);
+		}
 
 		msleep(1);
 	}
@@ -2311,48 +2360,14 @@ static int ohci_enable(struct fw_card *card,
 		       const __be32 *config_rom, size_t length)
 {
 	struct fw_ohci *ohci = fw_ohci(card);
-	u32 lps, version, irqs;
+	u32 version, irqs;
 	int i, ret;
 
+	/* perform software reset and LPS enable */
 	ret = software_reset_enable(ohci);
 	if (ret)
 		return ret;
 
-	/*
-	 * Now enable LPS, which we need in order to start accessing
-	 * most of the registers.  In fact, on some cards (ALI M5251),
-	 * accessing registers in the SClk domain without LPS enabled
-	 * will lock up the machine.  Wait 50msec to make sure we have
-	 * full link enabled.  However, with some cards (well, at least
-	 * a JMicron PCIe card), we have to try again sometimes.
-	 *
-	 * TI TSB82AA2 + TSB81BA3(A) cards signal LPS enabled early but
-	 * cannot actually use the phy at that time.  These need tens of
-	 * millisecods pause between LPS write and first phy access too.
-	 *
-	 * But do not wait for 50msec on Agere/LSI cards.  Their phy
-	 * arbitration state machine may time out during such a long wait.
-	 */
-
-	reg_write(ohci, OHCI1394_HCControlSet,
-		  OHCI1394_HCControl_LPS |
-		  OHCI1394_HCControl_postedWriteEnable);
-	flush_writes(ohci);
-
-	if (!(ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT))
-		msleep(50);
-
-	for (lps = 0, i = 0; !lps && i < 150; i++) {
-		msleep(1);
-		lps = reg_read(ohci, OHCI1394_HCControlSet) &
-		      OHCI1394_HCControl_LPS;
-	}
-
-	if (!lps) {
-		ohci_err(ohci, "failed to set Link Power Status\n");
-		return -EIO;
-	}
-
 	if (ohci->quirks & QUIRK_TI_SLLZ059) {
 		ret = probe_tsb41ba3d(ohci);
 		if (ret < 0)
-- 
1.8.1.2




