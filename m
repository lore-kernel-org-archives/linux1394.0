From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2 3/3] firewire: ohci: Fix reset/LPS timing for Agere/LSI
	cards
Date: Tue, 25 Feb 2014 09:57:44 -0500
Message-Id: <1393340264-5537-4-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

IEEE 1394a:2000, Section 6.1 "Initialization and reset" states:

  "The handshake just described either resets or resets and then
   disables the interface when the link deasserts LPS for a minimum
   of 2.75 us or 30 us, respectively."

and later,

  "The PHY shall insure that no more than 10 ms elapse from the
   reassertion of LPS until the interface is reset. The link shall
   not assert LReq until the reset is complete."

In software_reset(), after a reset has been initiated, if the read
back of HCControl indicates the reset is still in progress, the
loop sleeps for 1ms. However, a delay this long (or longer) will
disable the PHY/link interface and allow the PHY to power-down.

In addition, since the reset does not occur in atomic context,
an interrupt or preemption could occur and further delay reasserting
LPS.

Finally, the delay after LPS reassert had significant variability
from the use of msleep(), which is tied to scheduler ticks.

Use udelay to ensure LPS is de-asserted at least 2.75us but no more
than 6us total. Disable interrupts and preemption to ensure timing
accuracy, but for no more than 100us. Also, introduce the 'quirk',
QUIRK_1394A_RESET_TIMING, which delays for at least 10ms (accurately
timed) before checking LPS status and resuming link/PHY initialization.

Fixes FW323 PHY register access failures and FW643e (rev b) PHY
arbitration state machine timeouts.

Reported-by: Jay Fenlason <fenlason@redhat.com>
Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 38 ++++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 380c6ba..b9871e7 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -290,7 +290,7 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define QUIRK_NO_MSI			0x10
 #define QUIRK_TI_SLLZ059		0x20
 #define QUIRK_IR_WAKE			0x40
-#define QUIRK_PHY_LCTRL_TIMEOUT		0x80
+#define QUIRK_1394A_RESET_TIMING	0x80
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
 static const struct {
@@ -303,10 +303,10 @@ static const struct {
 		QUIRK_BE_HEADERS},
 
 	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 6,
-		QUIRK_PHY_LCTRL_TIMEOUT | QUIRK_NO_MSI},
+		QUIRK_1394A_RESET_TIMING | QUIRK_NO_MSI},
 
 	{PCI_VENDOR_ID_ATT, PCI_ANY_ID, PCI_ANY_ID,
-		QUIRK_PHY_LCTRL_TIMEOUT},
+		QUIRK_1394A_RESET_TIMING},
 
 	{PCI_VENDOR_ID_CREATIVE, PCI_DEVICE_ID_CREATIVE_SB1394, PCI_ANY_ID,
 		QUIRK_RESET_PACKET},
@@ -353,7 +353,7 @@ MODULE_PARM_DESC(quirks, "Chip quirks (default = 0"
 	", disable MSI = "		__stringify(QUIRK_NO_MSI)
 	", TI SLLZ059 erratum = "	__stringify(QUIRK_TI_SLLZ059)
 	", IR wake unreliable = "	__stringify(QUIRK_IR_WAKE)
-	", phy LCtrl timeout = "	__stringify(QUIRK_PHY_LCTRL_TIMEOUT)
+	", 1394a reset timing = "	__stringify(QUIRK_1394A_RESET_TIMING)
 	")");
 
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -2222,19 +2222,27 @@ static int wait_for_lps(struct fw_ohci *ohci)
 	 * cannot actually use the phy at that time.  These need tens of
 	 * millisecods pause between LPS write and first phy access too.
 	 *
-	 * But do not wait for 50msec on Agere/LSI cards.  Their phy
-	 * arbitration state machine may time out during such a long wait.
+	 * IEEE1394a section 6.1, Initialization and reset, states:
+	 *   "The PHY shall insure that no more than 10 ms elapse
+	 *    from the reassertion of LPS until the interface is reset.
+	 *    The link shall not assert LReq until the reset is complete."
+	 *
+	 * Since the link uses LReq to access PHY registers, delay
+	 * at least 10ms before attempting to access PHY registers,
+	 * on 1394a-compliant controllers.
 	 */
-
-	if (!(ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT))
+	if (ohci->quirks & QUIRK_1394A_RESET_TIMING) {
+		/* 1394a-compliant reset timing > 10ms */
+		usleep_range(12500, 15000);
+	} else
 		msleep(50);
 
-	for (i = 0; i < 150; i++) {
-		msleep(1);
+	for (i = 0; i < 3; i++) {
 		lps = reg_read(ohci, OHCI1394_HCControlSet) &
 		      OHCI1394_HCControl_LPS;
 		if (lps)
 			return 0;
+		msleep(50);
 	}
 
 	ohci_err(ohci, "failed to set Link Power Status\n");
@@ -2245,26 +2253,32 @@ static int software_reset_enable(struct fw_ohci *ohci)
 {
 	u32 val;
 	int i;
+	unsigned long flags;
 
+	local_irq_save(flags);
 	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_softReset);
-	for (i = 0; i < 500; i--) {
+	for (i = 0; i < 100; i--) {
 		val = reg_read(ohci, OHCI1394_HCControlSet);
 		if (!~val)
 			goto no_dev;
 
 		if (!(val & OHCI1394_HCControl_softReset)) {
+			udelay(5);	/* 2.75us < LPS de-asserted < 25us */
 			enable_lps(ohci);
+			local_irq_restore(flags);
 			return wait_for_lps(ohci);
 		}
 
-		msleep(1);
+		udelay(1);
 	}
 
 	/* reset never completed */
+	local_irq_restore(flags);
 	ohci_err(ohci, "failed to reset ohci card\n");
 	return -EBUSY;
 
 no_dev:
+	local_irq_restore(flags);
 	ohci_err(ohci, "no ohci card\n");
 	return -ENODEV; /* Card was ejected. */
 }
-- 
1.8.1.2




