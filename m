Subject: OXFW 911 Dual IDE problem
From: Patric <pakar@imperialnet.org>
Content-Type: multipart/mixed; boundary="=-Wg7nHyQi4tutw1CBDOWB"
Message-Id: <1092956837.7618.38.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 20 17:33:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-Wg7nHyQi4tutw1CBDOWB
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

Got a bugreport here about a device that seems to have problems with the
extended rom.
According to Stefan Richter this is a know problem so i'm not shure if
my assistance will be of any help.

Also, this is my first attempt at any ieee1394 stuff so i just hope you
bare with me, and that i get all the leafs and dir's corretly :D

First of all, i cannot go to an older version of the kernel than 2.6.5
due to some other hardware-problems with fans and acpi and some other
stuff.


First some information about my current setup where i have the device
working.
I'm running kernel 2.6.7 with a port of the ieee1394 drivers from 2.6.2
(only ieee1394/ohci1394/sbp2) to get my diskbox working atleast and it
seems stable aslong i dont do any hotpugging.

To reproduce this problem i just take any kernel >=2.6.5 and then load
the modules. (see attached files for logs)
It almost seems like the latest trunk driver does not detect the leaf
for the secondary drive in the external box.
Some information that might be interesting is that in windows it detects
both drives, but the secondary drive gets detected as "UNKNOWN VENDOR"
etc even thoe the rom-config on the device specifies that the devices
should report the same vendor.


HW information:
0000:02:02.0 FireWire (IEEE 1394): Texas Instruments TSB43AB21
IEEE-1394a-2000 Controller (PHY/Link)

HW/driver info on the "bad" setup with the trunk drivers:
from: /sys/bus/ieee1394/devices
0030e001e0911099-0/address:0x0000fffff0000830
0030e001e0911099-0/detach_state:0
0030e001e0911099-0/ignore_driver:0
0030e001e0911099-0/length:0
0030e001e0911099-0/model_id:0x000000
Binary file 0030e001e0911099-0/model_name_kv matches
0030e001e0911099-0/specifier_id:0x00609e
0030e001e0911099-0/version:0x010483
0030e001e0911099/bus_options:IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
LSPD(2) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
0030e001e0911099/capabilities:0x0083c0
0030e001e0911099/detach_state:0
0030e001e0911099/guid:0x0030e001e0911099
0030e001e0911099/guid_vendor_id:0x0030e0
0030e001e0911099/in_limbo:1
0030e001e0911099/nodeid:0xffc0
0030e001e0911099/tlabels_allocations:3641
0030e001e0911099/tlabels_free:64
0030e001e0911099/tlabels_mask:0x0000000000000000
0030e001e0911099/vendor_id:0x0030e0
Binary file 0030e001e0911099/vendor_name_kv matches
0030e001ee911099-0/address:0x0000fffff0000830
0030e001ee911099-0/detach_state:0
0030e001ee911099-0/ignore_driver:0
0030e001ee911099-0/length:0
0030e001ee911099-0/model_id:0x000000
Binary file 0030e001ee911099-0/model_name_kv matches
0030e001ee911099-0/specifier_id:0x00609e
0030e001ee911099-0/version:0x010483
0030e001ee911099/bus_options:IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
LSPD(2) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
0030e001ee911099/capabilities:0x0083c0
0030e001ee911099/detach_state:0
0030e001ee911099/guid:0x0030e001ee911099
0030e001ee911099/guid_vendor_id:0x0030e0
0030e001ee911099/nodeid:0xffc0
0030e001ee911099/tlabels_allocations:32120
0030e001ee911099/tlabels_free:64
0030e001ee911099/tlabels_mask:0x0000000000000000
0030e001ee911099/vendor_id:0x0030e0
Binary file 0030e001ee911099/vendor_name_kv matches
00508b08800370fe-0/address:0x0000fffff0000844
00508b08800370fe-0/detach_state:0
00508b08800370fe-0/ignore_driver:0
00508b08800370fe-0/length:0
00508b08800370fe-0/specifier_id:0x00005e
00508b08800370fe-0/version:0x000001
00508b08800370fe/bus_options:IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3)
LSPD(2) MAX_REC(2048) MAX_ROM(2) CYC_CLK_ACC(100)
00508b08800370fe/capabilities:0x0083c0
00508b08800370fe/detach_state:0
00508b08800370fe/guid:0x00508b08800370fe
00508b08800370fe/guid_vendor_id:0x00508b
00508b08800370fe/nodeid:0xffc1
00508b08800370fe/tlabels_allocations:3641
00508b08800370fe/tlabels_free:64
00508b08800370fe/tlabels_mask:0x0000000000000000
00508b08800370fe/vendor_id:0x00508b
00508b08800370fe/vendor_name_kv:Linux - ohci1394
fw-host0/detach_state:0
fw-host0/in_bus_reset:0
fw-host0/is_busmgr:0
fw-host0/is_cycmst:1
fw-host0/is_irm:1
fw-host0/is_root:1
fw-host0/node_count:2
fw-host0/nodes_active:2
fw-host0/selfid_count:2




gscanbus output of parent and child:


SelfID Info
-----------
Physical ID: 1
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: Yes
Power Class: None
Port 0: Connected to child node
Init. reset: No

CSR ROM Info
------------
GUID: 0x00508B08800370FE
Node Capabilities: 0x000083C0
Vendor ID: 0x0000508B
Unit Spec ID: 0x0000005E
Unit SW Version: 0x00000001
Model ID: 0x00000000
Nr. Textual Leafes: 1

Vendor:  COMPAQ COMPUTER CORPORATION
Textual Leafes: 
Linux - ohci1394

AV/C Subunits
-------------
N/A

gscanbus info on the box:
SelfID Info
-----------
Physical ID: 0
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: None
Port 0: Connected to parent node
Port 1: Not connected
Port 2: Not connected
Init. reset: Yes

CSR ROM Info
------------
GUID: 0x0030E001EE911099
Node Capabilities: 0x000083C0
Vendor ID: 0x000030E0
Unit Spec ID: 0x0000609E
Unit SW Version: 0x00010483
Model ID: 0x00000000
Nr. Textual Leafes: 2

Vendor:  OXFORD SEMICONDUCTOR LTD.
Textual Leafes: 
Oxford Semiconductor Ltd.        
OXFW 911

AV/C Subunits
-------------
N/A


I have also tried to get the csr_dump tool working, but it seems like
the function raw1394_new_handle_on_port() has been removed and i'm not
familiar enough with this project to rewrite the tool. That's why i dont
have a that info.. If any of you have an updated version of the tool and
that info is needed just drop me a mail with the tool and i'll reply
with that info also.


If there is any more information that might be needed just drop me a
mail and i'll get back you you with it.


And i just hope that i dont have enought spellingerrors and such in this
text... I'm a bit tired now so sleep well, and i'll hope my info helps.

/Patric


PS. I have access to the IEEE standard documents for 1394-1995
1394a-2000 where it specifies the extended rom layout and such. so if
you have any questions just drop me a mail :)
DS.

--=-Wg7nHyQi4tutw1CBDOWB
Content-Disposition: attachment; filename=ieee1394-kernel-2.6.7.driver-trunk.txt
Content-Type: text/plain; name=ieee1394-kernel-2.6.7.driver-trunk.txt
Content-Transfer-Encoding: 7bit


Non-Verbose non-working.

ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[d2007000-d20077ff]  Max Packet=[2048]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0030e001ee911099]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[00508b08800370fe]
sbp2: $Rev$ Ben Collins <bcollins@debian.org>
ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: HDS72251  Model: 6VLAT20           Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 321672960 512-byte hdwr sectors (164697 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 /dev/scsi/host2/bus0/target0/lun0: p1
Attached scsi disk sda at scsi2, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi2, channel 0, id 0, lun 0,  type 0
ieee1394: sbp2: Logged out of SBP-2 device
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0030e001ee911099]
ieee1394: Node removed: ID:BUS[0-01:1023]  GUID[00508b08800370fe]




Verbose non-working.

Aug 19 21:53:15 slicky syslog-ng[6176]: new configuration initialized
Aug 19 21:53:15 slicky syslog-ng[6176]: Changing permissions on special file /dev/tty12
Aug 19 21:53:29 slicky ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
Aug 19 21:53:29 slicky ieee1394.agent[7817]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 19 21:53:29 slicky ohci1394: fw-host0: Remapped memory spaces reg 0xe0926000
Aug 19 21:53:29 slicky ohci1394: fw-host0: Soft reset finished
Aug 19 21:53:29 slicky ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
Aug 19 21:53:29 slicky ohci1394: fw-host0: 4 iso receive contexts available
Aug 19 21:53:29 slicky ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
Aug 19 21:53:29 slicky ohci1394: fw-host0: 8 iso transmit contexts available
Aug 19 21:53:29 slicky ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 19 21:53:29 slicky ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 19 21:53:29 slicky ohci1394: fw-host0: Transmit DMA ctx=0 initialized
Aug 19 21:53:29 slicky ohci1394: fw-host0: Transmit DMA ctx=1 initialized
Aug 19 21:53:29 slicky ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[d2007000-d20077ff]  Max Packet=[2048]
Aug 19 21:53:29 slicky ieee1394: CSR: setting expire to 98, HZ=1000
Aug 19 21:53:30 slicky ohci1394: fw-host0: IntEvent: 00020010
Aug 19 21:53:30 slicky ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 19 21:53:30 slicky ohci1394: fw-host0: Cancel request received
Aug 19 21:53:30 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 19 21:53:30 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:30 slicky ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 19 21:53:30 slicky ohci1394: fw-host0: IntEvent: 00010000
Aug 19 21:53:30 slicky ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
Aug 19 21:53:30 slicky ohci1394: fw-host0: SelfID packet 0x807f8882 received
Aug 19 21:53:30 slicky ieee1394: Including SelfID 0x82887f80
Aug 19 21:53:30 slicky ohci1394: fw-host0: SelfID for this node is 0x807f8882
Aug 19 21:53:30 slicky ohci1394: fw-host0: SelfID packet 0x817f80d6 received
Aug 19 21:53:30 slicky ieee1394: Including SelfID 0xd6807f81
Aug 19 21:53:30 slicky ohci1394: fw-host0: SelfID complete
Aug 19 21:53:30 slicky ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 19 21:53:30 slicky ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Aug 19 21:53:30 slicky ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00140 ffc0ffff f0000400
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00160 ffc00000 00000000 65e20404
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00160 ffc00000 00000000 65e20404
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00540 ffc0ffff f0000404
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00540 ffc0ffff f0000404
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00940 ffc0ffff f0000408
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00940 ffc0ffff f0000408
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00960 ffc00000 00000000 32a264e0
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00960 ffc00000 00000000 32a264e0
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00d40 ffc0ffff f000040c
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc00d60 ffc00000 00000000 088b5000
Aug 19 21:53:30 slicky ieee1394: received packet: ffc00d60 ffc00000 00000000 088b5000
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc01140 ffc0ffff f0000410
Aug 19 21:53:30 slicky ieee1394: received packet: ffc01140 ffc0ffff f0000410
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc01160 ffc00000 00000000 fe700380
Aug 19 21:53:30 slicky ieee1394: received packet: ffc01160 ffc00000 00000000 fe700380
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc01550 ffc0ffff f0000400 04000000
Aug 19 21:53:30 slicky ieee1394: received packet: ffc01550 ffc0ffff f0000400 04000000
Aug 19 21:53:30 slicky ieee1394: send packet local: ffc01570 ffc00000 00000000 04000000
Aug 19 21:53:30 slicky ieee1394: received packet: ffc01570 ffc00000 00000000 04000000
Aug 19 21:53:30 slicky ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
Aug 19 21:53:30 slicky ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00508b08800370fe]
Aug 19 21:53:30 slicky ieee1394: send packet 400: ffc10140 ffc0ffff f0000400
Aug 19 21:53:30 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=0, tcode=0x4, speed=2
Aug 19 21:53:30 slicky ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 19 21:53:30 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:30 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
Aug 19 21:53:30 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x00 ack=0x14 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:30 slicky ieee1394.agent[7832]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc10540 ffc0ffff f0000400
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=1, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x01 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc00560 ffc10000 00000000 02ff3c04
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc10940 ffc0ffff f0000404
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=2, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x02 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc00960 ffc10000 00000000 34393331
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc10d40 ffc0ffff f0000408
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=3, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x03 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc00d60 ffc10000 00000000 0250ff00
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc11140 ffc0ffff f000040c
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=4, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x04 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from aking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x28 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0a160 ffc10000 00000000 00000020
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1a540 ffc0ffff f00004a0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=41, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x29 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0a560 ffc10000 00000000 93bf0400
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1a940 ffc0ffff f00004a4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=42, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0a960 ffc10000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1ad40 ffc0ffff f00004a8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=43, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0ad60 ffc10000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1b140 ffc0ffff f00004ac
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=44, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0b160 ffc10000 00000000 5746584f
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1b540 ffc0ffff f00004b0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=45, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0b560 ffc10000 00000000 31313920
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1b940 ffc0ffff f00004b4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=46, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0b960 ffc10000 00000000 984a0700
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1bd40 ffc0ffff f00004b8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=47, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0bd60 ffc10000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1c140 ffc0ffff f00004bc
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=48, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x30 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0c160 ffc10000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1c540 ffc0ffff f00004c0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=49, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x31 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0c560 ffc10000 00000000 4f46584f
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1c940 ffc0ffff f00004c4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=50, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x32 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0c960 ffc10000 00000000 49204452
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1cd40 ffc0ffff f00004c8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=51, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x33 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0cd60 ffc10000 00000000 44204544
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1d140 ffc0ffff f00004cc
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=52, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x34 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0d160 ffc10000 00000000 63697665
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1d540 ffc0ffff f00004d0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=53, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x35 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0d560 ffc10000 00000000 00000065
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1d940 ffc0ffff f00004d4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=54, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x36 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0d960 ffc10000 00000000 984a0700
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1dd40 ffc0ffff f00004d8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=55, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x37 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0dd60 ffc10000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1e140 ffc0ffff f00004dc
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=56, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x38 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0e160 ffc10000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1e540 ffc0ffff f00004e0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=57, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x39 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0e560 ffc10000 00000000 4f46584f
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1e940 ffc0ffff f00004e4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=58, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0e960 ffc10000 00000000 49204452
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1ed40 ffc0ffff f00004e8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=59, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0ed60 ffc10000 00000000 44204544
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1f140 ffc0ffff f00004ec
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=60, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0f160 ffc10000 00000000 63697665
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc1f540 ffc0ffff f00004f0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=61, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
Aug 19 21:53:31 slicky ieee1394: received packet: ffc0f560 ffc10000 00000000 00000065
Aug 19 21:53:31 slicky ieee1394: NodeMgr: raw=0x00ff5002 irmc=0 cmc=0 isc=0 bmc=0 pmc=0 cyc_clk_acc=255 max_rec=64 max_rom=4 gen=0 lspd=2
Aug 19 21:53:31 slicky ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0030e001ee911099]
Aug 19 21:53:31 slicky ieee1394: send packet 100: ffff0100 ffc0ffff f0000234 1f0000c0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=0, tcode=0x0, speed=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x00 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 19 21:53:31 slicky ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
Aug 19 21:53:31 slicky ieee1394: send packet 100: 00800000 ff7fffff
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00020010
Aug 19 21:53:31 slicky ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 19 21:53:31 slicky ohci1394: fw-host0: Cancel request received
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00010000
Aug 19 21:53:31 slicky ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
Aug 19 21:53:31 slicky ohci1394: fw-host0: SelfID packet 0x807f8096 received
Aug 19 21:53:31 slicky ieee1394: Including SelfID 0x96807f80
Aug 19 21:53:31 slicky ohci1394: fw-host0: SelfID packet 0x817f88c2 received
Aug 19 21:53:31 slicky ieee1394: Including SelfID 0xc2887f81
Aug 19 21:53:31 slicky ohci1394: fw-host0: SelfID for this node is 0x817f88c2
Aug 19 21:53:31 slicky ohci1394: fw-host0: SelfID complete
Aug 19 21:53:31 slicky ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 19 21:53:31 slicky ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
Aug 19 21:53:31 slicky ohci1394: fw-host0: Cycle master enabled
Aug 19 21:53:31 slicky ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 19 21:53:31 slicky ieee1394.agent[7846]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc01940 ffc1ffff f0000400
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x06 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc11960 ffc00000 00000000 02ff3c04
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc01d40 ffc1ffff f0000404
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x07 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc11d60 ffc00000 00000000 34393331
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc02140 ffc1ffff f0000408
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x08 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc12160 ffc00000 00000000 0250ff00
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc02540 ffc1ffff f000040c
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x09 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from hci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1bd60 ffc00000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0c140 ffc1ffff f00004a8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=48, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x30 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1c160 ffc00000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0c540 ffc1ffff f00004ac
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=49, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x31 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1c560 ffc00000 00000000 5746584f
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0c940 ffc1ffff f00004b0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=50, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x32 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1c960 ffc00000 00000000 31313920
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0cd40 ffc1ffff f00004b4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=51, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x33 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1cd60 ffc00000 00000000 984a0700
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0d140 ffc1ffff f00004b8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=52, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x34 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1d160 ffc00000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0d540 ffc1ffff f00004bc
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=53, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x35 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1d560 ffc00000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0d940 ffc1ffff f00004c0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=54, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x36 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1d960 ffc00000 00000000 4f46584f
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0dd40 ffc1ffff f00004c4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=55, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x37 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1dd60 ffc00000 00000000 49204452
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0e140 ffc1ffff f00004c8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=56, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x38 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1e160 ffc00000 00000000 44204544
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0e540 ffc1ffff f00004cc
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=57, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x39 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1e560 ffc00000 00000000 63697665
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0e940 ffc1ffff f00004d0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=58, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1e960 ffc00000 00000000 00000065
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0ed40 ffc1ffff f00004d4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=59, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1ed60 ffc00000 00000000 984a0700
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0f140 ffc1ffff f00004d8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=60, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1f160 ffc00000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0f540 ffc1ffff f00004dc
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=61, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1f560 ffc00000 00000000 00000000
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0f940 ffc1ffff f00004e0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=62, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1f960 ffc00000 00000000 4f46584f
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc0fd40 ffc1ffff f00004e4
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=63, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1fd60 ffc00000 00000000 49204452
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc00140 ffc1ffff f00004e8
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x00 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10160 ffc00000 00000000 44204544
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc00540 ffc1ffff f00004ec
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x01 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10560 ffc00000 00000000 63697665
Aug 19 21:53:31 slicky ieee1394: send packet 400: ffc00940 ffc1ffff f00004f0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=2, tcode=0x4, speed=2
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x02 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:31 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10960 ffc00000 00000000 00000065
Aug 19 21:53:31 slicky ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc1f940 ffc1ffff f0000400
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1f940 ffc1ffff f0000400
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc1f960 ffc10000 00000000 65e20404
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1f960 ffc10000 00000000 65e20404
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc1fd40 ffc1ffff f0000404
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1fd40 ffc1ffff f0000404
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc1fd60 ffc10000 00000000 34393331
Aug 19 21:53:31 slicky ieee1394: received packet: ffc1fd60 ffc10000 00000000 34393331
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10140 ffc1ffff f0000408
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10140 ffc1ffff f0000408
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10160 ffc10000 00000000 32a264e0
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10160 ffc10000 00000000 32a264e0
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10540 ffc1ffff f000040c
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10540 ffc1ffff f000040c
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10560 ffc10000 00000000 088b5000
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10560 ffc10000 00000000 088b5000
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10940 ffc1ffff f0000410
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10940 ffc1ffff f0000410
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10960 ffc10000 00000000 fe700380
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10960 ffc10000 00000000 fe700380
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10d50 ffc1ffff f0000400 04000000
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10d50 ffc1ffff f0000400 04000000
Aug 19 21:53:31 slicky ieee1394: send packet local: ffc10d70 ffc10000 00000000 04000000
Aug 19 21:53:31 slicky ieee1394: received packet: ffc10d70 ffc10000 00000000 04000000
Aug 19 21:53:31 slicky ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Aug 19 21:53:31 slicky ieee1394: send packet 100: ffff0500 ffc1ffff f0000234 1f0000c0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1, tcode=0x0, speed=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 19 21:53:31 slicky ieee1394: send packet 100: 01800000 fe7fffff
Aug 19 21:53:31 slicky ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:31 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:31 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:53:31 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 19 21:53:31 slicky ieee1394.agent[7860]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 19 21:53:31 slicky sbp2: $Rev$ Ben Collins <bcollins@debian.org>
Aug 19 21:53:31 slicky ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
Aug 19 21:53:31 slicky scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Aug 19 21:53:32 slicky ieee1394: send packet 400: ffc00d10 ffc1ffff f0030000 00080000
Aug 19 21:53:32 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=3, tcode=0x1, speed=2
Aug 19 21:53:32 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x03 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:32 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=27
Aug 19 21:53:32 slicky ieee1394: received packet: ffc10d20 ffc00000 00000000
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:53:32 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=27
Aug 19 21:53:32 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:53:32 slicky ieee1394: sbp2: Logged into SBP-2 device
Aug 19 21:53:32 slicky ieee1394: send packet 400: ffc01100 ffc1ffff f0000210 0f000000
Aug 19 21:53:32 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=4, tcode=0x0, speed=2
Aug 19 21:53:32 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x04 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:32 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:32 slicky ieee1394: received packet: ffc11120 ffc00000 00000000
Aug 19 21:53:32 slicky ieee1394: send packet 400: ffc01500 ffc1ffff f0100004 0f000000
Aug 19 21:53:32 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=5, tcode=0x0, speed=2
Aug 19 21:53:32 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x05 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:32 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:32 slicky ieee1394: received packet: ffc11520 ffc00000 00000000
Aug 19 21:53:32 slicky ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Aug 19 21:53:32 slicky ieee1394: send packet 400: ffc01910 ffc1ffff f0100008 00080000
Aug 19 21:53:32 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x1, speed=2
Aug 19 21:53:32 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:32 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:32 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:32 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x06 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc11920 ffc00000 00000000
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:53:33 slicky Vendor: HDS72251  Model: 6VLAT20           Rev:     
Aug 19 21:53:33 slicky Type:   Direct-Access                      ANSI SCSI revision: 06
Aug 19 21:53:33 slicky ieee1394: send packet 400: ffc01d10 ffc1ffff f0100008 00080000
Aug 19 21:53:33 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x1, speed=2
Aug 19 21:53:33 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x07 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc11d20 ffc00000 00000000
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:53:33 slicky ieee1394: send packet 400: ffc02110 ffc1ffff f0100008 00080000
Aug 19 21:53:33 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x1, speed=2
Aug 19 21:53:33 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:33 slicky scsi.agent[7890]: disk at /devices/pci0000:00/0000:00:1e.0/0000:02:02.0/fw-host0/0030e001ee911099/0030e001ee911099-0/host1/1:0:0:0
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x08 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc12120 ffc00000 00000000
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:53:33 slicky SCSI device sda: 321672960 512-byte hdwr sectors (164697 MB)
Aug 19 21:53:33 slicky ieee1394: send packet 400: ffc02510 ffc1ffff f0100008 00080000
Aug 19 21:53:33 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x1, speed=2
Aug 19 21:53:33 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x09 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc12520 ffc00000 00000000
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=36 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00100000
Aug 19 21:53:33 slicky sda: asking for cache data failed
Aug 19 21:53:33 slicky sda: assuming drive cache: write through
Aug 19 21:53:33 slicky /dev/scsi/host1/bus0/target0/lun0:<7>ieee1394: send packet 400: ffc02910 ffc1ffff f0100008 00080000
Aug 19 21:53:33 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x1, speed=2
Aug 19 21:53:33 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x0A ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc12920 ffc00000 00000000
Aug 19 21:53:33 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:53:33 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:53:33 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:53:33 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=28
Aug 19 21:53:33 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:53:33 slicky p1
Aug 19 21:53:33 slicky Attached scsi disk sda at scsi1, channel 0, id 0, lun 0
Aug 19 21:53:33 slicky Attached scsi generic sg0 at scsi1, channel 0, id 0, lun 0,  type 0
Aug 19 21:54:46 slicky ieee1394: send packet 400: ffc02d10 ffc1ffff f0030000 00080000
Aug 19 21:54:46 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x1, speed=2
Aug 19 21:54:46 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:54:46 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:54:46 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:54:46 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x0B ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:54:46 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:54:46 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:54:46 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:54:46 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=37
Aug 19 21:54:46 slicky ieee1394: received packet: ffc12d20 ffc00000 00000000
Aug 19 21:54:46 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:54:46 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:54:46 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:54:46 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=37
Aug 19 21:54:46 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:54:46 slicky ieee1394: sbp2: Logged out of SBP-2 device
Aug 19 21:54:54 slicky ieee1394: NodeMgr: Exiting thread
Aug 19 21:54:54 slicky ieee1394: Node removed: ID:BUS[0-01:1023]  GUID[00508b08800370fe]
Aug 19 21:54:54 slicky ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0030e001ee911099]
Aug 19 21:54:54 slicky ohci1394: fw-host0: Soft reset finished
Aug 19 21:54:54 slicky ohci1394: fw-host0: Freeing dma_rcv_ctx 0
Aug 19 21:54:54 slicky ohci1394: fw-host0: Freeing dma_rcv_ctx 0
Aug 19 21:54:54 slicky ohci1394: fw-host0: Freeing dma_trm_ctx 0
Aug 19 21:54:54 slicky ohci1394: fw-host0: Freeing dma_trm_ctx 1

--=-Wg7nHyQi4tutw1CBDOWB
Content-Disposition: attachment; filename=ieee1394-kernel-2.6.7.driver.2.6.2-port.txt
Content-Type: text/plain; name=ieee1394-kernel-2.6.7.driver.2.6.2-port.txt
Content-Transfer-Encoding: 7bit

Without debug:

ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[d2007000-d20077ff]  Max Packet=[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00508b08800370fe]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0030e001ee911099]
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: HDS72251  Model: 6VLAT20           Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 321672960 512-byte hdwr sectors (164697 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 /dev/scsi/host2/bus0/target0/lun0: p1
Attached scsi disk sda at scsi2, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi2, channel 0, id 0, lun 0,  type 0
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: HDS72251  Model: 6VLAT20           Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sdb: 321672960 512-byte hdwr sectors (164697 MB)
sdb: asking for cache data failed
sdb: assuming drive cache: write through
 /dev/scsi/host2/bus0/target1/lun0: p1
Attached scsi disk sdb at scsi2, channel 0, id 1, lun 0
Attached scsi generic sg1 at scsi2, channel 0, id 1, lun 0,  type 0



With Debug:

Aug 19 21:38:36 slicky syslog-ng[6186]: new configuration initialized
Aug 19 21:38:36 slicky syslog-ng[6186]: Changing permissions on special file /dev/tty12
Aug 19 21:39:00 slicky ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
Aug 19 21:39:00 slicky ohci1394: fw-host0: Remapped memory spaces reg 0xe091c000
Aug 19 21:39:00 slicky ohci1394: fw-host0: Soft reset finished
Aug 19 21:39:00 slicky ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
Aug 19 21:39:00 slicky ohci1394: fw-host0: 4 iso receive contexts available
Aug 19 21:39:00 slicky ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
Aug 19 21:39:00 slicky ohci1394: fw-host0: 8 iso transmit contexts available
Aug 19 21:39:00 slicky ohci1394: fw-host0: GUID: 00508b08:800370fe
Aug 19 21:39:00 slicky ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 19 21:39:00 slicky ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 19 21:39:00 slicky ohci1394: fw-host0: Transmit DMA ctx=0 initialized
Aug 19 21:39:00 slicky ohci1394: fw-host0: Transmit DMA ctx=1 initialized
Aug 19 21:39:00 slicky ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[d2007000-d20077ff]  Max Packet=[2048]
Aug 19 21:39:00 slicky ohci1394: fw-host0: request csr_rom address: d9563000
Aug 19 21:39:00 slicky ieee1394: CSR: setting expire to 98, HZ=1000
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00020010
Aug 19 21:39:00 slicky ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 19 21:39:00 slicky ohci1394: fw-host0: Cancel request received
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00010000
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID packet 0x807f8882 received
Aug 19 21:39:00 slicky ieee1394: Including SelfID 0x82887f80
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID for this node is 0x807f8882
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID packet 0x817f80d6 received
Aug 19 21:39:00 slicky ieee1394: Including SelfID 0xd6807f81
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID complete
Aug 19 21:39:00 slicky ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 19 21:39:00 slicky ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Aug 19 21:39:00 slicky ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 19 21:39:00 slicky ieee1394: Initiating ConfigROM request for node 0-00:1023
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00140 ffc0ffff f0000400
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00160 ffc00000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00160 ffc00000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00540 ffc0ffff f0000404
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00540 ffc0ffff f0000404
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00940 ffc0ffff f0000408
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00940 ffc0ffff f0000408
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00960 ffc00000 00000000 02a000e0
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00960 ffc00000 00000000 02a000e0
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00d40 ffc0ffff f000040c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc00d60 ffc00000 00000000 088b5000
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00d60 ffc00000 00000000 088b5000
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01140 ffc0ffff f0000410
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01140 ffc0ffff f0000410
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01160 ffc00000 00000000 fe700380
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01160 ffc00000 00000000 fe700380
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01540 ffc0ffff f0000400
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01540 ffc0ffff f0000400
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01560 ffc00000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01560 ffc00000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01940 ffc0ffff f0000414
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01940 ffc0ffff f0000414
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01960 ffc00000 00000000 760f0300
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01960 ffc00000 00000000 760f0300
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01d40 ffc0ffff f0000418
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01d40 ffc0ffff f0000418
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc01d60 ffc00000 00000000 28000803
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01d60 ffc00000 00000000 28000803
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc02140 ffc0ffff f000041c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02140 ffc0ffff f000041c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc02160 ffc00000 00000000 02000081
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02160 ffc00000 00000000 02000081
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc02540 ffc0ffff f0000424
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02540 ffc0ffff f0000424
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc02560 ffc00000 00000000 ab030600
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02560 ffc00000 00000000 ab030600
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc02940 ffc0ffff f0000420
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02940 ffc0ffff f0000420
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc02960 ffc00000 00000000 c083000c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02960 ffc00000 00000000 c083000c
Aug 19 21:39:00 slicky ieee1394: NodeMgr: raw=0xe000a002 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=0 max_rec=2048 gen=0 lspd=2
Aug 19 21:39:00 slicky ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00508b08800370fe]
Aug 19 21:39:00 slicky ieee1394: Initiating ConfigROM request for node 0-01:1023
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc10140 ffc0ffff f0000400
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=0, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x00 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00160 ffc10000 00000000 02ff3c04
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc10540 ffc0ffff f0000404
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=1, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x01 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00560 ffc10000 00000000 34393331
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc10940 ffc0ffff f0000408
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=2, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x02 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00960 ffc10000 00000000 0250ff00
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc10d40 ffc0ffff f000040c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=3, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x03 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc00d60 ffc10000 00000000 01e03000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc11140 ffc0ffff f0000410
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=4, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x04 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01160 ffc10000 00000000 991091ee
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc11540 ffc0ffff f0000400
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=5, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x05 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01560 ffc10000 00000000 02ff3c04
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc11940 ffc0ffff f0000414
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=6, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x06 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01960 ffc10000 00000000 611f0600
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc11d40 ffc0ffff f0000418
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=7, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x07 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc01d60 ffc10000 00000000 c083000c
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc12140 ffc0ffff f000041c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=8, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x08 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02160 ffc10000 00000000 e0300003
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc12540 ffc0ffff f0000420
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=9, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x09 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02560 ffc10000 00000000 14000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc12940 ffc0ffff f0000470
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=10, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02960 ffc10000 00000000 9b010b00
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc12d40 ffc0ffff f0000424
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=11, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc02d60 ffc10000 00000000 11f90004
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc13140 ffc0ffff f0000428
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=12, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc03160 ffc10000 00000000 1e000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc13540 ffc0ffff f000042c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=13, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=1
Aug 19 21:39:00 slicky ieee1394: received packet: ffc03560 ffc10000 00000000 010000d1
Aug 19 21:39:00 slicky ieee1394: NodeMgr: raw=0x00ff5002 irmc=0 cmc=0 isc=0 bmc=0 pmc=0 cyc_clk_acc=255 max_rec=64 gen=0 lspd=2
Aug 19 21:39:00 slicky ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0030e001ee911099]
Aug 19 21:39:00 slicky ieee1394: send packet 100: ffff0100 ffc0ffff f0000234 1f0000c0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=0, tcode=0x0, speed=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x00 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 19 21:39:00 slicky ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
Aug 19 21:39:00 slicky ieee1394: send packet 100: 00800000 ff7fffff
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00020010
Aug 19 21:39:00 slicky ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 19 21:39:00 slicky ohci1394: fw-host0: Cancel request received
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00010000
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID packet 0x807f8096 received
Aug 19 21:39:00 slicky ieee1394: Including SelfID 0x96807f80
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID packet 0x817f88c2 received
Aug 19 21:39:00 slicky ieee1394: Including SelfID 0xc2887f81
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID for this node is 0x817f88c2
Aug 19 21:39:00 slicky ohci1394: fw-host0: SelfID complete
Aug 19 21:39:00 slicky ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 19 21:39:00 slicky ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
Aug 19 21:39:00 slicky ohci1394: fw-host0: Cycle master enabled
Aug 19 21:39:00 slicky ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 19 21:39:00 slicky ieee1394: Initiating ConfigROM request for node 0-00:1023
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc02d40 ffc1ffff f0000400
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc12d60 ffc00000 00000000 02ff3c04
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03140 ffc1ffff f0000404
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13160 ffc00000 00000000 34393331
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03540 ffc1ffff f0000408
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13560 ffc00000 00000000 0250ff00
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03940 ffc1ffff f000040c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13960 ffc00000 00000000 01e03000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03d40 ffc1ffff f0000410
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13d60 ffc00000 00000000 991091ee
Aug 19 21:39:00 slicky ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Aug 19 21:39:00 slicky ieee1394: Initiating ConfigROM request for node 0-01:1023
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc13940 ffc1ffff f0000400
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13940 ffc1ffff f0000400
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc13960 ffc10000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13960 ffc10000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc13d40 ffc1ffff f0000404
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13d40 ffc1ffff f0000404
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc13d60 ffc10000 00000000 34393331
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13d60 ffc10000 00000000 34393331
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14140 ffc1ffff f0000408
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14140 ffc1ffff f0000408
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14160 ffc10000 00000000 02a000e0
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14160 ffc10000 00000000 02a000e0
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14540 ffc1ffff f000040c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14540 ffc1ffff f000040c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14560 ffc10000 00000000 088b5000
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14560 ffc10000 00000000 088b5000
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14940 ffc1ffff f0000410
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14940 ffc1ffff f0000410
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14960 ffc10000 00000000 fe700380
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14960 ffc10000 00000000 fe700380
Aug 19 21:39:00 slicky ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Aug 19 21:39:00 slicky ieee1394: send packet 100: ffff0500 ffc1ffff f0000234 1f0000c0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1, tcode=0x0, speed=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 19 21:39:00 slicky ieee1394: send packet 100: 01800000 fe7fffff
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14d40 ffc1ffff f0000400
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14d40 ffc1ffff f0000400
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc14d60 ffc10000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14d60 ffc10000 00000000 05770404
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15140 ffc1ffff f0000414
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15140 ffc1ffff f0000414
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15160 ffc10000 00000000 760f0300
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15160 ffc10000 00000000 760f0300
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15540 ffc1ffff f0000418
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15540 ffc1ffff f0000418
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15560 ffc10000 00000000 28000803
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15560 ffc10000 00000000 28000803
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15940 ffc1ffff f000041c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15940 ffc1ffff f000041c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15960 ffc10000 00000000 02000081
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15960 ffc10000 00000000 02000081
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15d40 ffc1ffff f0000424
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15d40 ffc1ffff f0000424
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc15d60 ffc10000 00000000 ab030600
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15d60 ffc10000 00000000 ab030600
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16140 ffc1ffff f0000428
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16140 ffc1ffff f0000428
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16160 ffc10000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16160 ffc10000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16540 ffc1ffff f000042c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16540 ffc1ffff f000042c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16560 ffc10000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16560 ffc10000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16940 ffc1ffff f0000430
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16940 ffc1ffff f0000430
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16960 ffc10000 00000000 756e694c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16960 ffc10000 00000000 756e694c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16d40 ffc1ffff f0000434
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16d40 ffc1ffff f0000434
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc16d60 ffc10000 00000000 484f2078
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16d60 ffc10000 00000000 484f2078
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc17140 ffc1ffff f0000438
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17140 ffc1ffff f0000438
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc17160 ffc10000 00000000 312d4943
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17160 ffc10000 00000000 312d4943
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc17540 ffc1ffff f000043c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17540 ffc1ffff f000043c
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc17560 ffc10000 00000000 00343933
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17560 ffc10000 00000000 00343933
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc17940 ffc1ffff f0000420
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17940 ffc1ffff f0000420
Aug 19 21:39:00 slicky ieee1394: send packet local: ffc17960 ffc10000 00000000 c083000c
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17960 ffc10000 00000000 c083000c
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04140 ffc1ffff f0000400
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x10 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14160 ffc00000 00000000 02ff3c04
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04540 ffc1ffff f0000414
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x11 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14560 ffc00000 00000000 611f0600
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04940 ffc1ffff f0000418
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x12 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14960 ffc00000 00000000 c083000c
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04d40 ffc1ffff f000041c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x13 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14d60 ffc00000 00000000 e0300003
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc05140 ffc1ffff f0000420
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x14 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15160 ffc00000 00000000 14000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc05540 ffc1ffff f0000470
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=21, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x15 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15560 ffc00000 00000000 9b010b00
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc05940 ffc1ffff f0000474
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=22, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x16 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15960 ffc00000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc05d40 ffc1ffff f0000478
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=23, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x17 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15d60 ffc00000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc06140 ffc1ffff f000047c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=24, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x18 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16160 ffc00000 00000000 6f66784f
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc06540 ffc1ffff f0000480
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=25, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x19 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16560 ffc00000 00000000 53206472
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc06940 ffc1ffff f0000484
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=26, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16960 ffc00000 00000000 63696d65
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc06d40 ffc1ffff f0000488
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=27, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc16d60 ffc00000 00000000 75646e6f
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc07140 ffc1ffff f000048c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=28, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17160 ffc00000 00000000 726f7463
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc07540 ffc1ffff f0000490
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=29, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17560 ffc00000 00000000 64744c20
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc07940 ffc1ffff f0000494
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=30, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17960 ffc00000 00000000 2020202e
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc07d40 ffc1ffff f0000498
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=31, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc17d60 ffc00000 00000000 20202020
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc08140 ffc1ffff f000049c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=32, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x20 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc18160 ffc00000 00000000 00000020
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc08540 ffc1ffff f0000424
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=33, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x21 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc18560 ffc00000 00000000 11f90004
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc08940 ffc1ffff f0000428
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=34, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x22 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc18960 ffc00000 00000000 1e000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc08d40 ffc1ffff f000042c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=35, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x23 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc18d60 ffc00000 00000000 010000d1
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc09140 ffc1ffff f0000430
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=36, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x24 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc19160 ffc00000 00000000 09d50f00
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc09540 ffc1ffff f0000434
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=37, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x25 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc19560 ffc00000 00000000 9e600012
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc09940 ffc1ffff f0000438
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=38, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x26 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc19960 ffc00000 00000000 83040113
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc09d40 ffc1ffff f000043c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=39, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x27 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc19d60 ffc00000 00000000 3700003c
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0a140 ffc1ffff f0000440
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=40, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x28 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1a160 ffc00000 00000000 00c00054
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0a540 ffc1ffff f0000444
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=41, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x29 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3ed packet: ffc1a960 ffc00000 00000000 9e600038
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0ad40 ffc1ffff f000044c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=43, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1ad60 ffc00000 00000000 d8040139
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0b140 ffc1ffff f0000450
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=44, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1b160 ffc00000 00000000 0000003b
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0b540 ffc1ffff f0000454
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=45, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky eceived packet: ffc1bd60 ffc00000 00000000 00000017
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0c140 ffc1ffff f0000460
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=48, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x30 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-hostohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1c160 ffc00000 00000000 15000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0c540 ffc1ffff f00004b4
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=49, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x31 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1c560 ffc00000 00000000 984a0700
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0c940 ffc1ffff f0000464
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=50, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x32 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-: received packet: ffc1d560 ffc00000 00000000 984a0700
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0d940 ffc1ffff f0000430
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=54, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x36 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1d960 ffc00000 00000000 09d50f00
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0dd40 ffc1ffff f0000434
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=55, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x37 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1dd60 ffc00000 00000000 9e600012
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0e140 ffc1ffff f0000438
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=56, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x38 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw: rece06>ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1ed60 ffc00000 00000000 083c003a
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0f140 ffc1ffff f0000448
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=60, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1f160 ffc00000 00000000 9e600038
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0f540 ffc1ffff f000044c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=61, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1f560 ffc00000 00000000 d8040139
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc0f940 ffc1ffff f0000450
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=62, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky unparseable log message: "<0: Got reqTxComplete interrupt status=0x00008052"
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc1fd60 ffc00000 00000000 0300003d
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc00140 ffc1ffff f0000458
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x00 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc10160 ffc00000 00000000 00004e14
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc00540 ffc1ffff f000045c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x01 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc10560 ffc00000 00000000 00000017
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc00940 ffc1ffff f0000460
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=2, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x02 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc10960 ffc00000 00000000 15000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc00d40 ffc1ffff f00004b4
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=3, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x03 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc10d60 ffc00000 00000000 984a0700
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc01140 ffc1ffff f00004b8
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=4, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x04 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc11160 ffc00000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc01540 ffc1ffff f00004bc
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=5, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x05 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc11560 ffc00000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc01940 ffc1ffff f00004c0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x06 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc11960 ffc00000 00000000 4f46584f
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc01d40 ffc1ffff f00004c4
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x07 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc11d60 ffc00000 00000000 49204452
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc02140 ffc1ffff f00004c8
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x08 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc12160 ffc00000 00000000 44204544
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc02540 ffc1ffff f00004cc
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x09 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc12560 ffc00000 00000000 63697665
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc02940 ffc1ffff f00004d0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc12960 ffc00000 00000000 00000065
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc02d40 ffc1ffff f0000464
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc12d60 ffc00000 00000000 01004e14
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03140 ffc1ffff f0000468
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13160 ffc00000 00000000 00000017
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03540 ffc1ffff f000046c
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13560 ffc00000 00000000 1a000081
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03940 ffc1ffff f00004d4
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13960 ffc00000 00000000 984a0700
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc03d40 ffc1ffff f00004d8
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc13d60 ffc00000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04140 ffc1ffff f00004dc
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x10 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14160 ffc00000 00000000 00000000
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04540 ffc1ffff f00004e0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x11 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14560 ffc00000 00000000 4f46584f
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04940 ffc1ffff f00004e4
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x12 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14960 ffc00000 00000000 49204452
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc04d40 ffc1ffff f00004e8
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x13 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc14d60 ffc00000 00000000 44204544
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc05140 ffc1ffff f00004ec
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x14 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15160 ffc00000 00000000 63697665
Aug 19 21:39:00 slicky ieee1394: send packet 400: ffc05540 ffc1ffff f00004f0
Aug 19 21:39:00 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=21, tcode=0x4, speed=2
Aug 19 21:39:00 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x15 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 19 21:39:00 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:00 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:00 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:00 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=3
Aug 19 21:39:00 slicky ieee1394: received packet: ffc15560 ffc00000 00000000 00000065
Aug 19 21:39:00 slicky sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
Aug 19 21:39:00 slicky ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
Aug 19 21:39:00 slicky scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Aug 19 21:39:01 slicky ieee1394: send packet 400: ffc05910 ffc1ffff f0030000 00080000
Aug 19 21:39:01 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=22, tcode=0x1, speed=2
Aug 19 21:39:01 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:01 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:01 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:01 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x16 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:01 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:01 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:01 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:01 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=12
Aug 19 21:39:01 slicky ieee1394: received packet: ffc15920 ffc00000 00000000
Aug 19 21:39:01 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:01 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:01 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:01 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=12
Aug 19 21:39:01 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:39:02 slicky ieee1394: sbp2: Logged into SBP-2 device
Aug 19 21:39:02 slicky ieee1394: send packet 400: ffc05d00 ffc1ffff f0000210 0f000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=23, tcode=0x0, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x17 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc15d20 ffc00000 00000000
Aug 19 21:39:02 slicky ieee1394: send packet 400: ffc06100 ffc1ffff f0100004 0f000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=24, tcode=0x0, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x18 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc16120 ffc00000 00000000
Aug 19 21:39:02 slicky ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Aug 19 21:39:02 slicky ieee1394: send packet 400: ffc06510 ffc1ffff f0100008 00080000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=25, tcode=0x1, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x19 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc16520 ffc00000 00000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:39:02 slicky Vendor: HDS72251  Model: 6VLAT20           Rev:     
Aug 19 21:39:02 slicky Type:   Direct-Access                      ANSI SCSI revision: 06
Aug 19 21:39:02 slicky ieee1394: send packet 400: ffc06910 ffc1ffff f0100008 00080000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=26, tcode=0x1, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x1A ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc16920 ffc00000 00000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:39:02 slicky ieee1394: send packet 400: ffc06d10 ffc1ffff f0100008 00080000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=27, tcode=0x1, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x1B ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc16d20 ffc00000 00000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:39:02 slicky SCSI device sda: 321672960 512-byte hdwr sectors (164697 MB)
Aug 19 21:39:02 slicky ieee1394: send packet 400: ffc07110 ffc1ffff f0100008 00080000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=28, tcode=0x1, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x1C ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc17120 ffc00000 00000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=36 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00100000
Aug 19 21:39:02 slicky sda: asking for cache data failed
Aug 19 21:39:02 slicky sda: assuming drive cache: write through
Aug 19 21:39:02 slicky /dev/scsi/host1/bus0/target0/lun0:<7>ieee1394: send packet 400: ffc07510 ffc1ffff f0100008 00080000
Aug 19 21:39:02 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=29, tcode=0x1, speed=2
Aug 19 21:39:02 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x1D ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc17520 ffc00000 00000000
Aug 19 21:39:02 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:02 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:02 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:02 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=13
Aug 19 21:39:02 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 19 21:39:02 slicky p1
Aug 19 21:39:02 slicky Attached scsi disk sda at scsi1, channel 0, id 0, lun 0
Aug 19 21:39:02 slicky Attached scsi generic sg0 at scsi1, channel 0, id 0, lun 0,  type 0
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc07910 ffc1ffff f0030000 00080000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=30, tcode=0x1, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x1E ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=21
Aug 19 21:39:03 slicky ieee1394: received packet: ffc17920 ffc00000 00000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=21
Aug 19 21:39:03 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000020 00080000
Aug 19 21:39:03 slicky scsi.agent[9906]: disk at /devices/platform/host1/1:0:0:0
Aug 19 21:39:03 slicky ieee1394: sbp2: Logged into SBP-2 device
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc07d00 ffc1ffff f0000210 0f000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=31, tcode=0x0, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x1F ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc17d20 ffc00000 00000000
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc08100 ffc1ffff f0110004 0f000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=32, tcode=0x0, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x20 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc18120 ffc00000 00000000
Aug 19 21:39:03 slicky ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc08510 ffc1ffff f0110008 00080000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=33, tcode=0x1, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x21 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc18520 ffc00000 00000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000020 00080000
Aug 19 21:39:03 slicky Vendor: HDS72251  Model: 6VLAT20           Rev:     
Aug 19 21:39:03 slicky Type:   Direct-Access                      ANSI SCSI revision: 06
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc08910 ffc1ffff f0110008 00080000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=34, tcode=0x1, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x22 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc18920 ffc00000 00000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000020 00080000
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc08d10 ffc1ffff f0110008 00080000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=35, tcode=0x1, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x23 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc18d20 ffc00000 00000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000020 00080000
Aug 19 21:39:03 slicky SCSI device sdb: 321672960 512-byte hdwr sectors (164697 MB)
Aug 19 21:39:03 slicky ieee1394: send packet 400: ffc09110 ffc1ffff f0110008 00080000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=36, tcode=0x1, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x24 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc19120 ffc00000 00000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=36 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000020 00100000
Aug 19 21:39:03 slicky sdb: asking for cache data failed
Aug 19 21:39:03 slicky sdb: assuming drive cache: write through
Aug 19 21:39:03 slicky /dev/scsi/host1/bus0/target1/lun0:<7>ieee1394: send packet 400: ffc09510 ffc1ffff f0110008 00080000
Aug 19 21:39:03 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=37, tcode=0x1, speed=2
Aug 19 21:39:03 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x25 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc19520 ffc00000 00000000
Aug 19 21:39:03 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 19 21:39:03 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 19 21:39:03 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 19 21:39:03 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=22
Aug 19 21:39:03 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000020 00080000
Aug 19 21:39:03 slicky p1
Aug 19 21:39:03 slicky Attached scsi disk sdb at scsi1, channel 0, id 1, lun 0
Aug 19 21:39:03 slicky Attached scsi generic sg1 at scsi1, channel 0, id 1, lun 0,  type 0
Aug 19 21:39:04 slicky scsi.agent[9938]: disk at /devices/platform/host1/1:0:1:0

--=-Wg7nHyQi4tutw1CBDOWB--




