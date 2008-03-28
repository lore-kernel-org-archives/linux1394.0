From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH update] firewire: fw-ohci: make sure HCControl register
	LPS bit is set
Date: Thu, 27 Mar 2008 23:52:28 -0400
References: <200803271758.54579.jwilson@redhat.com>
In-Reply-To: <200803271758.54579.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803272352.28900.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've now witnessed multiple occasions where one of my controllers (a very
poorly working JMicron PCIe card) fails to get its registers properly set
up in ohci_enable(), apparently due to an occasionally very slow to
initiate SClk. The easy fix for this problem is to add a tiny loop
to wait and make sure we've enabled LPS before we move on (or give up).

Of course, the card still isn't fully functional yet, but this gets it at
least one tiny step closer...

Obsoletes patch "firewire: fw-ohci: retry setting HCControl registers due
to slow SClk init" with cleaned up logic and discription, per discussion
w/Stefan Richter and a bit more research.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

---

 drivers/firewire/fw-ohci.c |   20 ++++++++++++++++++--
 1 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index e1d50f7..ff49707 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -1390,6 +1390,8 @@ static int ohci_enable(struct fw_card *card, u32 *config_rom, size_t length)
 {
 	struct fw_ohci *ohci = fw_ohci(card);
 	struct pci_dev *dev = to_pci_dev(card->device);
+	u32 reg;
+	int i;
 
 	if (software_reset(ohci)) {
 		fw_error("Failed to reset ohci card.\n");
@@ -1401,13 +1403,27 @@ static int ohci_enable(struct fw_card *card, u32 *config_rom, size_t 
length)
 	 * most of the registers.  In fact, on some cards (ALI M5251),
 	 * accessing registers in the SClk domain without LPS enabled
 	 * will lock up the machine.  Wait 50msec to make sure we have
-	 * full link enabled.
+	 * full link enabled.  However, with some cards (well, at least
+	 * a JMicron PCIe card), we have to try again sometimes.
 	 */
 	reg_write(ohci, OHCI1394_HCControlSet,
 		  OHCI1394_HCControl_LPS |
 		  OHCI1394_HCControl_postedWriteEnable);
 	flush_writes(ohci);
-	msleep(50);
+
+	for (reg = 0, i = 0; !reg && i < 3; i++) {
+		msleep(50);
+		reg = reg_read(ohci, OHCI1394_HCControlSet) &
+			       OHCI1394_HCControl_LPS;
+	}
+
+	if (!(reg & OHCI1394_HCControl_LPS)) {
+		fw_error("Failed to set Link Power Status!\n");
+		return -EIO;
+	} else if (!(reg & OHCI1394_HCControl_postedWriteEnable)) {
+		fw_error("Failed to enable posted writes!\n");
+		return -EIO;
+	}
 
 	reg_write(ohci, OHCI1394_HCControlClear,
 		  OHCI1394_HCControl_noByteSwapData);


-- 
Jarod Wilson
jwilson@redhat.com



