Date: Mon, 28 May 2012 14:38:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH RFC] firewire: ohci: write BIBimageValid before linkEnable
Message-ID: <20120528143831.57376ca1@stein>
In-Reply-To: <4FC35227.5040002@ladisch.de>
References: <20120527171402.4085250a@stein> <20120527171524.0592eb78@stein>
	<4FC25F00.3040409@ladisch.de> <20120528020632.48b4db20@stein>
	<20120528093900.21d5cfc5@stein> <4FC35227.5040002@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

OHCI 1.1 says:  "Software may only set [HCControl.BIBimageValid] when
HCControl.linkEnable is zero."  This let's me wonder whether setting
these two bits simultaneously could confuse some controllers.  To be
safe, maybe set them in separate MMIOs?  Should we even read HCControl
back to check that BIBimageValid has become 1 before we set linkEnable?

Observations:

  - The reported cases of "device not detected if plugged into O2Micro
    controller after controller was enabled" are about SBP-2 devices,
    and the devices are actually detected but the SBP-2 login procedure
    is not completed.  One of the login steps that could have gone wrong
    is when the target tries to read the initiator's EUI-64 in its bus
    info block.  On the other hand, SBP-2 and -3 require this to be done
    in two quadlet read requests; per OHCI spec these are served by the
    OHCI physical response unit based on the GlobalUniqueID register
    rather than the BIB image.

  - BIBimageValid was added in OHCI 1.1; the bit is reserved in
    OHCI 1.0.  The old ohci1394 driver in kernel 2.6.36 and older never
    set this bit but also did not use the atomic config ROM image update
    protocol of OHCI 1.1.
---
The patch should be applicable to any recent kernel without regAccessFail
patches.

 drivers/firewire/ohci.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2384,10 +2384,8 @@ static int ohci_enable(struct fw_card *c
 		irqs |= OHCI1394_busReset;
 	reg_write(ohci, OHCI1394_IntMaskSet, irqs);
 
-	reg_write(ohci, OHCI1394_HCControlSet,
-		  OHCI1394_HCControl_linkEnable |
-		  OHCI1394_HCControl_BIBimageValid);
-
+	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_BIBimageValid);
+	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_linkEnable);
 	reg_write(ohci, OHCI1394_LinkControlSet,
 		  OHCI1394_LinkControl_rcvSelfID |
 		  OHCI1394_LinkControl_rcvPhyPkt);


-- 
Stefan Richter
-=====-===-- -=-= ===--
http://arcgraph.de/sr/



