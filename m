Subject: Datatransfer with SBP2 dieing
From: Matthias =?ISO-8859-1?Q?Bl=E4sing?= <mblaesing@gmx.de>
Content-Type: multipart/mixed; boundary="=-ofpy2RIBuTv2pKcdHeuq"
Message-Id: <1086162592.2365.5.camel@defiant>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  2 00:51:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-ofpy2RIBuTv2pKcdHeuq
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Hey,

i tested the last trunk.tar.gz from yesterday to get my external dvd
burner to work. Before this release the burner always got an "login
timeout" from SBP2, now after I remove the device from the firewire bus
and reconnect, I gets correctly recognised.

I can then mount the device, do an ls on it, transfer single mp3s, but
if I try to transfer larger amounts of data, the device seems to die.

I attached the kernel log of the prozess. And now I will comment what
happend at spezific lines.

  1- 25: USB2/Firewire Combo PCMCIA Card is inserted
26- 35: Device is plugged in the first time
36- 49: Device is unplugged and connected again
50    : Mount of Device
51-201: While trying to copy an mp3 file (finally cp dies)

I also attached the output of gscanbus after the second plugin.

It's an Oxford 911 combinend with an Cypress USB2 Chipset for the USB2
part. But neight works correctly. (Actually I have to say under linux,
unter Windows XP the reading works as expected)

I tried a CD-ROM and a DVD-Burner in the case an both didn't work as
expected.

If you need more information I would be glad to assist. But please tell
me how. I really want to make the burner work.

Thanks in advance

Matthias

PS: I am not subscribed to linux1394-devel so please CC me!
-- 
Matthias Bläsing
ICQ: 84617206       AIM: linuxfun81    MSN: linuxfun@hotmail.com

In a world without walls and fences, who needs windows and gates?

--=-ofpy2RIBuTv2pKcdHeuq
Content-Disposition: attachment; filename=kern.log
Content-Type: text/x-log; name=kern.log; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Jun  2 09:21:06 defiant kernel: ehci_hcd 0000:02:00.3: ALi Corporation USB 2.0 Controller
Jun  2 09:21:06 defiant kernel: ehci_hcd 0000:02:00.3: irq 9, pci mem d10de800
Jun  2 09:21:06 defiant kernel: ohci_hcd: 2004 Feb 02 USB 1.1 'Open' Host Controller (OHCI) Driver (PCI)
Jun  2 09:21:06 defiant kernel: ohci_hcd: block sizes: ed 64 td 64
Jun  2 09:21:06 defiant kernel: ehci_hcd 0000:02:00.3: new USB bus registered, assigned bus number 2
Jun  2 09:21:06 defiant kernel: ehci_hcd 0000:02:00.3: USB 2.0 enabled, EHCI 1.00, driver 2003-Dec-29
Jun  2 09:21:06 defiant kernel: hub 2-0:1.0: USB hub found
Jun  2 09:21:06 defiant kernel: hub 2-0:1.0: 6 ports detected
Jun  2 09:21:06 defiant kernel: ieee1394: Initialized config rom entry `ip1394'
Jun  2 09:21:07 defiant kernel: PCI: Enabling device 0000:02:00.0 (0000 -> 0002)
Jun  2 09:21:07 defiant kernel: ohci_hcd 0000:02:00.0: ALi Corporation USB 1.1 Controller
Jun  2 09:21:08 defiant kernel: ohci_hcd 0000:02:00.0: irq 9, pci mem d10ba000
Jun  2 09:21:08 defiant kernel: ohci_hcd 0000:02:00.0: new USB bus registered, assigned bus number 3
Jun  2 09:21:08 defiant kernel: hub 3-0:1.0: USB hub found
Jun  2 09:21:08 defiant kernel: hub 3-0:1.0: 2 ports detected
Jun  2 09:21:08 defiant kernel: PCI: Enabling device 0000:02:00.1 (0000 -> 0002)
Jun  2 09:21:08 defiant kernel: ohci_hcd 0000:02:00.1: ALi Corporation USB 1.1 Controller (#2)
Jun  2 09:21:08 defiant kernel: ohci_hcd 0000:02:00.1: irq 9, pci mem d1250000
Jun  2 09:21:08 defiant kernel: ohci_hcd 0000:02:00.1: new USB bus registered, assigned bus number 4
Jun  2 09:21:08 defiant kernel: hub 4-0:1.0: USB hub found
Jun  2 09:21:08 defiant kernel: hub 4-0:1.0: 2 ports detected
Jun  2 09:21:08 defiant kernel: ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
Jun  2 09:21:09 defiant kernel: PCI: Enabling device 0000:02:00.4 (0000 -> 0002)
Jun  2 09:21:09 defiant kernel: PCI: Setting latency timer of device 0000:02:00.4 to 64
Jun  2 09:21:09 defiant kernel: ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[9]  MMIO=[10802000-108027ff]  Max Packet=[2048]
Jun  2 09:21:09 defiant kernel: ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0090e639000000e2]
Jun  2 09:21:09 defiant kernel: ip1394: $Rev$ Ben Collins <bcollins@debian.org>
Jun  2 09:21:09 defiant kernel: ip1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
Jun  2 09:22:48 defiant kernel: ieee1394: Error parsing configrom for node 0-01:1023
Jun  2 09:22:58 defiant kernel: ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0030e006500523ec]
Jun  2 09:22:58 defiant kernel: sbp2: $Rev$ Ben Collins <bcollins@debian.org>
Jun  2 09:22:58 defiant kernel: ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
Jun  2 09:22:58 defiant kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
Jun  2 09:22:58 defiant kernel: ieee1394: sbp2: sbp2_firmware_revision = 38
Jun  2 09:23:04 defiant kernel: ieee1394: Node suspended: ID:BUS[0-01:1023]  GUID[0030e006500523ec]
Jun  2 09:23:20 defiant kernel: ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
Jun  2 09:23:20 defiant kernel: sbp2: probe of 0030e006500523ec-0 failed with error -16
Jun  2 09:23:20 defiant kernel: ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Jun  2 09:23:20 defiant kernel: ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[0030e006500523ec]
Jun  2 09:23:20 defiant kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Jun  2 09:23:20 defiant kernel: scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Jun  2 09:23:20 defiant kernel: ieee1394: sbp2: sbp2_firmware_revision = 38
Jun  2 09:23:21 defiant kernel: ieee1394: sbp2: Logged into SBP-2 device
Jun  2 09:23:21 defiant kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Jun  2 09:23:21 defiant kernel:   Vendor: HL-DT-ST  Model: DVDRAM GSA-4082B  Rev: A204
Jun  2 09:23:21 defiant kernel:   Type:   CD-ROM                             ANSI SCSI revision: 02
Jun  2 09:23:21 defiant kernel: Attached scsi generic sg0 at scsi1, channel 0, id 0, lun 0,  type 5
Jun  2 09:23:22 defiant kernel: sr0: scsi3-mmc drive: 62x/62x writer dvd-ram cd/rw xa/form2 cdda tray
Jun  2 09:23:22 defiant kernel: Attached scsi CD-ROM sr0 at scsi1, channel 0, id 0, lun 0
Jun  2 09:23:50 defiant kernel: ISO 9660 Extensions: RRIP_1991A
Jun  2 09:24:40 defiant kernel: ieee1394: sbp2: aborting sbp2 command
Jun  2 09:24:40 defiant kernel: 0x28 00 00 06 68 8e 00 00 02 00 
Jun  2 09:24:50 defiant kernel: ieee1394: sbp2: aborting sbp2 command
Jun  2 09:24:50 defiant kernel: 0x00 00 00 00 00 00 
Jun  2 09:24:50 defiant kernel: ieee1394: sbp2: reset requested
Jun  2 09:24:50 defiant kernel: ieee1394: sbp2: Generating sbp2 fetch agent reset
Jun  2 09:25:00 defiant kernel: ieee1394: sbp2: aborting sbp2 command
Jun  2 09:25:00 defiant kernel: 0x00 00 00 00 00 00 
Jun  2 09:25:00 defiant kernel: ieee1394: sbp2: reset requested
Jun  2 09:25:00 defiant kernel: ieee1394: sbp2: Generating sbp2 fetch agent reset
Jun  2 09:25:20 defiant kernel: ieee1394: sbp2: aborting sbp2 command
Jun  2 09:25:20 defiant kernel: 0x00 00 00 00 00 00 
Jun  2 09:25:20 defiant kernel: ieee1394: sbp2: reset requested
Jun  2 09:25:20 defiant kernel: ieee1394: sbp2: Generating sbp2 fetch agent reset
Jun  2 09:25:40 defiant kernel: ieee1394: sbp2: aborting sbp2 command
Jun  2 09:25:40 defiant kernel: 0x00 00 00 00 00 00 
Jun  2 09:25:40 defiant kernel: scsi: Device offlined - not ready after error recovery: host 1 channel 0 id 0 lun 0
Jun  2 09:25:40 defiant kernel: SCSI error : <1 0 0 0> return code = 0x50000
Jun  2 09:25:40 defiant kernel: end_request: I/O error, dev sr0, sector 1679928
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419982
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419983
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419984
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419985
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419986
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419987
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419988
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419989
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419990
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419991
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419992
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419993
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419994
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419995
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419996
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419997
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419998
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419999
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420000
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420001
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420002
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420003
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420004
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420005
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420006
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420007
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420008
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420009
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420010
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420011
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420012
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420013
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420014
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420015
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420016
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420017
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420018
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420019
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420020
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420021
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420022
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420023
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420024
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420025
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420026
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420027
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420028
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420029
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420030
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420031
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420032
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420033
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420034
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420035
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420036
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420037
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420038
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420039
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420040
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420041
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420042
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420043
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420044
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420045
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420046
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420047
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420048
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420049
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420050
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420051
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420052
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420053
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420054
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420055
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420056
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420057
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420058
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420059
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420060
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420061
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420062
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420063
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420064
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420065
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420066
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 420067
Jun  2 09:25:41 defiant kernel: scsi1 (0:0): rejecting I/O to offline device
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419982
Jun  2 09:25:41 defiant kernel: Buffer I/O error on device sr0, logical block 419983

--=-ofpy2RIBuTv2pKcdHeuq
Content-Disposition: attachment; filename=oxford.txt
Content-Type: text/plain; name=oxford.txt; charset=iso-8859-1
Content-Transfer-Encoding: 7bit

SelfID Info
-----------
Physical ID: 1
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: None
Port 0: Connected to child node
Port 1: Not connected
Init. reset: Yes

CSR ROM Info
------------
GUID: 0x0030E006500523EC
Node Capabilities: 0x000083C0
Vendor ID: 0x000030E0
Unit Spec ID: 0x0000609E
Unit SW Version: 0x00010483
Model ID: 0x00000001
Nr. Textual Leafes: 2

Vendor:  OXFORD SEMICONDUCTOR LTD.
Textual Leafes: 
Oxford Semiconductor Ltd.   
OXFW911 

AV/C Subunits
-------------
N/A


--=-ofpy2RIBuTv2pKcdHeuq--





