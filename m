From: Peter Hurley <peter@hurleysoftware.com>
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
Date: Tue, 25 Feb 2014 11:46:29 -0500
Message-Id: <1393346789-4086-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <20140225164658.12fc22f7@stein>
References: <20140225164658.12fc22f7@stein>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Peter Hurley <peter@hurleysoftware.com>

On 02/25/2014 10:46 AM, Stefan Richter wrote:> On Feb 25 Peter Hurley wrote:
>> Stefan,
>>
>> This v2 series which fixes the LSI FW323 register access failures
>> separates the software_reset() into two versions:
> [...]
>> Jay,
>>
>> Can you test this on your FW323 (I already did on mine) and verify
>> this fixes the issue?
> 
> BTW, did I ask you two already this question:  How frequently does this
> failure occur?

Jay's failure rate is about 1 in 2 with a CONFIG_HZ=1000.

That's because the msleep(1) at CONFIG_HZ=1000 is 1ms.
When I wrote the FW643 fix I was using CONFIG_HZ=250 so msleep(1) was 5ms;
thus I wasn't seeing the failure on the FW323.

> I believe to have it seen one single time on my FW323
> [11c1:5811] (rev 61).  And I believe this happened some time after
> bd972688eb24 "firewire: ohci: Fix 'failed to read phy reg' on FW643
> rev8".

Yes, this is what caused the regression because with CONFIG_HZ=1000,
the wait for LPS is only 1ms which is too short.

> I am rebuilding the kernel with CONFIG_HZ=100 instead of 1000 and
> will see whether this increases chance to reproduce the issue that this
> series is to address.

Sorry, that's backwards.

At CONFIG_HZ=100, the msleep(1) will be 10ms which is a sufficient delay
to never see the PHY access failure on the FW323.

Below is a patch I used to reproduce Jay's failure with 100% repeatability.
It disables the wait before reading LPS.

What this means is that, like the TI parts, the LSI parts just immediately
show LPS enabled, and reading LPS enabled does not mean the PHY is
enabled.

Only a minimum 10ms delay after enabling LPS guarantees that the PHY is
accessible.

Regards,
Peter Hurley

--- %< ---
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 25 Feb 2014 11:20:00 -0500
Subject: [PATCH] [debug] Force FW323 PHY access failure


Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 28938eb..d54d74f 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -295,6 +295,7 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define PCI_DEVICE_ID_TI_TSB82AA2	0x8025
 #define PCI_DEVICE_ID_VIA_VT630X	0x3044
 #define PCI_REV_ID_VIA_VT6306		0x46
+#define PCI_DEVICE_ID_AGERE_FW323	0x5811
 
 #define QUIRK_CYCLE_TIMER		0x1
 #define QUIRK_RESET_PACKET		0x2
@@ -304,6 +305,7 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define QUIRK_TI_SLLZ059		0x20
 #define QUIRK_IR_WAKE			0x40
 #define QUIRK_PHY_LCTRL_TIMEOUT		0x80
+#define QUIRK_FORCE_PHY_FAILURE		0x100
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
 static const struct {
@@ -318,6 +320,9 @@ static const struct {
 	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 6,
 		QUIRK_PHY_LCTRL_TIMEOUT | QUIRK_NO_MSI},
 
+	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW323, PCI_ANY_ID,
+		QUIRK_PHY_LCTRL_TIMEOUT | QUIRK_FORCE_PHY_FAILURE},
+
 	{PCI_VENDOR_ID_ATT, PCI_ANY_ID, PCI_ANY_ID,
 		QUIRK_PHY_LCTRL_TIMEOUT},
 
@@ -2331,7 +2336,8 @@ static int ohci_enable(struct fw_card *card,
 		msleep(50);
 
 	for (lps = 0, i = 0; !lps && i < 150; i++) {
-		msleep(1);
+		if (!(ohci->quirks & QUIRK_FORCE_PHY_FAILURE))
+			msleep(1);
 		lps = reg_read(ohci, OHCI1394_HCControlSet) &
 		      OHCI1394_HCControl_LPS;
 	}
-- 
1.8.1.2




