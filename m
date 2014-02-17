From: Peter Hurley <peter@hurleysoftware.com>
Subject: read_phy_reg failures
Date: Mon, 17 Feb 2014 14:06:11 -0500
Message-Id: <1392663971-4379-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <20140131183504.GC3312@redhat.com>
References: <20140131183504.GC3312@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

I have a new theory about the cause for the PHY register read failures:
the PHY is being powered off by LPS being held low for too long after
software reset. I believe this is also why so many varying timings
are required even after re-enabling LPS; the PHY takes time to power
back on.

The FW323 OHCI data sheet[1] has this to say:

    "The internal link power status (LPS) signal works with
     the internal LinkOn signal to manage the LLC power
     usage of the node. The LPS signal indicates that the
     LLC of the node is powered up or down. If LPS is
     inactive for more than 1.2us and less than 25us, the
     internal PHY/link interface is reset.

     If LPS is inactive for greater than 25us, the PHY will
     disable the internal PHY/link interface to save power."

Further, IEEE 1394a:2000, Section 6.1 "Initialization and reset" states:

    "NOTE--When the PHY/link interface is disabled and none of the PHY's ports
     are active or in a transitional state, the PHY may place most of its
     circuitry in a low power state."

    and later:

    "The PHY shall insure that no more than 10ms elapse from the reassertion
     of LPS until the interface is reset."

Currently in ohci_enable(), after a software reset has been initiated, if
the read back of HCControl indicates the reset is still in progress, the loop
sleeps for 1ms. However, a delay this long (or potentially longer), could
easily miss the timing window to only reset the PHY/link interface and not
disable it.

In addition, an interrupt or preemption could occur at any point before
LPS is re-asserted.

The debug patch below (only for testing) disables interrupts/preemption
until LPS is re-asserted, delays for only 1us before re-testing if the
software reset has completed, and delays for 2us before re-asserting LPS.

It also logs to the trace buffer:
 1. the number of loops required before software reset completed
 2. the number of loops required before LPS is read back as asserted
 3. the HCControl register before configuring 1394a enhancements
 4. the PhyControl register before setting PHY's LCtrl
 5. the PhyControl register if a phy register select failure occurs.

CONFIG_TRACING must be enabled to collect the log.
For those not familiar with the kernel ftrace facility, control is
managed through debugfs [typically in the /sys/kernel/debug/tracing
directory]; the trace buffer is readable with 'cat trace'.

For my FW643 PCI-e rev B:
   Reset loop count: 0
   LPS de-asserted 1x
   HCControl: 008c0000
   PhyControl: 05130503

For my FW323 PCI rev 70 (OHCI 1.0):
   Reset loop count: 0
   LPS de-asserted 1x
   HCControl: 000c0000
   PhyControl: 00000000

For my TI TSB43AB22(A)
    Reset loop count: 0
    LPS de-asserted 1x
    HCControl: 000c0000
    PhyControl: 00000000

Regards,
Peter Hurley

--- %< ---
From: Peter Hurley <peter@hurleysoftware.com>
Date: Sat, 15 Feb 2014 18:58:44 -0500
Subject: [PATCH] firewire: Debug OHCI reset timing


Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 51 +++++++++++++++++++++++++++++++++++++++++++------
 drivers/firewire/ohci.h |  1 +
 2 files changed, 46 insertions(+), 6 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 7afe3df..961d032f 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -58,6 +58,19 @@
 #define ohci_notice(ohci, f, args...)	dev_notice(ohci->card.device, f, ##args)
 #define ohci_err(ohci, f, args...)	dev_err(ohci->card.device, f, ##args)
 
+#define OHCI_TRACE_LOG
+#ifdef OHCI_TRACE_LOG
+#define __ohci_log(ohci, f, args...)				\
+	trace_printk("%s %s: " f,				\
+		     dev_driver_string(ohci->card.device),	\
+		     dev_name(ohci->card.device),		\
+		     ##args)
+#else
+#define __ohci_log(ohci, f, args...)	ohci_notice(ohci, f, ##args)
+#endif
+
+#define ohci_log(ohci, f, args...)	__ohci_log(ohci, f, ##args)
+
 #define DESCRIPTOR_OUTPUT_MORE		0
 #define DESCRIPTOR_OUTPUT_LAST		(1 << 12)
 #define DESCRIPTOR_INPUT_MORE		(2 << 12)
@@ -568,6 +581,12 @@ static int read_phy_reg(struct fw_ohci *ohci, int addr)
 		if (!~val)
 			return -ENODEV; /* Card was ejected. */
 
+		if (OHCI1394_PhyControl_Addr(val) != addr) {
+			ohci_err(ohci, "phy reg select readback %d != %d\n",
+				 OHCI1394_PhyControl_Addr(val), addr);
+			dump_stack();
+		}
+
 		if (val & OHCI1394_PhyControl_ReadDone)
 			return OHCI1394_PhyControl_ReadData(val);
 
@@ -595,6 +614,12 @@ static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
 		if (!~val)
 			return -ENODEV; /* Card was ejected. */
 
+		if (OHCI1394_PhyControl_Addr(val) != addr) {
+			ohci_err(ohci, "phy reg select readback %d != %d\n",
+				 OHCI1394_PhyControl_Addr(val), addr);
+			dump_stack();
+		}
+
 		if (!(val & OHCI1394_PhyControl_WritePending))
 			return 0;
 
@@ -2180,15 +2205,15 @@ static int software_reset(struct fw_ohci *ohci)
 	int i;
 
 	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_softReset);
-	for (i = 0; i < 500; i++) {
+	for (i = 0; i < 500000; i++) {
 		val = reg_read(ohci, OHCI1394_HCControlSet);
 		if (!~val)
 			return -ENODEV; /* Card was ejected. */
 
 		if (!(val & OHCI1394_HCControl_softReset))
-			return 0;
+			return i;
 
-		msleep(1);
+		udelay(1);
 	}
 
 	return -EBUSY;
@@ -2213,6 +2238,8 @@ static int configure_1394a_enhancements(struct fw_ohci *ohci)
 	bool enable_1394a;
 	int ret, clear, set, offset;
 
+	ohci_log(ohci, "HCControl: %08x\n", reg_read(ohci, OHCI1394_HCControlSet));
+
 	/* Check if the driver should configure link and PHY. */
 	if (!(reg_read(ohci, OHCI1394_HCControlSet) &
 	      OHCI1394_HCControl_programPhyEnable))
@@ -2287,8 +2314,13 @@ static int ohci_enable(struct fw_card *card,
 	struct fw_ohci *ohci = fw_ohci(card);
 	u32 lps, version, irqs;
 	int i, ret;
+	int n;
+	unsigned long flags;
+
 
-	if (software_reset(ohci)) {
+	local_irq_save(flags);
+	if ((n = software_reset(ohci)) < 0) {
+		local_irq_restore(flags);
 		ohci_err(ohci, "failed to reset ohci card\n");
 		return -EBUSY;
 	}
@@ -2308,17 +2340,20 @@ static int ohci_enable(struct fw_card *card,
 	 * But do not wait for 50msec on Agere/LSI cards.  Their phy
 	 * arbitration state machine may time out during such a long wait.
 	 */
-
+	udelay(2);	/* 1.2us < LPS de-asserted < 25us */
 	reg_write(ohci, OHCI1394_HCControlSet,
 		  OHCI1394_HCControl_LPS |
 		  OHCI1394_HCControl_postedWriteEnable);
 	flush_writes(ohci);
+	local_irq_restore(flags);
+
+	ohci_log(ohci, "Reset loop count: %d\n", n);
 
 	if (!(ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT))
 		msleep(50);
 
 	for (lps = 0, i = 0; !lps && i < 150; i++) {
-		msleep(1);
+		msleep(1);	/* FWIW, this is more like 5~10ms */
 		lps = reg_read(ohci, OHCI1394_HCControlSet) &
 		      OHCI1394_HCControl_LPS;
 	}
@@ -2328,6 +2363,8 @@ static int ohci_enable(struct fw_card *card,
 		return -EIO;
 	}
 
+	ohci_log(ohci, "LPS de-asserted %dx\n", i);
+
 	if (ohci->quirks & QUIRK_TI_SLLZ059) {
 		ret = probe_tsb41ba3d(ohci);
 		if (ret < 0)
@@ -2380,6 +2417,8 @@ static int ohci_enable(struct fw_card *card,
 	if (ret < 0)
 		return ret;
 
+	ohci_log(ohci, "PhyControl: %08x\n", reg_read(ohci, OHCI1394_PhyControl));
+
 	/* Activate link_on bit and contender bit in our self ID packets.*/
 	ret = ohci_update_phy_reg(card, 4, 0, PHY_LINK_ACTIVE | PHY_CONTENDER);
 	if (ret < 0)
diff --git a/drivers/firewire/ohci.h b/drivers/firewire/ohci.h
index ef5e733..ab97a4b 100644
--- a/drivers/firewire/ohci.h
+++ b/drivers/firewire/ohci.h
@@ -68,6 +68,7 @@
 #define   OHCI1394_PhyControl_ReadDone		0x80000000
 #define   OHCI1394_PhyControl_ReadData(r)	(((r) & 0x00ff0000) >> 16)
 #define   OHCI1394_PhyControl_Write(addr, data)	(((addr) << 8) | (data) | 0x00004000)
+#define   OHCI1394_PhyControl_Addr(r)		(((r) & 0x00000f00) >> 8)
 #define   OHCI1394_PhyControl_WritePending	0x00004000
 #define OHCI1394_IsochronousCycleTimer        0x0F0
 #define OHCI1394_AsReqFilterHiSet             0x100
-- 
1.8.1.2




