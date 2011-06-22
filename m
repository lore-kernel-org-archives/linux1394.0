Date: Wed, 22 Jun 2011 21:05:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: ohci: fix PHY reg access after card ejection
Message-ID: <20110622210508.23905ca4@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Detect and handle ejection of FireWire CardBus cards in PHY register
accesses:

  - The last attempt of firewire-core to reset the bus during shutdown
    caused a spurious "firewire_ohci: failed to write phy reg" error
    message in the log.  Skip this message as well as the prior retry
    loop that needlessly took 100 milliseconds.

  - In the unlikely case that a PHY register was read right after card
    ejection, a bogus value was obtained and possibly acted upon.
    Instead, fail the read attempt.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/ohci.c |    6 ++++++
 1 file changed, 6 insertions(+)

Index: b/drivers/firewire/ohci.c
===================================================================
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -518,47 +518,53 @@ static inline void flush_writes(const st
  * read_paged_phy_reg() require the caller to hold ohci->phy_reg_mutex.
  * In other words, only use ohci_read_phy_reg() and ohci_update_phy_reg()
  * directly.  Exceptions are intrinsically serialized contexts like pci_probe.
  */
 static int read_phy_reg(struct fw_ohci *ohci, int addr)
 {
 	u32 val;
 	int i;
 
 	reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
 	for (i = 0; i < 3 + 100; i++) {
 		val = reg_read(ohci, OHCI1394_PhyControl);
+		if (!~val)
+			return -ENODEV; /* Card was ejected. */
+
 		if (val & OHCI1394_PhyControl_ReadDone)
 			return OHCI1394_PhyControl_ReadData(val);
 
 		/*
 		 * Try a few times without waiting.  Sleeping is necessary
 		 * only when the link/PHY interface is busy.
 		 */
 		if (i >= 3)
 			msleep(1);
 	}
 	fw_error("failed to read phy reg\n");
 
 	return -EBUSY;
 }
 
 static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
 {
 	int i;
 
 	reg_write(ohci, OHCI1394_PhyControl,
 		  OHCI1394_PhyControl_Write(addr, val));
 	for (i = 0; i < 3 + 100; i++) {
 		val = reg_read(ohci, OHCI1394_PhyControl);
+		if (!~val)
+			return -ENODEV; /* Card was ejected. */
+
 		if (!(val & OHCI1394_PhyControl_WritePending))
 			return 0;
 
 		if (i >= 3)
 			msleep(1);
 	}
 	fw_error("failed to write phy reg\n");
 
 	return -EBUSY;
 }
 
 static int update_phy_reg(struct fw_ohci *ohci, int addr,

-- 
Stefan Richter
-=====-==-== -==- =-==-
http://arcgraph.de/sr/



