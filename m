Date: Mon, 19 May 2014 23:23:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: FW643
Message-ID: <20140519232315.680065b4@kant>
In-Reply-To: <20140519011029.1d61cb4b@kant>
References: <20140331172631.68a66781@stein>
	<20140519011029.1d61cb4b@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On May 19 Stefan Richter wrote:
["failed to read phy reg" during controller initialization]
> All tests were done with all three ports of the card unconnected, on
> kernel 3.14 AMD64 SMP PREEMPT HZ=3D100.
>=20
> There were 66 successful boots versus 16 failed boots (4x of the reg 4
> kind, 12x of the reg 1+5 kind).

Now I did again 82 reboots in total, with the patch below applied to the
otherwise same kernel.

Result:  56 times success, 26 failed boots (12x of the reg 4 kind, 14x of
the reg 1+5 kind).

This probably does not mean that the patch makes things worse; I guess it
only means that the effect of the patch is either null or a magnitude
below the noise floor.

Here are kernel messages from the tests, which unfortunately do not
appear to reveal any new information.

The test PC contains three 1394 OHCIs:
02:00.0 FireWire (IEEE 1394) [0c00]: LSI Corporation FW643 [TrueFire] PCIe =
1394b Controller [11c1:5901] (rev 08)
04:00.0 FireWire (IEEE 1394) [0c00]: Texas Instruments XIO2213A/B/XIO2221 I=
EEE-1394b OHCI Controller [Cheetah Express] [104c:823f] (rev 01)
05:00.0 FireWire (IEEE 1394) [0c00]: JMicron Technology Corp. IEEE 1394 Hos=
t Controller [197b:2380]

"dmesg | grep firewire" of a successful boot looks typically like this:
---------------- 8< ----------------
[    2.794606] firewire_ohci 0000:02:00.0: irq 45 for MSI/MSI-X
[    2.811746] firewire_ohci 0000:02:00.0: added OHCI v1.10 device as card =
0, 8 IR + 8 IT contexts, quirks 0x80, >4 GB phys DMA
[    2.872922] firewire_ohci 0000:04:00.0: added OHCI v1.10 device as card =
1, 8 IR + 8 IT contexts, quirks 0x2
[    2.952829] firewire_ohci 0000:05:00.0: added OHCI v1.10 device as card =
2, 4 IR + 4 IT contexts, quirks 0x10
[    3.312220] firewire_core 0000:02:00.0: created device fw0: GUID 00027a1=
60001c7af, S800
[    3.380960] firewire_core 0000:04:00.0: created device fw1: GUID 000acd1=
200600726, S800
[    3.460917] firewire_core 0000:05:00.0: created device fw2: GUID 001e8c0=
001ad7abc, S400
---------------- >8 ----------------
The three messages pertaining to chip 02:00.0 are =E2=89=8817 ms and =E2=89=
=88500 ms apart
from each other, respectively.

With a reg 4 access failure, it typically looks like this:
---------------- 8< ----------------
[    2.887812] firewire_ohci 0000:02:00.0: irq 45 for MSI/MSI-X
[    4.908748] firewire_ohci 0000:02:00.0: failed to read phy reg 4
[    4.908865]  [<ffffffffa0089969>] read_phy_reg+0x79/0x8e [firewire_ohci]
[    4.908884]  [<ffffffffa00899e1>] update_phy_reg+0x1b/0x46 [firewire_ohc=
i]
[    4.908900]  [<ffffffffa0089a47>] ohci_update_phy_reg+0x3b/0x54 [firewir=
e_ohci]
[    4.908917]  [<ffffffffa008a937>] ohci_enable+0x549/0x55d [firewire_ohci]
[    4.908936]  [<ffffffffa00ad9b5>] fw_card_add+0x49/0x7e [firewire_core]
[    4.908951]  [<ffffffffa00880c1>] pci_probe+0x575/0x70c [firewire_ohci]
[    4.909082]  [<ffffffffa001a04d>] fw_ohci_init+0x4d/0x1000 [firewire_ohc=
i]
[    4.909783] firewire_ohci: probe of 0000:02:00.0 failed with error -16
[    4.971027] firewire_ohci 0000:04:00.0: added OHCI v1.10 device as card =
1, 8 IR + 8 IT contexts, quirks 0x2
[    5.050475] firewire_ohci 0000:05:00.0: added OHCI v1.10 device as card =
2, 4 IR + 4 IT contexts, quirks 0x10
[    5.470220] firewire_core 0000:04:00.0: created device fw0: GUID 000acd1=
200600726, S800
[    5.548576] firewire_core 0000:05:00.0: created device fw1: GUID 001e8c0=
001ad7abc, S400
---------------- >8 ----------------
There is a huge gap of 2.0 seconds between the "irq 45" message and the
register access failure.  This is probably the loop of 100x msleep(1)
within read/write_phy_reg(), which on a CONFIG_HZ=3D100 kernel like the
tested one amounts to 100x =E2=89=8820 ms according to
Documentation/timers/timers-howto.txt.

With a reg 1+5 access failure, it typically looks like this:
---------------- 8< ----------------
[    2.872928] firewire_ohci 0000:02:00.0: irq 45 for MSI/MSI-X
[    2.889779] firewire_ohci 0000:02:00.0: added OHCI v1.10 device as card =
0, 8 IR + 8 IT contexts, quirks 0x80, >4 GB phys DMA
[    2.942391] firewire_ohci 0000:04:00.0: added OHCI v1.10 device as card =
1, 8 IR + 8 IT contexts, quirks 0x2
[    3.032096] firewire_ohci 0000:05:00.0: added OHCI v1.10 device as card =
2, 4 IR + 4 IT contexts, quirks 0x10
[    3.441805] firewire_core 0000:04:00.0: created device fw0: GUID 000acd1=
200600726, S800
[    3.530513] firewire_core 0000:05:00.0: created device fw1: GUID 001e8c0=
001ad7abc, S400
[    5.048344] firewire_ohci 0000:02:00.0: failed to read phy reg 1
[    5.048391] Workqueue: firewire br_work [firewire_core]
[    5.048476]  [<ffffffffa00bf969>] read_phy_reg+0x79/0x8e [firewire_ohci]
[    5.048492]  [<ffffffffa00bf9ad>] ohci_read_phy_reg+0x2f/0x48 [firewire_=
ohci]
[    5.048528]  [<ffffffffa008d748>] fw_send_phy_config+0x3b/0xb7 [firewire=
_core]
[    5.048544]  [<ffffffffa00874e2>] br_work+0x62/0x8e [firewire_core]
[    7.126658] firewire_ohci 0000:02:00.0: failed to read phy reg 5
[    7.126705] Workqueue: firewire br_work [firewire_core]
[    7.126790]  [<ffffffffa00bf969>] read_phy_reg+0x79/0x8e [firewire_ohci]
[    7.126805]  [<ffffffffa00bf9e1>] update_phy_reg+0x1b/0x46 [firewire_ohc=
i]
[    7.126819]  [<ffffffffa00bfa47>] ohci_update_phy_reg+0x3b/0x54 [firewir=
e_ohci]
[    7.126834]  [<ffffffffa008701d>] reset_bus+0x1d/0x1f [firewire_core]
[    7.126849]  [<ffffffffa00874f1>] br_work+0x71/0x8e [firewire_core]
---------------- >8 ----------------
Here, the irq message and added card message are again =E2=89=8817 ms apart=
, but
between the latter and the phy reg failure there is a gap of 2.2 seconds.

I didn't run the math on all of the 82 logs; I just looked at several
ones of each of the three types of boot.  These had all these three sets
of timings.

Finally, here is the patch which was used in this second set of 82 boots:
---
 drivers/firewire/ohci.c |   17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -291,6 +291,7 @@ static char ohci_driver_name[] =3D KBUILD_
 #define QUIRK_NO_MSI			0x10
 #define QUIRK_TI_SLLZ059		0x20
 #define QUIRK_IR_WAKE			0x40
+#define QUIRK_PHY_LCTRL_TIMEOUT		0x80
=20
 /* In case of multiple matches in ohci_quirks[], only the first one is use=
d. */
 static const struct {
@@ -305,6 +306,9 @@ static const struct {
 	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 6,
 		QUIRK_NO_MSI},
=20
+	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, PCI_ANY_ID,
+		QUIRK_PHY_LCTRL_TIMEOUT},
+
 	{PCI_VENDOR_ID_CREATIVE, PCI_DEVICE_ID_CREATIVE_SB1394, PCI_ANY_ID,
 		QUIRK_RESET_PACKET},
=20
@@ -356,6 +360,7 @@ MODULE_PARM_DESC(quirks, "Chip quirks (d
 	", disable MSI =3D "		__stringify(QUIRK_NO_MSI)
 	", TI SLLZ059 erratum =3D "	__stringify(QUIRK_TI_SLLZ059)
 	", IR wake unreliable =3D "	__stringify(QUIRK_IR_WAKE)
+	", phy LCtrl timeout =3D "	__stringify(QUIRK_PHY_LCTRL_TIMEOUT)
 	")");
=20
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -2301,6 +2306,11 @@ static int ohci_enable(struct fw_card *c
 	 * TI TSB82AA2 + TSB81BA3(A) cards signal LPS enabled early but
 	 * cannot actually use the phy at that time.  These need tens of
 	 * millisecods pause between LPS write and first phy access too.
+	 *
+	 * Some LSI FW643-e2 cards (maybe older revisions too) sometimes
+	 * disable the phy-link interface if we wait much longer than the
+	 * 10 ms period which IEEE 1394 17.2.1 grants to the phy for
+	 * interface reset after LPS was raised.
 	 */
=20
 	reg_write(ohci, OHCI1394_HCControlSet,
@@ -2308,10 +2318,15 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_postedWriteEnable);
 	flush_writes(ohci);
=20
-	for (lps =3D 0, i =3D 0; !lps && i < 3; i++) {
+	if (ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT)
+		usleep_range(12500, 15000);
+	else
 		msleep(50);
+
+	for (lps =3D 0, i =3D 0; !lps && i < 150; i++) {
 		lps =3D reg_read(ohci, OHCI1394_HCControlSet) &
 		      OHCI1394_HCControl_LPS;
+		usleep_range(1000, 1500);
 	}
=20
 	if (!lps) {
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D-=3D =3D--=3D=3D
http://arcgraph.de/sr/



