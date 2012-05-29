Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: [PATCH RFC] firewire: ohci: write BIBimageValid before linkEnable
Date: Tue, 29 May 2012 16:48:11 +0800
Message-ID: <FC57104DF444434A9D1D8A7B4EBB292312E400BE@HC-EXCHANGE.nt-fsrvr.o2micro.com>
In-Reply-To: <20120528143831.57376ca1@stein>
References: <20120527171402.4085250a@stein><20120527171524.0592eb78@stein><4FC25F00.3040409@ladisch.de><20120528020632.48b4db20@stein><20120528093900.21d5cfc5@stein><4FC35227.5040002@ladisch.de>
	<20120528143831.57376ca1@stein>
From: "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Shirley Her (SC)" <shirley.her@o2micro.com>

Hi Stefan,

Thanks for your suggestions. I have test the patch and it is unworkable.

Best regards,
Jennifer
-----Original Message-----
From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de]
Sent: Monday, May 28, 2012 8:39 PM
To: Clemens Ladisch
Cc: linux1394-devel@lists.sourceforge.net; Ayan George; Jennifer Li (TP)
Subject: [PATCH RFC] firewire: ohci: write BIBimageValid before
linkEnable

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
The patch should be applicable to any recent kernel without
regAccessFail
patches.

 drivers/firewire/ohci.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2384,10 +2384,8 @@ static int ohci_enable(struct fw_card *c
 		irqs |=3D OHCI1394_busReset;
 	reg_write(ohci, OHCI1394_IntMaskSet, irqs);

-	reg_write(ohci, OHCI1394_HCControlSet,
-		  OHCI1394_HCControl_linkEnable |
-		  OHCI1394_HCControl_BIBimageValid);
-
+	reg_write(ohci, OHCI1394_HCControlSet,
OHCI1394_HCControl_BIBimageValid);
+	reg_write(ohci, OHCI1394_HCControlSet,
OHCI1394_HCControl_linkEnable);
 	reg_write(ohci, OHCI1394_LinkControlSet,
 		  OHCI1394_LinkControl_rcvSelfID |
 		  OHCI1394_LinkControl_rcvPhyPkt);


--
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-=3D =3D=3D=3D--
http://arcgraph.de/sr/



Unless otherwise stated, this e-mail message does not constitute a solicita=
tion to buy or sell any products or services, or to participate in any part=
icular trading strategy. This e-mail message and any attachments are intend=
ed solely for the use of the individual or entity to which it is addressed =
and may contain information that is confidential or legally privileged. If =
you are not the intended recipient, you are hereby notified that any dissem=
ination, distribution, copying or other use of this message or its attachme=
nts is strictly prohibited. If you have received this message in error, ple=
ase notify the sender immediately and permanently delete this message and a=
ny attachments. O2Micro International Ltd., and its subsidiaries and affili=
ates, are neither liable for the proper and complete transmission of the in=
formation contained in this communication, the accuracy of the information =
contained therein, nor for any delay in its receipt.





