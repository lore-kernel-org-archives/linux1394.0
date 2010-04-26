Message-ID: <4BD5666C.9020705@ladisch.de>
Date: Mon, 26 Apr 2010 12:09:48 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 1/2] firewire: ohci: do not enable interrupts without the
	handler
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

In theory, none of the interrupts should occur before the link is
enabled.  In practice, I'd rather make sure to not set the master
interrupt enable bit until we have installed the interrupt handler.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/ohci.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -1659,8 +1659,7 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_reqTxComplete | OHCI1394_respTxComplete |
 		  OHCI1394_isochRx | OHCI1394_isochTx |
 		  OHCI1394_postedWriteErr | OHCI1394_cycleTooLong |
-		  OHCI1394_cycleInconsistent | OHCI1394_regAccessFail |
-		  OHCI1394_masterIntEnable);
+		  OHCI1394_cycleInconsistent | OHCI1394_regAccessFail);
 	if (param_debug & OHCI_PARAM_DEBUG_BUSRESETS)
 		reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_busReset);
 
@@ -1727,6 +1726,7 @@ static int ohci_enable(struct fw_card *c
 				  ohci->config_rom, ohci->config_rom_bus);
 		return -EIO;
 	}
+	reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_masterIntEnable);
 
 	reg_write(ohci, OHCI1394_HCControlSet,
 		  OHCI1394_HCControl_linkEnable |



