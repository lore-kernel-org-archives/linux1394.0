From: Jeff Hansen <x@jeffhansen.com>
Reply-To: Jeff Hansen <x@jeffhansen.com>
Subject: PL3507 and 2.6.14
Message-ID: <Pine.LNX.4.64.0601102048320.8624@ren>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 10 20:00:01 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I just bought an IO Gear ION External Hard Drive, and unfortunately it 
uses the PL3507 chip for its USB and Firewire interfaces.  I upgraded the 
firmware on the chip to the latest (it has a date of November 2005), but 
to no avail on the IEEE 1394 interface.  It works fine with USB 2, but I 
get the following messages when using IEEE 1394.

If anyone could give any pointers or any particular firmware versions that 
work, I'd really appreciate it.  I'd love to help, but I've never delved 
into the ieee1394 code, just USB code mostly.  I started to debug it, but 
my system does a hard lock up (i.e. caps lock stops working) half of the 
time when I plug the drive in.

I'm using Gentoo with Linux 2.6.14.2 and Low-Latency Desktop Pre-emption. 
Does turning off pre-emption help when talking to this chip?

-Jeff Hansen
x@jeffhansen.com

ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0011060000009a9a]
ohci1394: fw-host0: ohci_iso_recv_init: packet-per-buffer mode, DMA buffer is 16 pages (65536 bytes), using 16 blocks, buf_stride 4096, block_irq_interval 1
sbp2: $Rev: 1334 $ Ben Collins <bcollins@debian.org>
ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
ieee1394: sbp2: Try serialize_io=0 for better performance
ohci1394: fw-host0: IntEvent: 00020010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: IntEvent: 00010000
ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
ohci1394: fw-host0: SelfID packet 0x807f8956 received
ieee1394: Including SelfID 0x56897f80
ohci1394: fw-host0: SelfID for this node is 0x807f8956
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ieee1394: send packet at S100: ffff0900 ffc0ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=2, tcode=0x0, speed=0
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=2 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ieee1394: send packet local: ffc01540 ffc0ffff f0000400
ieee1394: received packet: ffc01540 ffc0ffff f0000400
ieee1394: send packet local: ffc01560 ffc00000 00000000 95480404
ieee1394: received packet: ffc01560 ffc00000 00000000 95480404
ieee1394: send packet local: ffc01940 ffc0ffff f0000404
ieee1394: received packet: ffc01940 ffc0ffff f0000404
ieee1394: send packet local: ffc01960 ffc00000 00000000 34393331
ieee1394: received packet: ffc01960 ffc00000 00000000 34393331
ieee1394: send packet local: ffc01d40 ffc0ffff f0000408
ieee1394: received packet: ffc01d40 ffc0ffff f0000408
ieee1394: send packet local: ffc01d60 ffc00000 00000000 32a264e0
ieee1394: received packet: ffc01d60 ffc00000 00000000 32a264e0
ieee1394: send packet local: ffc02140 ffc0ffff f000040c
ieee1394: received packet: ffc02140 ffc0ffff f000040c
ieee1394: send packet local: ffc02160 ffc00000 00000000 00061100
ieee1394: received packet: ffc02160 ffc00000 00000000 00061100
ieee1394: send packet local: ffc02540 ffc0ffff f0000410
ieee1394: received packet: ffc02540 ffc0ffff f0000410
ieee1394: send packet local: ffc02560 ffc00000 00000000 9a9a0000
ieee1394: received packet: ffc02560 ffc00000 00000000 9a9a0000
ieee1394: send packet local: ffc02950 ffc0ffff f0000400 04000000
ieee1394: received packet: ffc02950 ffc0ffff f0000400 04000000
ieee1394: send packet local: ffc02970 ffc00000 00000000 04000000
ieee1394: received packet: ffc02970 ffc00000 00000000 04000000
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ohci1394: fw-host0: IntEvent: 00020010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ohci1394: fw-host0: IntEvent: 00010000
ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
ohci1394: fw-host0: SelfID packet 0x807f8994 received
ieee1394: Including SelfID 0x94897f80
ohci1394: fw-host0: SelfID for this node is 0x807f8994
ohci1394: fw-host0: SelfID is inconsistent [0x817f8036/0x3f803fc9]
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: SelfIDs failed root check
ieee1394: Error in SelfID stage, resetting
ohci1394: fw-host0: IntEvent: 00030010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
ohci1394: fw-host0: SelfID packet 0x807f8996 received
ieee1394: Including SelfID 0x96897f80
ohci1394: fw-host0: SelfID for this node is 0x807f8996
ohci1394: fw-host0: SelfID packet 0x817f8070 received
ieee1394: Including SelfID 0x70807f81
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ieee1394: send packet at S100: ffff0d00 ffc0ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3, tcode=0x0, speed=0
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=3 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ieee1394: send packet at S400: ffc11d40 ffc0ffff f0000408
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=7, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x0000801D
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=7 ack=0x1D spd=0 data=0x00000000 ctx=0
ieee1394: impossible ack_data_error from node 65473 (tcode 4)
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: send packet at S100: 00800000 ff7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
ohci1394: fw-host0: IntEvent: 00030010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
ohci1394: fw-host0: SelfID packet 0x807f8060 received
ieee1394: Including SelfID 0x60807f80
ohci1394: fw-host0: SelfID packet 0x817f89d6 received
ieee1394: Including SelfID 0xd6897f81
ohci1394: fw-host0: SelfID for this node is 0x817f89d6
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
ohci1394: fw-host0: Cycle master enabled
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ieee1394: send packet at S100: ffff1100 ffc1ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=4, tcode=0x0, speed=0
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=4 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ieee1394: send packet at S100: 01800000 fe7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
ieee1394: send packet at S400: ffc02d40 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x0000801D
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=11 ack=0x1D spd=0 data=0x00000000 ctx=0
ieee1394: impossible ack_data_error from node 65472 (tcode 4)
ieee1394: send packet at S400: ffc03140 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=12 ack=0x12 spd=0 data=0x00000000 ctx=0
ieee1394: send packet at S400: ffc03540 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=13 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=13
ieee1394: received packet: ffc13560 ffc00000 00000000 a7852404
ieee1394: send packet at S400: ffc03940 ffc1ffff f0000404
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=14 ack=0x12 spd=0 data=0x00000000 ctx=0
ieee1394: send packet at S400: ffc03d40 ffc1ffff f0000404
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=15 ack=0x12 spd=0 data=0x00000000 ctx=0
ieee1394: send packet at S400: ffc04140 ffc1ffff f0000404
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=16 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=16
ieee1394: received packet: ffc14160 ffc00000 00000000 34393331
ieee1394: send packet at S400: ffc04540 ffc1ffff f0000408
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=17 ack=0x12 spd=0 data=0x00000000 ctx=0
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=17
ieee1394: received packet: ffc14560 ffc00000 00000000 0050ff00
ieee1394: send packet at S400: ffc04940 ffc1ffff f000040c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=18 ack=0x12 spd=0 data=0x00000000 ctx=0
ieee1394: send packet at S400: ffc04d40 ffc1ffff f000040c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=19 ack=0x12 spd=0 data=0x00000000 ctx=0
ieee1394: send packet at S400: ffc05140 ffc1ffff f000040c
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=20 ack=0x12 spd=0 data=0x00000000 ctx=0
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: send packet local: ffc12140 ffc1ffff f0000400
ieee1394: received packet: ffc12140 ffc1ffff f0000400
ieee1394: send packet local: ffc12160 ffc10000 00000000 95480404
ieee1394: received packet: ffc12160 ffc10000 00000000 95480404
ieee1394: send packet local: ffc12540 ffc1ffff f0000404
ieee1394: received packet: ffc12540 ffc1ffff f0000404
ieee1394: send packet local: ffc12560 ffc10000 00000000 34393331
ieee1394: received packet: ffc12560 ffc10000 00000000 34393331
ieee1394: send packet local: ffc12940 ffc1ffff f0000408
ieee1394: received packet: ffc12940 ffc1ffff f0000408
ieee1394: send packet local: ffc12960 ffc10000 00000000 32a264e0
ieee1394: received packet: ffc12960 ffc10000 00000000 32a264e0
ieee1394: send packet local: ffc12d40 ffc1ffff f000040c
ieee1394: received packet: ffc12d40 ffc1ffff f000040c
ieee1394: send packet local: ffc12d60 ffc10000 00000000 00061100
ieee1394: received packet: ffc12d60 ffc10000 00000000 00061100
ieee1394: send packet local: ffc13140 ffc1ffff f0000410
ieee1394: received packet: ffc13140 ffc1ffff f0000410
ieee1394: send packet local: ffc13160 ffc10000 00000000 9a9a0000
ieee1394: received packet: ffc13160 ffc10000 00000000 9a9a0000
ieee1394: send packet local: ffc13550 ffc1ffff f0000400 04000000
ieee1394: received packet: ffc13550 ffc1ffff f0000400 04000000
ieee1394: send packet local: ffc13570 ffc10000 00000000 04000000
ieee1394: received packet: ffc13570 ffc10000 00000000 04000000
ieee1394: Node changed: 0-00:1023 -> 0-01:1023



