MIME-Version: 1.0
Message-ID: <17160.11321.601780.451363@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: connecting two linux boxes with firewire
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 21 00:25:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, scjody@steamballoon.com

Connecting two Linux boxes with firewire doesn't seem to work with the
current kernel source (Linus' git tree as of today, i.e. 2.6.13-rc6+.)
The two machines are a dual G5 powermac and a G4 powerbook.

The reason I want to do this is so that I can poke around in the G5's
memory after it has crashed.  The G5 is running a ppc64 kernel, and I
have limited it to 2GB of RAM, so the IOMMU isn't being used.  I have
done this before using a dual G4 powermac and an older G4 powerbook
successfully.

However, in this case, as soon as I plug in the firewire cable between
the two machines, I get a never-ending series of messages logged.
(This is with both kernels still running, i.e. the G5 hasn't crashed
at this point.)  On the G5 I get:

ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...

over and over again.  On the G4 powerbook I turned on the verbose
debugging, and there I get the messages listed below.

It seems strange that the firewire stack would complain about the
other node not being 1394a-2000 compliant, when it's the same
implementation on both ends.

Before I dive into the code, is it obvious to someone what the problem
is?  Both machines can talk to a hard disk over firewire quite
happily.

Thanks,
Paul.

Aug 21 14:45:36 dorrigo kernel: ohci1394: $Rev: 1299 $ Ben Collins <bcollins@debian.org>
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Unexpected PCI resource length of 1000!
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Remapped memory spaces reg 0xf223c000
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Soft reset finished
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 000000ff
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: 8 iso receive contexts available
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: 8 iso transmit contexts available
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Transmit DMA ctx=0 initialized
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: Transmit DMA ctx=1 initialized
Aug 21 14:45:36 dorrigo kernel: ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[40]  MMIO=[f5000000-f50007ff]  Max Packet=[4096]
Aug 21 14:45:36 dorrigo kernel: ieee1394: CSR: setting expire to 10, HZ=100
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00030010
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Cancel request received
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x807fcc56 received
Aug 21 14:45:37 dorrigo kernel: ieee1394: Including SelfID 0x807fcc56
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: SelfID for this node is 0x807fcc56
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: SelfID complete
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 21 14:45:37 dorrigo kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Aug 21 14:45:37 dorrigo kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Single packet rcv'd
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00140 ffc0ffff f0000400
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00160 ffc00000 00000000 040403cb
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00160 ffc00000 00000000 040403cb
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00540 ffc0ffff f0000404
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00540 ffc0ffff f0000404
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00560 ffc00000 00000000 31333934
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00560 ffc00000 00000000 31333934
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00940 ffc0ffff f0000408
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00940 ffc0ffff f0000408
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00960 ffc00000 00000000 e064b233
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00960 ffc00000 00000000 e064b233
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00d40 ffc0ffff f000040c
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc00d60 ffc00000 00000000 000d93ff
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc00d60 ffc00000 00000000 000d93ff
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc01140 ffc0ffff f0000410
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc01140 ffc0ffff f0000410
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc01160 ffc00000 00000000 feb44116
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc01160 ffc00000 00000000 feb44116
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc01550 ffc0ffff f0000400 04000000
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc01550 ffc0ffff f0000400 04000000
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet local: ffc01570 ffc00000 00000000 04000000
Aug 21 14:45:37 dorrigo kernel: ieee1394: received packet: ffc01570 ffc00000 00000000 04000000
Aug 21 14:45:37 dorrigo kernel: ieee1394: NodeMgr: raw=0xe064b233 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=4096 max_rom=1024 gen=3 lspd=3
Aug 21 14:45:37 dorrigo kernel: ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000d93fffeb44116]
Aug 21 14:45:37 dorrigo kernel: ieee1394: send packet 100: ffff0100 ffc0ffff f0000234 c000001f
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=0, tcode=0x0, speed=0
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 21 14:45:37 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00020010
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Cancel request received
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Single packet rcv'd
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Single packet rcv'd
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00010000
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x807fcc64 received
Aug 21 14:46:02 dorrigo kernel: ieee1394: Including SelfID 0x807fcc64
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID for this node is 0x807fcc64
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x817fcc76 received
Aug 21 14:46:02 dorrigo kernel: ieee1394: Including SelfID 0x817fcc76
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID complete
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 21 14:46:02 dorrigo kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC0
Aug 21 14:46:02 dorrigo kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00800000
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: OHCI1394_cycleInconsistent
Aug 21 14:46:02 dorrigo kernel: ieee1394: send packet 100: ffc10140 ffc0ffff f0000234
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=0, tcode=0x4, speed=3
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0 ack=0x3 spd=0 data=0x00000000 ctx=0
Aug 21 14:46:02 dorrigo kernel: ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
Aug 21 14:46:02 dorrigo kernel: ieee1394: send packet 100: 00800000 ff7fffff
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00030010
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Cancel request received
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x807fcc64 received
Aug 21 14:46:02 dorrigo kernel: ieee1394: Including SelfID 0x807fcc64
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x817fcc76 received
Aug 21 14:46:02 dorrigo kernel: ieee1394: Including SelfID 0x817fcc76
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID for this node is 0x817fcc76
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: SelfID complete
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 21 14:46:02 dorrigo kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Cycle master enabled
Aug 21 14:46:02 dorrigo kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Single packet rcv'd
Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 21 14:46:03 dorrigo kernel: ieee1394: send packet 100: ffc01940 ffc1ffff f0000400
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x4, speed=3
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=6 ack=0x3 spd=0 data=0x00000000 ctx=0
Aug 21 14:46:03 dorrigo kernel: ieee1394: send packet 100: ffc01d40 ffc1ffff f0000400
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x4, speed=3
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=7 ack=0x3 spd=0 data=0x00000000 ctx=0
Aug 21 14:46:03 dorrigo kernel: ieee1394: send packet 100: ffc02140 ffc1ffff f0000400
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x4, speed=3
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
Aug 21 14:46:03 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=8 ack=0x3 spd=0 data=0x00000000 ctx=0
Aug 21 14:46:04 dorrigo kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc10540 ffc1ffff f0000400
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc10540 ffc1ffff f0000400
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc10560 ffc10000 00000000 040403cb
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc10560 ffc10000 00000000 040403cb
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc10940 ffc1ffff f0000404
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc10940 ffc1ffff f0000404
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc10960 ffc10000 00000000 31333934
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc10960 ffc10000 00000000 31333934
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc10d40 ffc1ffff f0000408
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc10d40 ffc1ffff f0000408
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc10d60 ffc10000 00000000 e064b233
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc10d60 ffc10000 00000000 e064b233
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc11140 ffc1ffff f000040c
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc11140 ffc1ffff f000040c
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc11160 ffc10000 00000000 000d93ff
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc11160 ffc10000 00000000 000d93ff
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc11540 ffc1ffff f0000410
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc11540 ffc1ffff f0000410
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc11560 ffc10000 00000000 feb44116
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc11560 ffc10000 00000000 feb44116
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc11950 ffc1ffff f0000400 04000000
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc11950 ffc1ffff f0000400 04000000
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet local: ffc11970 ffc10000 00000000 04000000
Aug 21 14:46:04 dorrigo kernel: ieee1394: received packet: ffc11970 ffc10000 00000000 04000000
Aug 21 14:46:04 dorrigo kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet 100: ffff0500 ffc1ffff f0000234 c000001f
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1, tcode=0x0, speed=0
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=1 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 21 14:46:04 dorrigo kernel: ieee1394: send packet 100: 01800000 fe7fffff
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00000001
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 21 14:46:04 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00020010
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: Cancel request received
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: Single packet rcv'd
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: IntEvent: 00010000
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x807fcc64 received
Aug 21 14:46:05 dorrigo kernel: ieee1394: Including SelfID 0x807fcc64
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: SelfID for this node is 0x807fcc64
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: SelfID packet 0x817fcc76 received
Aug 21 14:46:05 dorrigo kernel: ieee1394: Including SelfID 0x817fcc76
Aug 21 14:46:05 dorrigo kernel: ohci1394: fw-host0: SelfID complete

... and so on and on.



