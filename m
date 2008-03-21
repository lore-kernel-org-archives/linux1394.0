Date: Fri, 21 Mar 2008 15:44:46 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: agere fw323 + GOF repeaters regression
Message-ID: <20080321144446.GA14710@frolo.macqel>
References: <47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="AhhlLboLdkugWU4S"
Content-Disposition: inline
In-Reply-To: <20080317184431.GA19110@frolo.macqel>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Damien Douxchamps <ddouxcha@is.naist.jp>

--AhhlLboLdkugWU4S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I retested agere fw323 + GOF repeaters + iidc camera support in linux with
two linux versions : 2.4.21 (suse linux 9.0) and 2.6.24.

With 2.4.21, that combination worked, with 2.6.24 that does not work anymore :)
Both tests are with the old stack.

I added some debug to both drivers, too show the configuration phase of the
ohci (fw323) chip and discovered that that initialisation sequence has
changed.  A diff of both initialisation logs follows, and I have attached
the two logs to this mail.

Does someone know when and especially why that initialisation sequence has
been changed ?

diff -u ohci194.startup-ok ohci194.startup-ko

--- ohci194.startup-ok	2008-03-21 15:26:20.000000000 +0100
+++ ohci194.startup-ko	2008-03-21 15:26:20.000000000 +0100
@@ -1,15 +1,25 @@
-ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
-ohci1394: fw-host0: Unexpected PCI resource length of 1000!
-ohci1394: fw-host0: Remapped memory spaces reg 0xd089d000
+bus: 'ieee1394': registered
+device class 'ieee1394_host': registering
+device class 'ieee1394_protocol': registering
+device class 'ieee1394_node': registering
+device class 'ieee1394': registering
+bus: 'ieee1394': add driver nodemgr
+bus: 'pci': add driver ohci1394
+bus: 'pci': driver_probe_device: matched device 0000:01:04.0 with driver ohci1394
+bus: 'pci': really_probe: probing driver ohci1394 with device 0000:01:04.0
+PM: Adding info for ieee1394:fw-host0
+bus: 'ieee1394': add device fw-host0
+ohci1394: fw-host0: Remapped memory spaces reg 0xf97dc000
 ohci1394 : reg_write(HCControlSet, 10000)
 ohci1394: fw-host0: Soft reset finished
 ohci1394 : reg_write(HCControlSet, 80000)
+ohci1394 : reg_write(IntEventClear, ffffffff)
+ohci1394 : reg_write(IntMaskClear, ffffffff)
 ohci1394 : reg_write(IsoRecvIntMaskSet, ffffffff)
 ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 000000ff
-ohci1394: fw-host0: 8 iso receive contexts available
 ohci1394 : reg_write(IsoXmitIntMaskSet, ffffffff)
 ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
-ohci1394: fw-host0: 8 iso transmit contexts available
+ohci1394 : reg_write(IntEventClear, 0)
 ohci1394 : reg_write(BusOptions, e000a002)
 ohci1394 : reg_write(NodeID, ffc0)
 ohci1394 : reg_write(HCControlSet, 40000)
@@ -17,24 +27,19 @@
 ohci1394 : reg_write(LinkControlSet, 300000)
 ohci1394 : reg_write(PhyControl, 8400)
 ohci1394 : reg_write(PhyControl, 44c4)
-ohci1394 : reg_write(IntMaskClear, ffffffff)
-ohci1394 : reg_write(IntEventClear, ffffffff)
-ohci1394 : reg_write(SelfIDBuffer, 3a34000)
+ohci1394 : reg_write(SelfIDBuffer, 3390c000)
 ohci1394 : reg_write(LinkControlSet, 200)
-ohci1394 : reg_write(ConfigROMmap, 687d000)
-ohci1394: fw-host0: GUID: 0030bd00:00004300
-ohci1394 : reg_write(ConfigROMhdr, 404be20)
-ohci1394 : reg_write(LinkControlClear, 400)
+ohci1394 : reg_write(ConfigROMmap, 338f4000)
 ohci1394 : reg_write(IsoRecvIntMaskClear, ffffffff)
 ohci1394 : reg_write(IsoRecvIntEventClear, ffffffff)
 ohci1394 : reg_write(IsoXmitIntMaskClear, ffffffff)
 ohci1394 : reg_write(IsoXmitIntEventClear, ffffffff)
 ohci1394 : reg_write(AsReqRcvContextControlClear, 8000)
-ohci1394 : reg_write(AsReqRcvCommandPtr, ec20001)
+ohci1394 : reg_write(AsReqRcvCommandPtr, 338f9001)
 ohci1394 : reg_write(AsReqRcvContextControlSet, 8000)
 ohci1394: fw-host0: Receive DMA ctx=0 initialized
 ohci1394 : reg_write(AsRspRcvContextControlClear, 8000)
-ohci1394 : reg_write(AsRspRcvCommandPtr, ec25001)
+ohci1394 : reg_write(AsRspRcvCommandPtr, 338ff001)
 ohci1394 : reg_write(AsRspRcvContextControlSet, 8000)
 ohci1394: fw-host0: Receive DMA ctx=0 initialized
 ohci1394 : reg_write(AsReqTrContextControlClear, 8000)
@@ -42,15 +47,30 @@
 ohci1394 : reg_write(AsRspTrContextControlClear, 8000)
 ohci1394: fw-host0: Transmit DMA ctx=1 initialized
 ohci1394 : reg_write(AsReqFilterHiSet, 80000000)
+ohci1394 : reg_write(PhyUpperBound, 1000000)
+ohci1394: fw-host0: physUpperBoundOffset=00000000
 ohci1394 : reg_write(ATRetries, 822)
 ohci1394 : reg_write(HCControlClear, 40000000)
-ohci1394 : reg_write(IntMaskSet, 818300f3)
+ohci1394 : reg_write(IntMaskSet, 838301f3)
 ohci1394 : reg_write(HCControlSet, 20000)
-ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[fc510000-fc5107ff]  Max Packet=[2048]
-ohci1394: fw-host0: request csr_rom address: c687d000
-ieee1394: CSR: setting expire to 98, HZ=1000
-ohci1394 : reg_write(PhyControl, 8100)
-ohci1394 : reg_write(PhyControl, 417f)
+ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[3]  MMIO=[dae00000-dae007ff]  Max Packet=[2048]  IR/IT contexts=[8/8]
+ohci1394 : reg_write(PhyControl, 8200)
+ohci1394 : reg_write(PhyControl, 4700)
+ohci1394 : reg_write(PhyControl, 8800)
+ohci1394 : reg_write(PhyControl, 48f6)
+ohci1394 : reg_write(PhyControl, 4701)
+ohci1394 : reg_write(PhyControl, 8800)
+ohci1394 : reg_write(PhyControl, 48f8)
+ohci1394 : reg_write(PhyControl, 4702)
+ohci1394 : reg_write(PhyControl, 8800)
+ohci1394 : reg_write(PhyControl, 48f8)
+ieee1394: CSR: setting expire to 10, HZ=100
+driver: '0000:01:04.0': driver_bound: bound to device 'ohci1394'
+bus: 'pci': really_probe: bound device 0000:01:04.0 to driver ohci1394
+ohci1394 : reg_write(ConfigROMhdr, 404c989)
+ohci1394 : reg_write(BusOptions, e064a232)
+ohci1394 : reg_write(PhyControl, 8500)
+ohci1394 : reg_write(PhyControl, 4540)
 ohci1394 : reg_write(IntEventClear, 10010)
 ohci1394: fw-host0: IntEvent: 00030010
 ohci1394 : reg_write(IntMaskClear, 20000)
@@ -62,9 +82,9 @@
 ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
 ohci1394: fw-host0: SelfID packet 0x807f8680 received
 ieee1394: Including SelfID 0x80867f80
-ohci1394: fw-host0: SelfID packet 0x817f8c5a received
-ieee1394: Including SelfID 0x5a8c7f81
-ohci1394: fw-host0: SelfID for this node is 0x817f8c5a
+ohci1394: fw-host0: SelfID packet 0x817f8c96 received
+ieee1394: Including SelfID 0x968c7f81
+ohci1394: fw-host0: SelfID for this node is 0x817f8c96
 ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
 ieee1394: Including SelfID 0xd8c43f82
 ohci1394: fw-host0: SelfID packet 0x833fc4dc received
@@ -72,1089 +92,18 @@
 ohci1394: fw-host0: SelfID complete
 ohci1394 : reg_write(IntEventClear, 20000)
 ohci1394 : reg_write(IntMaskSet, 20000)
-ohci1394 : reg_write(AsReqFilterHiSet, ffffffff)
-ohci1394 : reg_write(AsReqFilterLoSet, ffffffff)
 ohci1394 : reg_write(PhyReqFilterHiSet, ffffffff)
 ohci1394 : reg_write(PhyReqFilterLoSet, ffffffff)
-ohci1394 : reg_write(PhyUpperBound, ffff0000)
 ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
 ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
 ohci1394 : reg_write(CSRData, fffffffe)
 ohci1394 : reg_write(CSRCompareData, ffffffff)
 ohci1394 : reg_write(CSRControl, 2)
-ieee1394: NodeMgr: Processing host reset for knodemgrd_0
+ieee1394: NodeMgr: Processing reset for host 0
 ohci1394: fw-host0: Single packet rcv'd
 ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
-raw1394: /dev/raw1394 device initialized
-ohci1394 : reg_write(IntEventClear, 0)
-ieee1394: Initiating ConfigROM request for node 0-00:1023
-ieee1394: send packet 400: ffc00140 ffc1ffff f0000400
-ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
+ieee1394: send packet at S800: ffc30140 ffc1ffff f0000408
+ohci1394: fw-host0: Inserting packet for node 0-03:1023, tlabel=0, tcode=0x4, speed=3
 ohci1394: fw-host0: Starting transmit DMA ctx=0
-ohci1394 : previous reg_write repeated 5 times
-ohci1394 : reg_write(AsReqTrCommandPtr, ec29002)
+ohci1394 : reg_write(AsReqTrCommandPtr, 3390e002)
 ohci1394 : reg_write(AsReqTrContextControlSet, 8000)

KO log stops here, but OK log goes further

Thanks for listening
-- 
Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077

--AhhlLboLdkugWU4S
Content-Type: text/x-patch; charset=us-ascii
Content-Disposition: attachment; filename="ohci1394.h.patch"


--AhhlLboLdkugWU4S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="ohci194.startup-ko"

bus: 'ieee1394': registered
device class 'ieee1394_host': registering
device class 'ieee1394_protocol': registering
device class 'ieee1394_node': registering
device class 'ieee1394': registering
bus: 'ieee1394': add driver nodemgr
bus: 'pci': add driver ohci1394
bus: 'pci': driver_probe_device: matched device 0000:01:04.0 with driver ohci1394
bus: 'pci': really_probe: probing driver ohci1394 with device 0000:01:04.0
PM: Adding info for ieee1394:fw-host0
bus: 'ieee1394': add device fw-host0
ohci1394: fw-host0: Remapped memory spaces reg 0xf97dc000
ohci1394 : reg_write(HCControlSet, 10000)
ohci1394: fw-host0: Soft reset finished
ohci1394 : reg_write(HCControlSet, 80000)
ohci1394 : reg_write(IntEventClear, ffffffff)
ohci1394 : reg_write(IntMaskClear, ffffffff)
ohci1394 : reg_write(IsoRecvIntMaskSet, ffffffff)
ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 000000ff
ohci1394 : reg_write(IsoXmitIntMaskSet, ffffffff)
ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394 : reg_write(IntEventClear, 0)
ohci1394 : reg_write(BusOptions, e000a002)
ohci1394 : reg_write(NodeID, ffc0)
ohci1394 : reg_write(HCControlSet, 40000)
ohci1394 : reg_write(LinkControlClear, ffffffff)
ohci1394 : reg_write(LinkControlSet, 300000)
ohci1394 : reg_write(PhyControl, 8400)
ohci1394 : reg_write(PhyControl, 44c4)
ohci1394 : reg_write(SelfIDBuffer, 3390c000)
ohci1394 : reg_write(LinkControlSet, 200)
ohci1394 : reg_write(ConfigROMmap, 338f4000)
ohci1394 : reg_write(IsoRecvIntMaskClear, ffffffff)
ohci1394 : reg_write(IsoRecvIntEventClear, ffffffff)
ohci1394 : reg_write(IsoXmitIntMaskClear, ffffffff)
ohci1394 : reg_write(IsoXmitIntEventClear, ffffffff)
ohci1394 : reg_write(AsReqRcvContextControlClear, 8000)
ohci1394 : reg_write(AsReqRcvCommandPtr, 338f9001)
ohci1394 : reg_write(AsReqRcvContextControlSet, 8000)
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394 : reg_write(AsRspRcvContextControlClear, 8000)
ohci1394 : reg_write(AsRspRcvCommandPtr, 338ff001)
ohci1394 : reg_write(AsRspRcvContextControlSet, 8000)
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394 : reg_write(AsReqTrContextControlClear, 8000)
ohci1394: fw-host0: Transmit DMA ctx=0 initialized
ohci1394 : reg_write(AsRspTrContextControlClear, 8000)
ohci1394: fw-host0: Transmit DMA ctx=1 initialized
ohci1394 : reg_write(AsReqFilterHiSet, 80000000)
ohci1394 : reg_write(PhyUpperBound, 1000000)
ohci1394: fw-host0: physUpperBoundOffset=00000000
ohci1394 : reg_write(ATRetries, 822)
ohci1394 : reg_write(HCControlClear, 40000000)
ohci1394 : reg_write(IntMaskSet, 838301f3)
ohci1394 : reg_write(HCControlSet, 20000)
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[3]  MMIO=[dae00000-dae007ff]  Max Packet=[2048]  IR/IT contexts=[8/8]
ohci1394 : reg_write(PhyControl, 8200)
ohci1394 : reg_write(PhyControl, 4700)
ohci1394 : reg_write(PhyControl, 8800)
ohci1394 : reg_write(PhyControl, 48f6)
ohci1394 : reg_write(PhyControl, 4701)
ohci1394 : reg_write(PhyControl, 8800)
ohci1394 : reg_write(PhyControl, 48f8)
ohci1394 : reg_write(PhyControl, 4702)
ohci1394 : reg_write(PhyControl, 8800)
ohci1394 : reg_write(PhyControl, 48f8)
ieee1394: CSR: setting expire to 10, HZ=100
driver: '0000:01:04.0': driver_bound: bound to device 'ohci1394'
bus: 'pci': really_probe: bound device 0000:01:04.0 to driver ohci1394
ohci1394 : reg_write(ConfigROMhdr, 404c989)
ohci1394 : reg_write(BusOptions, e064a232)
ohci1394 : reg_write(PhyControl, 8500)
ohci1394 : reg_write(PhyControl, 4540)
ohci1394 : reg_write(IntEventClear, 10010)
ohci1394: fw-host0: IntEvent: 00030010
ohci1394 : reg_write(IntMaskClear, 20000)
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394 : reg_write(AsReqTrContextControlClear, 8000)
ohci1394 : reg_write(AsRspTrContextControlClear, 8000)
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
ohci1394: fw-host0: SelfID packet 0x807f8680 received
ieee1394: Including SelfID 0x80867f80
ohci1394: fw-host0: SelfID packet 0x817f8c96 received
ieee1394: Including SelfID 0x968c7f81
ohci1394: fw-host0: SelfID for this node is 0x817f8c96
ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
ieee1394: Including SelfID 0xd8c43f82
ohci1394: fw-host0: SelfID packet 0x833fc4dc received
ieee1394: Including SelfID 0xdcc43f83
ohci1394: fw-host0: SelfID complete
ohci1394 : reg_write(IntEventClear, 20000)
ohci1394 : reg_write(IntMaskSet, 20000)
ohci1394 : reg_write(PhyReqFilterHiSet, ffffffff)
ohci1394 : reg_write(PhyReqFilterLoSet, ffffffff)
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
ohci1394 : reg_write(CSRData, fffffffe)
ohci1394 : reg_write(CSRCompareData, ffffffff)
ohci1394 : reg_write(CSRControl, 2)
ieee1394: NodeMgr: Processing reset for host 0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ieee1394: send packet at S800: ffc30140 ffc1ffff f0000408
ohci1394: fw-host0: Inserting packet for node 0-03:1023, tlabel=0, tcode=0x4, speed=3
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrCommandPtr, 3390e002)
ohci1394 : reg_write(AsReqTrContextControlSet, 8000)

--AhhlLboLdkugWU4S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="ohci194.startup-ok"

ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: Remapped memory spaces reg 0xd089d000
ohci1394 : reg_write(HCControlSet, 10000)
ohci1394: fw-host0: Soft reset finished
ohci1394 : reg_write(HCControlSet, 80000)
ohci1394 : reg_write(IsoRecvIntMaskSet, ffffffff)
ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 000000ff
ohci1394: fw-host0: 8 iso receive contexts available
ohci1394 : reg_write(IsoXmitIntMaskSet, ffffffff)
ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394: fw-host0: 8 iso transmit contexts available
ohci1394 : reg_write(BusOptions, e000a002)
ohci1394 : reg_write(NodeID, ffc0)
ohci1394 : reg_write(HCControlSet, 40000)
ohci1394 : reg_write(LinkControlClear, ffffffff)
ohci1394 : reg_write(LinkControlSet, 300000)
ohci1394 : reg_write(PhyControl, 8400)
ohci1394 : reg_write(PhyControl, 44c4)
ohci1394 : reg_write(IntMaskClear, ffffffff)
ohci1394 : reg_write(IntEventClear, ffffffff)
ohci1394 : reg_write(SelfIDBuffer, 3a34000)
ohci1394 : reg_write(LinkControlSet, 200)
ohci1394 : reg_write(ConfigROMmap, 687d000)
ohci1394: fw-host0: GUID: 0030bd00:00004300
ohci1394 : reg_write(ConfigROMhdr, 404be20)
ohci1394 : reg_write(LinkControlClear, 400)
ohci1394 : reg_write(IsoRecvIntMaskClear, ffffffff)
ohci1394 : reg_write(IsoRecvIntEventClear, ffffffff)
ohci1394 : reg_write(IsoXmitIntMaskClear, ffffffff)
ohci1394 : reg_write(IsoXmitIntEventClear, ffffffff)
ohci1394 : reg_write(AsReqRcvContextControlClear, 8000)
ohci1394 : reg_write(AsReqRcvCommandPtr, ec20001)
ohci1394 : reg_write(AsReqRcvContextControlSet, 8000)
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394 : reg_write(AsRspRcvContextControlClear, 8000)
ohci1394 : reg_write(AsRspRcvCommandPtr, ec25001)
ohci1394 : reg_write(AsRspRcvContextControlSet, 8000)
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394 : reg_write(AsReqTrContextControlClear, 8000)
ohci1394: fw-host0: Transmit DMA ctx=0 initialized
ohci1394 : reg_write(AsRspTrContextControlClear, 8000)
ohci1394: fw-host0: Transmit DMA ctx=1 initialized
ohci1394 : reg_write(AsReqFilterHiSet, 80000000)
ohci1394 : reg_write(ATRetries, 822)
ohci1394 : reg_write(HCControlClear, 40000000)
ohci1394 : reg_write(IntMaskSet, 818300f3)
ohci1394 : reg_write(HCControlSet, 20000)
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[fc510000-fc5107ff]  Max Packet=[2048]
ohci1394: fw-host0: request csr_rom address: c687d000
ieee1394: CSR: setting expire to 98, HZ=1000
ohci1394 : reg_write(PhyControl, 8100)
ohci1394 : reg_write(PhyControl, 417f)
ohci1394 : reg_write(IntEventClear, 10010)
ohci1394: fw-host0: IntEvent: 00030010
ohci1394 : reg_write(IntMaskClear, 20000)
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394 : reg_write(AsReqTrContextControlClear, 8000)
ohci1394 : reg_write(AsRspTrContextControlClear, 8000)
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
ohci1394: fw-host0: SelfID packet 0x807f8680 received
ieee1394: Including SelfID 0x80867f80
ohci1394: fw-host0: SelfID packet 0x817f8c5a received
ieee1394: Including SelfID 0x5a8c7f81
ohci1394: fw-host0: SelfID for this node is 0x817f8c5a
ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
ieee1394: Including SelfID 0xd8c43f82
ohci1394: fw-host0: SelfID packet 0x833fc4dc received
ieee1394: Including SelfID 0xdcc43f83
ohci1394: fw-host0: SelfID complete
ohci1394 : reg_write(IntEventClear, 20000)
ohci1394 : reg_write(IntMaskSet, 20000)
ohci1394 : reg_write(AsReqFilterHiSet, ffffffff)
ohci1394 : reg_write(AsReqFilterLoSet, ffffffff)
ohci1394 : reg_write(PhyReqFilterHiSet, ffffffff)
ohci1394 : reg_write(PhyReqFilterLoSet, ffffffff)
ohci1394 : reg_write(PhyUpperBound, ffff0000)
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
ohci1394 : reg_write(CSRData, fffffffe)
ohci1394 : reg_write(CSRCompareData, ffffffff)
ohci1394 : reg_write(CSRControl, 2)
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
raw1394: /dev/raw1394 device initialized
ohci1394 : reg_write(IntEventClear, 0)
ieee1394: Initiating ConfigROM request for node 0-00:1023
ieee1394: send packet 400: ffc00140 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394 : previous reg_write repeated 5 times
ohci1394 : reg_write(AsReqTrCommandPtr, ec29002)
ohci1394 : reg_write(AsReqTrContextControlSet, 8000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x00 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc10160 ffc00000 00000000 a3482404
ieee1394: send packet 400: ffc00540 ffc1ffff f0000404
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x01 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc10560 ffc00000 00000000 34393331
ieee1394: send packet 400: ffc00940 ffc1ffff f0000408
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=2, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x02 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc10960 ffc00000 00000000 1260ff20
ieee1394: send packet 400: ffc00d40 ffc1ffff f000040c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=3, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x03 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc10d60 ffc00000 00000000 019db000
ieee1394: send packet 400: ffc01140 ffc1ffff f0000410
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=4, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x04 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc11160 ffc00000 00000000 8d526e00
ieee1394: send packet 400: ffc01540 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=5, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x05 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc11560 ffc00000 00000000 a3482404
ieee1394: send packet 400: ffc01940 ffc1ffff f0000414
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x06 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc11960 ffc00000 00000000 0b0f0400
ieee1394: send packet 400: ffc01d40 ffc1ffff f0000418
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x07 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc11d60 ffc00000 00000000 c083000c
ieee1394: send packet 400: ffc02140 ffc1ffff f000041c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x08 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc12160 ffc00000 00000000 9db00003
ieee1394: send packet 400: ffc02540 ffc1ffff f0000420
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x09 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc12560 ffc00000 00000000 0d000081
ieee1394: send packet 400: ffc02940 ffc1ffff f0000454
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0A ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc12960 ffc00000 00000000 9b610700
ieee1394: send packet 400: ffc02d40 ffc1ffff f0000424
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0B ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc12d60 ffc00000 00000000 010000d1
ieee1394: NodeMgr: raw=0x20ff6012 irmc=0 cmc=0 isc=1 bmc=0 pmc=0 cyc_clk_acc=255 max_rec=128 gen=1 lspd=2
ieee1394: send packet 400: ffc03140 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0C ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc13160 ffc00000 00000000 a3482404
ieee1394: send packet 400: ffc03540 ffc1ffff f0000414
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0D ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc13560 ffc00000 00000000 0b0f0400
ieee1394: send packet 400: ffc03940 ffc1ffff f0000418
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0E ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc13960 ffc00000 00000000 c083000c
ieee1394: send packet 400: ffc03d40 ffc1ffff f000041c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0F ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc13d60 ffc00000 00000000 9db00003
ieee1394: send packet 400: ffc04140 ffc1ffff f0000420
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x10 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc14160 ffc00000 00000000 0d000081
ieee1394: send packet 400: ffc04540 ffc1ffff f0000454
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x11 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc14560 ffc00000 00000000 9b610700
ieee1394: send packet 400: ffc04940 ffc1ffff f0000458
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x12 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc14960 ffc00000 00000000 00000000
ieee1394: send packet 400: ffc04d40 ffc1ffff f000045c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x13 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc14d60 ffc00000 00000000 00000000
ieee1394: send packet 400: ffc05140 ffc1ffff f0000460
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x14 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc15160 ffc00000 00000000 6e696f50
ieee1394: send packet 400: ffc05540 ffc1ffff f0000464
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=21, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x15 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc15560 ffc00000 00000000 72472074
ieee1394: send packet 400: ffc05940 ffc1ffff f0000468
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=22, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x16 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc15960 ffc00000 00000000 52207965
ieee1394: send packet 400: ffc05d40 ffc1ffff f000046c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=23, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x17 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc15d60 ffc00000 00000000 61657365
ieee1394: send packet 400: ffc06140 ffc1ffff f0000470
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=24, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x18 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc16160 ffc00000 00000000 00686372
ieee1394: send packet 400: ffc06540 ffc1ffff f0000424
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=25, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x19 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc16560 ffc00000 00000000 010000d1
ieee1394: send packet 400: ffc06940 ffc1ffff f0000428
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=26, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1A ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc16960 ffc00000 00000000 f3ba0500
ohci1394 : reg_write(IntEventClear, 0)
ieee1394: send packet 400: ffc06d40 ffc1ffff f000042c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=27, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1B ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc16d60 ffc00000 00000000 2da00012
ieee1394: send packet 400: ffc07140 ffc1ffff f0000430
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=28, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1C ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc17160 ffc00000 00000000 02010013
ieee1394: send packet 400: ffc07540 ffc1ffff f0000434
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=29, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1D ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc17560 ffc00000 00000000 030000d4
ieee1394: send packet 400: ffc07940 ffc1ffff f0000438
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=30, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1E ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc17960 ffc00000 00000000 01000017
ieee1394: send packet 400: ffc07d40 ffc1ffff f000043c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=31, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1F ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc17d60 ffc00000 00000000 0e000081
ieee1394: send packet 400: ffc08140 ffc1ffff f0000474
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=32, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x20 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc18160 ffc00000 00000000 b7fa0700
ieee1394: send packet 400: ffc08540 ffc1ffff f0000428
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=33, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x21 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc18560 ffc00000 00000000 f3ba0500
ieee1394: send packet 400: ffc08940 ffc1ffff f000042c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=34, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x22 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc18960 ffc00000 00000000 2da00012
ieee1394: send packet 400: ffc08d40 ffc1ffff f0000430
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=35, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x23 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc18d60 ffc00000 00000000 02010013
ieee1394: send packet 400: ffc09140 ffc1ffff f0000434
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=36, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x24 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc19160 ffc00000 00000000 030000d4
ieee1394: send packet 400: ffc09540 ffc1ffff f0000440
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=37, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x25 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc19560 ffc00000 00000000 43e80400
ieee1394: send packet 400: ffc09940 ffc1ffff f0000444
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=38, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x26 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc19960 ffc00000 00000000 00003c40
ieee1394: send packet 400: ffc09d40 ffc1ffff f0000448
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=39, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x27 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc19d60 ffc00000 00000000 03000081
ieee1394: send packet 400: ffc0a140 ffc1ffff f000044c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=40, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x28 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1a160 ffc00000 00000000 0a000082
ieee1394: send packet 400: ffc0a540 ffc1ffff f0000450
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=41, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x29 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1a560 ffc00000 00000000 10000038
ieee1394: send packet 400: ffc0a940 ffc1ffff f0000440
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=42, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2A ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1a960 ffc00000 00000000 43e80400
ieee1394: send packet 400: ffc0ad40 ffc1ffff f0000444
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=43, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2B ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1ad60 ffc00000 00000000 00003c40
ieee1394: send packet 400: ffc0b140 ffc1ffff f0000448
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=44, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2C ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1b160 ffc00000 00000000 03000081
ieee1394: send packet 400: ffc0b540 ffc1ffff f000044c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=45, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2D ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1b560 ffc00000 00000000 0a000082
ieee1394: send packet 400: ffc0b940 ffc1ffff f0000450
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=46, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2E ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1b960 ffc00000 00000000 10000038
ieee1394: send packet 400: ffc0bd40 ffc1ffff f0000438
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=47, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2F ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1bd60 ffc00000 00000000 01000017
ieee1394: send packet 400: ffc0c140 ffc1ffff f000043c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=48, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x30 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1c160 ffc00000 00000000 0e000081
ieee1394: send packet 400: ffc0c540 ffc1ffff f0000474
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=49, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x31 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1c560 ffc00000 00000000 b7fa0700
ieee1394: send packet 400: ffc0c940 ffc1ffff f0000478
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=50, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x32 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1c960 ffc00000 00000000 00000000
ieee1394: send packet 400: ffc0cd40 ffc1ffff f000047c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=51, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x33 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1cd60 ffc00000 00000000 00000000
ieee1394: send packet 400: ffc0d140 ffc1ffff f0000480
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=52, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x34 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1d160 ffc00000 00000000 67617244
ieee1394: send packet 400: ffc0d540 ffc1ffff f0000484
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=53, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x35 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1d560 ffc00000 00000000 6c666e6f
ieee1394: send packet 400: ffc0d940 ffc1ffff f0000488
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=54, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x36 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1d960 ffc00000 00000000 44203279
ieee1394: send packet 400: ffc0dd40 ffc1ffff f000048c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=55, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x37 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1dd60 ffc00000 00000000 482d3252
ieee1394: send packet 400: ffc0e140 ffc1ffff f0000490
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=56, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x38 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=11
ieee1394: received packet: ffc1e160 ffc00000 00000000 00574249
ieee1394: NodeMgr: /sbin/hotplug add 00b09d01006e528d
ohci1394 : reg_write(IntEventClear, 0)
ieee1394: NodeMgr: /sbin/hotplug add 00b09d01006e528d
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00b09d01006e528d]
ieee1394: Initiating ConfigROM request for node 0-01:1023
ieee1394: send packet local: ffc10140 ffc1ffff f0000400
ieee1394: received packet: ffc10140 ffc1ffff f0000400
ieee1394: send packet local: ffc10160 ffc10000 00000000 20be0404
ieee1394: received packet: ffc10160 ffc10000 00000000 20be0404
ieee1394: send packet local: ffc10540 ffc1ffff f0000404
ieee1394: received packet: ffc10540 ffc1ffff f0000404
ieee1394: send packet local: ffc10560 ffc10000 00000000 34393331
ieee1394: received packet: ffc10560 ffc10000 00000000 34393331
ieee1394: send packet local: ffc10940 ffc1ffff f0000408
ieee1394: received packet: ffc10940 ffc1ffff f0000408
ieee1394: send packet local: ffc10960 ffc10000 00000000 02a000e0
ieee1394: received packet: ffc10960 ffc10000 00000000 02a000e0
ieee1394: send packet local: ffc10d40 ffc1ffff f000040c
ieee1394: received packet: ffc10d40 ffc1ffff f000040c
ieee1394: send packet local: ffc10d60 ffc10000 00000000 00bd3000
ieee1394: received packet: ffc10d60 ffc10000 00000000 00bd3000
ieee1394: send packet local: ffc11140 ffc1ffff f0000410
ieee1394: received packet: ffc11140 ffc1ffff f0000410
ieee1394: send packet local: ffc11160 ffc10000 00000000 00430000
ieee1394: received packet: ffc11160 ffc10000 00000000 00430000
ieee1394: send packet local: ffc11540 ffc1ffff f0000400
ieee1394: received packet: ffc11540 ffc1ffff f0000400
ieee1394: send packet local: ffc11560 ffc10000 00000000 20be0404
ieee1394: received packet: ffc11560 ffc10000 00000000 20be0404
ieee1394: send packet local: ffc11940 ffc1ffff f0000414
ieee1394: received packet: ffc11940 ffc1ffff f0000414
ieee1394: send packet local: ffc11960 ffc10000 00000000 fb230300
ieee1394: received packet: ffc11960 ffc10000 00000000 fb230300
ieee1394: send packet local: ffc11d40 ffc1ffff f0000418
ieee1394: received packet: ffc11d40 ffc1ffff f0000418
ieee1394: send packet local: ffc11d60 ffc10000 00000000 00000003
ieee1394: received packet: ffc11d60 ffc10000 00000000 00000003
ieee1394: send packet local: ffc12140 ffc1ffff f000041c
ieee1394: received packet: ffc12140 ffc1ffff f000041c
ieee1394: send packet local: ffc12160 ffc10000 00000000 02000081
ieee1394: received packet: ffc12160 ffc10000 00000000 02000081
ieee1394: send packet local: ffc12540 ffc1ffff f0000424
ieee1394: received packet: ffc12540 ffc1ffff f0000424
ieee1394: send packet local: ffc12560 ffc10000 00000000 ab030600
ieee1394: received packet: ffc12560 ffc10000 00000000 ab030600
ieee1394: send packet local: ffc12940 ffc1ffff f0000420
ieee1394: received packet: ffc12940 ffc1ffff f0000420
ieee1394: send packet local: ffc12960 ffc10000 00000000 c083000c
ieee1394: received packet: ffc12960 ffc10000 00000000 c083000c
ieee1394: NodeMgr: raw=0xe000a002 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=0 max_rec=2048 gen=0 lspd=2
ieee1394: send packet local: ffc12d40 ffc1ffff f0000400
ieee1394: received packet: ffc12d40 ffc1ffff f0000400
ieee1394: send packet local: ffc12d60 ffc10000 00000000 20be0404
ieee1394: received packet: ffc12d60 ffc10000 00000000 20be0404
ieee1394: send packet local: ffc13140 ffc1ffff f0000414
ieee1394: received packet: ffc13140 ffc1ffff f0000414
ieee1394: send packet local: ffc13160 ffc10000 00000000 fb230300
ieee1394: received packet: ffc13160 ffc10000 00000000 fb230300
ieee1394: send packet local: ffc13540 ffc1ffff f0000418
ieee1394: received packet: ffc13540 ffc1ffff f0000418
ieee1394: send packet local: ffc13560 ffc10000 00000000 00000003
ieee1394: received packet: ffc13560 ffc10000 00000000 00000003
ieee1394: send packet local: ffc13940 ffc1ffff f000041c
ieee1394: received packet: ffc13940 ffc1ffff f000041c
ieee1394: send packet local: ffc13960 ffc10000 00000000 02000081
ieee1394: received packet: ffc13960 ffc10000 00000000 02000081
ieee1394: send packet local: ffc13d40 ffc1ffff f0000424
ieee1394: received packet: ffc13d40 ffc1ffff f0000424
ieee1394: send packet local: ffc13d60 ffc10000 00000000 ab030600
ieee1394: received packet: ffc13d60 ffc10000 00000000 ab030600
ieee1394: send packet local: ffc14140 ffc1ffff f0000428
ieee1394: received packet: ffc14140 ffc1ffff f0000428
ieee1394: send packet local: ffc14160 ffc10000 00000000 00000000
ieee1394: received packet: ffc14160 ffc10000 00000000 00000000
ieee1394: send packet local: ffc14540 ffc1ffff f000042c
ieee1394: received packet: ffc14540 ffc1ffff f000042c
ieee1394: send packet local: ffc14560 ffc10000 00000000 00000000
ieee1394: received packet: ffc14560 ffc10000 00000000 00000000
ieee1394: send packet local: ffc14940 ffc1ffff f0000430
ieee1394: received packet: ffc14940 ffc1ffff f0000430
ieee1394: send packet local: ffc14960 ffc10000 00000000 756e694c
ieee1394: received packet: ffc14960 ffc10000 00000000 756e694c
ieee1394: send packet local: ffc14d40 ffc1ffff f0000434
ieee1394: received packet: ffc14d40 ffc1ffff f0000434
ieee1394: send packet local: ffc14d60 ffc10000 00000000 484f2078
ieee1394: received packet: ffc14d60 ffc10000 00000000 484f2078
ieee1394: send packet local: ffc15140 ffc1ffff f0000438
ieee1394: received packet: ffc15140 ffc1ffff f0000438
ieee1394: send packet local: ffc15160 ffc10000 00000000 312d4943
ieee1394: received packet: ffc15160 ffc10000 00000000 312d4943
ieee1394: send packet local: ffc15540 ffc1ffff f000043c
ieee1394: received packet: ffc15540 ffc1ffff f000043c
ieee1394: send packet local: ffc15560 ffc10000 00000000 00343933
ieee1394: received packet: ffc15560 ffc10000 00000000 00343933
ieee1394: send packet local: ffc15940 ffc1ffff f0000420
ieee1394: received packet: ffc15940 ffc1ffff f0000420
ieee1394: send packet local: ffc15960 ffc10000 00000000 c083000c
ieee1394: received packet: ffc15960 ffc10000 00000000 c083000c
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0030bd0000004300]
ieee1394: send packet 100: ffff0100 ffc1ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x00 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: send packet 100: 01800000 fe7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(PhyControl, 8100)
ohci1394 : reg_write(PhyControl, 41ff)
ohci1394 : reg_write(IntEventClear, 10010)
ohci1394: fw-host0: IntEvent: 00030010
ohci1394 : reg_write(IntMaskClear, 20000)
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394 : reg_write(AsReqTrContextControlClear, 8000)
ohci1394 : reg_write(AsRspTrContextControlClear, 8000)
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: SelfID interrupt received (phyid 3, root)
ohci1394: fw-host0: SelfID packet 0x807f8680 received
ieee1394: Including SelfID 0x80867f80
ohci1394: fw-host0: SelfID packet 0x813fc4d8 received
ieee1394: Including SelfID 0xd8c43f81
ohci1394: fw-host0: SelfID packet 0x823fc49c received
ieee1394: Including SelfID 0x9cc43f82
ohci1394: fw-host0: SelfID packet 0x837f8c5e received
ieee1394: Including SelfID 0x5e8c7f83
ohci1394: fw-host0: SelfID for this node is 0x837f8c5e
ohci1394: fw-host0: SelfID complete
ohci1394 : reg_write(IntEventClear, 20000)
ohci1394 : reg_write(IntMaskSet, 20000)
ohci1394 : reg_write(AsReqFilterHiSet, ffffffff)
ohci1394 : reg_write(AsReqFilterLoSet, ffffffff)
ohci1394 : reg_write(PhyReqFilterHiSet, ffffffff)
ohci1394 : reg_write(PhyReqFilterLoSet, ffffffff)
ohci1394 : reg_write(PhyUpperBound, ffff0000)
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC3 node_id: 0xFFC3
ohci1394: fw-host0: Cycle master enabled
ohci1394 : reg_write(LinkControlSet, 300000)
ohci1394 : reg_write(CSRData, fffffffe)
ohci1394 : reg_write(CSRCompareData, ffffffff)
ohci1394 : reg_write(CSRControl, 2)
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ohci1394 : reg_write(IntEventClear, 0)
ieee1394: Initiating ConfigROM request for node 0-00:1023
ieee1394: send packet 400: ffc0e540 ffc3ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=57, tcode=0x4, speed=2
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394 : previous reg_write repeated 5 times
ohci1394 : reg_write(AsReqTrCommandPtr, ec296c2)
ohci1394 : reg_write(AsReqTrContextControlSet, 8000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x39 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
ieee1394: received packet: ffc3e560 ffc00000 00000000 a3482404
ieee1394: send packet 400: ffc0e940 ffc3ffff f0000404
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=58, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3A ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
ieee1394: received packet: ffc3e960 ffc00000 00000000 34393331
ieee1394: send packet 400: ffc0ed40 ffc3ffff f0000408
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=59, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3B ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
ieee1394: received packet: ffc3ed60 ffc00000 00000000 1260ff20
ieee1394: send packet 400: ffc0f140 ffc3ffff f000040c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=60, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3C ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
ieee1394: received packet: ffc3f160 ffc00000 00000000 019db000
ieee1394: send packet 400: ffc0f540 ffc3ffff f0000410
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=61, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3D ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 20)
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
ieee1394: received packet: ffc3f560 ffc00000 00000000 8d526e00
ieee1394: Initiating ConfigROM request for node 0-03:1023
ieee1394: send packet local: ffc30140 ffc3ffff f0000400
ieee1394: received packet: ffc30140 ffc3ffff f0000400
ieee1394: send packet local: ffc30160 ffc30000 00000000 20be0404
ieee1394: received packet: ffc30160 ffc30000 00000000 20be0404
ieee1394: send packet local: ffc30540 ffc3ffff f0000404
ieee1394: received packet: ffc30540 ffc3ffff f0000404
ieee1394: send packet local: ffc30560 ffc30000 00000000 34393331
ieee1394: received packet: ffc30560 ffc30000 00000000 34393331
ieee1394: send packet local: ffc30940 ffc3ffff f0000408
ieee1394: received packet: ffc30940 ffc3ffff f0000408
ieee1394: send packet local: ffc30960 ffc30000 00000000 02a000e0
ieee1394: received packet: ffc30960 ffc30000 00000000 02a000e0
ieee1394: send packet local: ffc30d40 ffc3ffff f000040c
ieee1394: received packet: ffc30d40 ffc3ffff f000040c
ieee1394: send packet local: ffc30d60 ffc30000 00000000 00bd3000
ieee1394: received packet: ffc30d60 ffc30000 00000000 00bd3000
ieee1394: send packet local: ffc31140 ffc3ffff f0000410
ieee1394: received packet: ffc31140 ffc3ffff f0000410
ieee1394: send packet local: ffc31160 ffc30000 00000000 00430000
ieee1394: received packet: ffc31160 ffc30000 00000000 00430000
ieee1394: Node changed: 0-01:1023 -> 0-03:1023
ieee1394: send packet 100: ffff0500 ffc3ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ohci1394 : reg_write(IntEventClear, 0)
ieee1394: send packet 100: 03800000 fc7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394 : reg_write(AsReqTrContextControlSet, 1000)
ohci1394 : reg_write(IntEventClear, 1)
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
ohci1394 : reg_write(IntEventClear, 0)

--AhhlLboLdkugWU4S--



