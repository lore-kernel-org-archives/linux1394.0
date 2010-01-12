Date: Tue, 12 Jan 2010 19:42:51 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 10935] fw-ohci: ALi M52xx unsupported  
In-Reply-To: <tkrat.17d80b4c2c0b9982@s5r6.in-berlin.de>
Message-ID: <tkrat.4a09663de4263a4d@s5r6.in-berlin.de>
References: <4B12B850.2060406@s5r6.in-berlin.de>
	<tkrat.17d80b4c2c0b9982@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugzilla-daemon@bugzilla.kernel.org

And the following patch which makes PHY register writes block until the
link issued the write to the PHY (like ohci1394 does) does *not* help
either.
---
 drivers/firewire/ohci.c |   54 ++++++++++++++++++++++++++++++----------
 1 file changed, 40 insertions(+), 14 deletions(-)

Index: linux-2.6.32.2/drivers/firewire/ohci.c
===================================================================
--- linux-2.6.32.2.orig/drivers/firewire/ohci.c
+++ linux-2.6.32.2/drivers/firewire/ohci.c
@@ -452,27 +452,53 @@ static inline void flush_writes(const st
 	reg_read(ohci, OHCI1394_Version);
 }
 
-static int ohci_update_phy_reg(struct fw_card *card, int addr,
-			       int clear_bits, int set_bits)
+static int phy_reg_read(const struct fw_ohci *ohci, int addr)
 {
-	struct fw_ohci *ohci = fw_ohci(card);
-	u32 val, old;
+	u32 val;
+	int i;
 
 	reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
-	flush_writes(ohci);
-	msleep(2);
-	val = reg_read(ohci, OHCI1394_PhyControl);
-	if ((val & OHCI1394_PhyControl_ReadDone) == 0) {
-		fw_error("failed to set phy reg bits.\n");
-		return -EBUSY;
+	for (i = 0; i < 10; i++) {
+		val = reg_read(ohci, OHCI1394_PhyControl);
+		if (val & OHCI1394_PhyControl_ReadDone)
+			return OHCI1394_PhyControl_ReadData(val);
+
+		msleep(1);
 	}
+	fw_error("failed to get phy reg\n");
+
+	return -EBUSY;
+}
+
+static int phy_reg_write(const struct fw_ohci *ohci, int addr, u32 val)
+{
+	int i;
 
-	old = OHCI1394_PhyControl_ReadData(val);
-	old = (old & ~clear_bits) | set_bits;
 	reg_write(ohci, OHCI1394_PhyControl,
-		  OHCI1394_PhyControl_Write(addr, old));
+		  OHCI1394_PhyControl_Write(addr, val));
+	for (i = 0; i < 100; i++) {
+		val = reg_read(ohci, OHCI1394_PhyControl);
+		if (val & OHCI1394_PhyControl_WriteDone)
+			return 0;
 
-	return 0;
+		msleep(1);
+	}
+	fw_error("failed to set phy reg\n");
+
+	return -EBUSY;
+}
+
+static int ohci_update_phy_reg(struct fw_card *card, int addr,
+			       int clear_bits, int set_bits)
+{
+	struct fw_ohci *ohci = fw_ohci(card);
+	int ret;
+
+	ret = phy_reg_read(ohci, addr);
+	if (ret < 0)
+		return ret;
+
+	return phy_reg_write(ohci, addr, (ret & ~clear_bits) | set_bits);
 }
 
 static int ar_context_add_page(struct ar_context *ctx)


-- 
Stefan Richter
-=====-==-=- ---= -==--
http://arcgraph.de/sr/




