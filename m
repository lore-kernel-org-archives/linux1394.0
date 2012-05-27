Date: Sun, 27 May 2012 17:17:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/3 RFC] firewire: ohci: skip regAccessFail checks on OHCI
	1.0 controllers
Message-ID: <20120527171717.15d9d648@stein>
In-Reply-To: <20120527171402.4085250a@stein>
References: <20120527171402.4085250a@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ayan George <ayan.george@canonical.com>, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

SCLK domain register accesses are quite costly:
  - Local IRQs are disabled and a spinlock taken,
  - the real MMIO read or write happens,
  - another MMIO read happens,
  - and finally the spinlock is released and local IRQs conditionally
    enabled again.

Luckily, none of those accesses happen in real fast paths.  Nonetheless
they are a bit of a waste on controllers which are guaranteed to never
raise intEvent.regAccessFail.  This includes all OHCI 1.0 controllers.

Hence introduce a QUIRK_REG_ACCESS_FAIL flag, set it for all OHCI 1.1
and later controllers, and reduce the above four steps to just the real
MMIO read or write if the flag was not set.

With this, my test_cycle_time tool gets from 8.1 million samples per
minute to 10.6 million samples per minute with a VT6306 based OHCI 1.0
noname CardBus card.  This is a card with nonatomic cycle timer, i.e.
typically required 4 reg_read per cyle timer access before this patch
and 3 reg_read after this patch.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/ohci.c |   50 +++++++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 14 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -274,12 +274,13 @@ static char ohci_driver_name[] = KBUILD_
 #define PCI_DEVICE_ID_TI_TSB82AA2	0x8025
 #define PCI_VENDOR_ID_PINNACLE_SYSTEMS	0x11bd
 
-#define QUIRK_CYCLE_TIMER		1
-#define QUIRK_RESET_PACKET		2
-#define QUIRK_BE_HEADERS		4
-#define QUIRK_NO_1394A			8
-#define QUIRK_NO_MSI			16
-#define QUIRK_TI_SLLZ059		32
+#define QUIRK_CYCLE_TIMER		0x01
+#define QUIRK_RESET_PACKET		0x02
+#define QUIRK_BE_HEADERS		0x04
+#define QUIRK_NO_1394A			0x08
+#define QUIRK_NO_MSI			0x10
+#define QUIRK_TI_SLLZ059		0x20
+#define QUIRK_REG_ACCESS_FAIL		0x40
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
 static const struct {
@@ -335,6 +336,7 @@ MODULE_PARM_DESC(quirks, "Chip quirks (d
 	", no 1394a enhancements = "	__stringify(QUIRK_NO_1394A)
 	", disable MSI = "		__stringify(QUIRK_NO_MSI)
 	", TI SLLZ059 erratum = "	__stringify(QUIRK_TI_SLLZ059)
+	", check regAccessFail = "	__stringify(QUIRK_REG_ACCESS_FAIL)
 	")");
 
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -541,8 +543,12 @@ static inline void flush_writes(const st
 /* caller must hold sclk_domain_reg_lock */
 static int check_reg_access_fail(const struct fw_ohci *ohci)
 {
-	u32 reg = reg_read(ohci, OHCI1394_IntEventSet);
+	u32 reg;
+
+	if (!(ohci->quirks & QUIRK_REG_ACCESS_FAIL))
+		return 0;
 
+	reg = reg_read(ohci, OHCI1394_IntEventSet);
 	if (!~reg)
 		return -ENODEV; /* Card was ejected. */
 
@@ -578,18 +584,30 @@ static int reg_rw_sclk(struct fw_ohci *o
 
 static int reg_read_sclk(struct fw_ohci *ohci, int offset, u32 *data)
 {
-	return reg_rw_sclk(ohci, offset, data, true);
+	if (ohci->quirks & QUIRK_REG_ACCESS_FAIL)
+		return reg_rw_sclk(ohci, offset, data, true);
+
+	*data = reg_read(ohci, offset);
+	return 0;
 }
 
 static int reg_write_sclk(struct fw_ohci *ohci, int offset, u32 data)
 {
-	return reg_rw_sclk(ohci, offset, &data, false);
+	if (ohci->quirks & QUIRK_REG_ACCESS_FAIL)
+		return reg_rw_sclk(ohci, offset, &data, false);
+
+	reg_write(ohci, offset, data);
+	return 0;
 }
 
 static int reg_write_sclk_flush(struct fw_ohci *ohci, int offset, u32 data)
 {
-	/* Just for documentation. reg_rw_sclk() already flushes MMIO. */
-	return reg_rw_sclk(ohci, offset, &data, false);
+	if (ohci->quirks & QUIRK_REG_ACCESS_FAIL)
+		return reg_rw_sclk(ohci, offset, &data, false);
+
+	reg_write(ohci, offset, data);
+	flush_writes(ohci);
+	return 0;
 }
 
 /*
@@ -2366,7 +2384,12 @@ static int ohci_enable(struct fw_card *c
 		dev_err(card->device, "failed to set Link Power Status\n");
 		return -EIO;
 	}
-	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);
+
+	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
+	if (version >= OHCI_VERSION_1_1) {
+		reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);
+		ohci->quirks |= QUIRK_REG_ACCESS_FAIL;
+	}
 
 	if (ohci->quirks & QUIRK_TI_SLLZ059) {
 		ret = probe_tsb41ba3d(ohci);
@@ -2396,7 +2419,6 @@ static int ohci_enable(struct fw_card *c
 
 	ohci->bus_time_running = false;
 
-	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	if (version >= OHCI_VERSION_1_1) {
 		reg_write(ohci, OHCI1394_InitialChannelsAvailableHi,
 			  0xfffffffe);
@@ -3037,7 +3059,7 @@ static int set_multichannel_mask(struct
 	ret = check_reg_access_fail(ohci);
 	if (ret == 0)
 		ohci->mc_channels = channels;
-	/* Required mmiowb() is provided by check_reg_access_fail(). */
+	mmiowb();
 
 	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
 


-- 
Stefan Richter
-=====-===-- -=-= ==-==
http://arcgraph.de/sr/



