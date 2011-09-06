From: Stephan Gatzka <stephan@gatzka.org>
Subject: [PATCH RFC] Add support for TSB41BA3D phy
Date: Tue,  6 Sep 2011 20:42:37 +0200
Message-Id: <1315334557-4604-1-git-send-email-stephan@gatzka.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

This patch adds implements a work around for the Texas Instruments PHY
TSB41BA3D. This phy has a bug at least in combination with the TI LLCs
TSB82AA2B and TSB12LV26. The selfid coming from the locally connected
phy is not propagated into the selfid buffer of the OHCI (see
http://www.ti.com/litv/pdf/sllz059 for details). The main idea is to
construct the selfid ourselves.

Signed-off-by: Stephan Gatzka <stephan@gatzka.org>
---
 drivers/firewire/ohci.c |  136 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 files changed, 135 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 2a56f69..4e08372 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -264,6 +264,8 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define PCI_DEVICE_ID_AGERE_FW643	0x5901
 #define PCI_DEVICE_ID_JMICRON_JMB38X_FW	0x2380
 #define PCI_DEVICE_ID_TI_TSB12LV22	0x8009
+#define PCI_DEVICE_ID_TI_TSB12LV26	0x8020
+#define PCI_DEVICE_ID_TI_TSB82AA2	0x8025
 #define PCI_VENDOR_ID_PINNACLE_SYSTEMS	0x11bd
 
 #define QUIRK_CYCLE_TIMER		1
@@ -271,6 +273,7 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define QUIRK_BE_HEADERS		4
 #define QUIRK_NO_1394A			8
 #define QUIRK_NO_MSI			16
+#define QUIRK_NO_SELFID			32
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
 static const struct {
@@ -294,6 +297,12 @@ static const struct {
 	{PCI_VENDOR_ID_RICOH, PCI_ANY_ID, PCI_ANY_ID,
 		QUIRK_CYCLE_TIMER},
 
+	{PCI_VENDOR_ID_TI, PCI_DEVICE_ID_TI_TSB12LV26, PCI_ANY_ID,
+		QUIRK_CYCLE_TIMER | QUIRK_RESET_PACKET | QUIRK_NO_SELFID},
+
+	{PCI_VENDOR_ID_TI, PCI_DEVICE_ID_TI_TSB82AA2, PCI_ANY_ID,
+		QUIRK_CYCLE_TIMER | QUIRK_RESET_PACKET | QUIRK_NO_SELFID},
+
 	{PCI_VENDOR_ID_TI, PCI_DEVICE_ID_TI_TSB12LV22, PCI_ANY_ID,
 		QUIRK_CYCLE_TIMER | QUIRK_RESET_PACKET | QUIRK_NO_1394A},
 
@@ -1711,6 +1720,120 @@ static u32 update_bus_time(struct fw_ohci *ohci)
 	return ohci->bus_time | cycle_time_seconds;
 }
 
+static u32 get_status_for_port(struct fw_ohci *ohci, int port_index) {
+	int reg;
+	u32 status;
+	reg = write_phy_reg(ohci, 7, port_index);
+	reg = read_phy_reg(ohci, 8);
+	reg = (reg >> 2) & 0x3;
+	if ((reg & 0x1) != 0) {
+		/* port is connected */
+		status = 0x2;
+		if ((reg & 0x2) != 0) {
+		/* port is a child node */
+			status = status | 0x1;
+		}
+	} else {
+	  /* port is not connected */
+	  status = 0x1;
+	}
+	return status;
+}
+
+static int get_self_id_pos(struct fw_ohci *ohci, u32 self_id,
+	int self_id_count)
+{
+	int i;
+	for (i = 0; i < self_id_count; i++) {
+		u32 entry = ohci->self_id_buffer[i];
+		if ( (self_id & 0xff000000) == (entry & 0xff000000) )
+			return -1;
+		if( (self_id & 0xff000000) < (entry & 0xff000000) )
+			return i;
+	}
+	return i;
+}
+
+/*
+ * This function implements a work around for the Texas Instruments PHY
+ * TSB41BA3D. This phy has a bug at least in combination with the TI 
+ * LLCs TSB82AA2B and TSB12LV26. The selfid coming from the locally 
+ * connected phy is not propagated into the selfid buffer of the OHCI 
+ * (see http://www.ti.com/litv/pdf/sllz059 for details). 
+ * The main idea is to construct the selfid ourselves.
+ */
+#define TSB41BA3D_VID 0x00080028
+#define TSB41BA3D_PID 0x00833005
+
+static int find_and_insert_self_id(struct fw_ohci *ohci, int self_id_count)
+{
+	int reg;
+	int i;
+	int vendor_id;
+	int product_id;
+	int pos;
+	u32 status;
+	u32 self_id = 0x80000000;
+	/* Some sanity checks, if we have a TSB41BA3D phy
+	 */
+	reg = read_phy_reg(ohci, 2);
+	if (reg < 0)
+		return self_id_count;
+	if ((reg & PHY_EXTENDED_REGISTERS) != PHY_EXTENDED_REGISTERS)
+		return self_id_count;
+	
+	vendor_id = 0;
+	for(i = 10; i < 13; i++) {
+		reg = read_paged_phy_reg(ohci, 1, i);
+		if (reg < 0)
+			return self_id_count;
+		vendor_id = (vendor_id << 8) | reg;
+	}
+	product_id = 0;
+	for(i = 13; i < 16; i++) {
+		reg = read_paged_phy_reg(ohci, 1, i);
+		if (reg < 0)
+			return self_id_count;
+		product_id = (product_id << 8) | reg;
+	}
+	
+	if( (vendor_id != TSB41BA3D_VID) || (product_id != TSB41BA3D_PID) )
+		return self_id_count;
+
+	/* O.k., now we know we have a TSB41BA3D, lets construct a self_id
+	 * ourself.
+	 */
+	reg = reg_read(ohci, OHCI1394_NodeID);
+		if (!(reg & OHCI1394_NodeID_idValid)) {
+		fw_notify("node ID not valid, new bus reset in progress\n");
+		return self_id_count;
+	}
+	self_id = self_id | ((reg & 0x3f) << 24); /* phy ID */
+	reg = read_phy_reg(ohci, 4);
+	self_id = self_id | ((reg & 0x80) << 15); /* link active */
+	self_id = self_id | ((reg & 0x40) << 5); /* contender */
+	self_id = self_id | ((reg & 0x07) << 8); /* power class */
+	self_id = self_id | ((u32)0x3 << 14); /* speed */
+	reg = read_phy_reg(ohci, 1);
+	self_id = self_id | ((reg & 0x3f) << 16); /* gap count */
+	reg = read_phy_reg(ohci, 6);
+	self_id = self_id | ((reg & 0x0c) << 10); /* bridge */
+
+	for (i = 0; i < 3; i++) {
+		status = get_status_for_port(ohci, i);
+		self_id = self_id | ( (status & 0x3) << (6 - (i * 2)) );
+	}
+
+	pos = get_self_id_pos(ohci, self_id, self_id_count);
+	if (pos >= 0) {
+		memmove(&(ohci->self_id_buffer[pos+1]), &(ohci->self_id_buffer[pos]),
+			(self_id_count - pos) * sizeof(u32));
+		ohci->self_id_buffer[pos] = self_id;
+		self_id_count++;
+	}
+	return self_id_count;
+}
+
 static void bus_reset_work(struct work_struct *work)
 {
 	struct fw_ohci *ohci =
@@ -1752,10 +1875,12 @@ static void bus_reset_work(struct work_struct *work)
 	 * bit extra to get the actual number of self IDs.
 	 */
 	self_id_count = (reg >> 3) & 0xff;
-	if (self_id_count == 0 || self_id_count > 252) {
+
+	if (self_id_count > 252) {
 		fw_notify("inconsistent self IDs\n");
 		return;
 	}
+
 	generation = (cond_le32_to_cpu(ohci->self_id_cpu[0]) >> 16) & 0xff;
 	rmb();
 
@@ -1767,6 +1892,15 @@ static void bus_reset_work(struct work_struct *work)
 		ohci->self_id_buffer[j] =
 				cond_le32_to_cpu(ohci->self_id_cpu[i]);
 	}
+
+	if (ohci->quirks & QUIRK_NO_SELFID) {
+		self_id_count = find_and_insert_self_id(ohci, self_id_count);
+	}
+
+	if (self_id_count == 0) {
+		fw_notify("inconsistent self IDs\n");
+		return;
+	}
 	rmb();
 
 	/*
-- 
1.7.4.1




