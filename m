Subject: Re: ohci1394: no interrupt on iso receive
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
In-Reply-To: <200406031234.i53CYlCh023763@einhorn.in-berlin.de>
References: <200406031234.i53CYlCh023763@einhorn.in-berlin.de>
Message-Id: <1086331447.10442.5.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  3 23:45:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

OK. I test a little bit around. The problem is always there. 

To verify it isnt a hardware problem i tried another FW-A card with
another phy/link chip. The problem is the same. 

I also tried 2.4 kernel and the latest cvs for 2.6...

these are the commands i does:

modprobe ieee1394
modprobe ohci1394
modprobe raw1394
dumpiso 
>send a ctrl+c to dumpiso to close it

I paste the output of dmesg for this commands with debugging enabled at
bottom. As you can see at the bottom. The card generates the int after i
closed dumpiso and of this the channel listening is disabled... this is
really strange!

Can somebody try to do the same as i to verify the problem?

------------ 
ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1193 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Remapped memory spaces reg 0xf0baf000
ohci1394: fw-host0: Soft reset finished
ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
ohci1394: fw-host0: 4 iso receive contexts available
ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394: fw-host0: 8 iso transmit contexts available
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Transmit DMA ctx=0 initialized
ohci1394: fw-host0: Transmit DMA ctx=1 initialized
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[10] 
MMIO=[f1800000-f18007ff]  Max Packet=[2048]
ieee1394: CSR: setting expire to 98, HZ=1000
ohci1394: fw-host0: IntEvent: 00020010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: IntEvent: 00010000
ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
ohci1394: fw-host0: SelfID packet 0x807f8c5a received
ieee1394: Including SelfID 0x5a8c7f80
ohci1394: fw-host0: SelfID for this node is 0x807f8c5a
ohci1394: fw-host0: SelfID packet 0x817fc0d4 received
ieee1394: Including SelfID 0xd4c07f81
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ...
irm_id: 0xFFC0 node_id: 0xFFC0
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ieee1394: send packet local: ffc00140 ffc0ffff f0000400
ieee1394: received packet: ffc00140 ffc0ffff f0000400
ieee1394: send packet local: ffc00160 ffc00000 00000000 06e20404
ieee1394: received packet: ffc00160 ffc00000 00000000 06e20404
ieee1394: send packet local: ffc00540 ffc0ffff f0000404
ieee1394: received packet: ffc00540 ffc0ffff f0000404
ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
ieee1394: send packet local: ffc00940 ffc0ffff f0000408
ieee1394: received packet: ffc00940 ffc0ffff f0000408
ieee1394: send packet local: ffc00960 ffc00000 00000000 32a264e0
ieee1394: received packet: ffc00960 ffc00000 00000000 32a264e0
ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
ieee1394: received packet: ffc00d40 ffc0ffff f000040c
ieee1394: send packet local: ffc00d60 ffc00000 00000000 00b70100
ieee1394: received packet: ffc00d60 ffc00000 00000000 00b70100
ieee1394: send packet local: ffc01140 ffc0ffff f0000410
ieee1394: received packet: ffc01140 ffc0ffff f0000410
ieee1394: send packet local: ffc01160 ffc00000 00000000 380d0100
ieee1394: received packet: ffc01160 ffc00000 00000000 380d0100
ieee1394: send packet local: ffc01550 ffc0ffff f0000400 04000000
ieee1394: received packet: ffc01550 ffc0ffff f0000400 04000000
ieee1394: send packet local: ffc01570 ffc00000 00000000 04000000
ieee1394: received packet: ffc01570 ffc00000 00000000 04000000
ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0
cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0001b70000010d38]
ieee1394: send packet 400: ffc10140 ffc0ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=0,
tcode=0x4, speed=2
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x00 ack=0x14
spd=2 data=0x00000000 ctx=0
ieee1394: send packet 400: ffc10540 ffc0ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=1,
tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x01 ack=0x14
spd=2 data=0x00000000 ctx=0
ieee1394: send packet 400: ffc10940 ffc0ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=2,
tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x02 ack=0x14
spd=2 data=0x00000000 ctx=0
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: send packet 100: ffff0100 ffc0ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=0,
tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x00
ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: send packet 100: 00800000 ff7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0,
tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11
spd=0 data=0x00000000 ctx=0
ohci1394: fw-host0: IntEvent: 00020010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ohci1394: fw-host0: IntEvent: 00010000
ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
ohci1394: fw-host0: SelfID packet 0x807fc094 received
ieee1394: Including SelfID 0x94c07f80
ohci1394: fw-host0: SelfID packet 0x817f8c5e received
ieee1394: Including SelfID 0x5e8c7f81
ohci1394: fw-host0: SelfID for this node is 0x817f8c5e
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ...
irm_id: 0xFFC1 node_id: 0xFFC1
ohci1394: fw-host0: Cycle master enabled
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ieee1394: send packet 400: ffc01940 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6,
tcode=0x4, speed=2
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x06 ack=0x14
spd=2 data=0x00000000 ctx=0
ieee1394: send packet 400: ffc01d40 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7,
tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x07 ack=0x14
spd=2 data=0x00000000 ctx=0
ieee1394: send packet 400: ffc02140 ffc1ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8,
tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x08 ack=0x14
spd=2 data=0x00000000 ctx=0
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: send packet local: ffc10d40 ffc1ffff f0000400
ieee1394: received packet: ffc10d40 ffc1ffff f0000400
ieee1394: send packet local: ffc10d60 ffc10000 00000000 06e20404
ieee1394: received packet: ffc10d60 ffc10000 00000000 06e20404
ieee1394: send packet local: ffc11140 ffc1ffff f0000404
ieee1394: received packet: ffc11140 ffc1ffff f0000404
ieee1394: send packet local: ffc11160 ffc10000 00000000 34393331
ieee1394: received packet: ffc11160 ffc10000 00000000 34393331
ieee1394: send packet local: ffc11540 ffc1ffff f0000408
ieee1394: received packet: ffc11540 ffc1ffff f0000408
ieee1394: send packet local: ffc11560 ffc10000 00000000 32a264e0
ieee1394: received packet: ffc11560 ffc10000 00000000 32a264e0
ieee1394: send packet local: ffc11940 ffc1ffff f000040c
ieee1394: received packet: ffc11940 ffc1ffff f000040c
ieee1394: send packet local: ffc11960 ffc10000 00000000 00b70100
ieee1394: received packet: ffc11960 ffc10000 00000000 00b70100
ieee1394: send packet local: ffc11d40 ffc1ffff f0000410
ieee1394: received packet: ffc11d40 ffc1ffff f0000410
ieee1394: send packet local: ffc11d60 ffc10000 00000000 380d0100
ieee1394: received packet: ffc11d60 ffc10000 00000000 380d0100
ieee1394: send packet local: ffc12150 ffc1ffff f0000400 04000000
ieee1394: received packet: ffc12150 ffc1ffff f0000400 04000000
ieee1394: send packet local: ffc12170 ffc10000 00000000 04000000
ieee1394: received packet: ffc12170 ffc10000 00000000 04000000
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: send packet 100: ffff0500 ffc1ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1,
tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x01
ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ieee1394: send packet 100: 01800000 fe7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0,
tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11
spd=0 data=0x00000000 ctx=0
ieee1394: raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: ISO receive legacy context activated
ohci1394: fw-host0: Listening enabled on channel 0
ohci1394: fw-host0: Listening enabled on channel 1
ohci1394: fw-host0: Listening enabled on channel 2
ohci1394: fw-host0: Listening enabled on channel 3
ohci1394: fw-host0: Listening enabled on channel 4
ohci1394: fw-host0: Listening enabled on channel 5
ohci1394: fw-host0: Listening enabled on channel 6
ohci1394: fw-host0: Listening enabled on channel 7
ohci1394: fw-host0: Listening enabled on channel 8
ohci1394: fw-host0: Listening enabled on channel 9
ohci1394: fw-host0: Listening enabled on channel 10
ohci1394: fw-host0: Listening enabled on channel 11
ohci1394: fw-host0: Listening enabled on channel 12
ohci1394: fw-host0: Listening enabled on channel 13
ohci1394: fw-host0: Listening enabled on channel 14
ohci1394: fw-host0: Listening enabled on channel 15
ohci1394: fw-host0: Listening enabled on channel 16
ohci1394: fw-host0: Listening enabled on channel 17
ohci1394: fw-host0: Listening enabled on channel 18
ohci1394: fw-host0: Listening enabled on channel 19
ohci1394: fw-host0: Listening enabled on channel 20
ohci1394: fw-host0: Listening enabled on channel 21
ohci1394: fw-host0: Listening enabled on channel 22
ohci1394: fw-host0: Listening enabled on channel 23
ohci1394: fw-host0: Listening enabled on channel 24
ohci1394: fw-host0: Listening enabled on channel 25
ohci1394: fw-host0: Listening enabled on channel 26
ohci1394: fw-host0: Listening enabled on channel 27
ohci1394: fw-host0: Listening enabled on channel 28
ohci1394: fw-host0: Listening enabled on channel 29
ohci1394: fw-host0: Listening enabled on channel 30
ohci1394: fw-host0: Listening enabled on channel 31
ohci1394: fw-host0: Listening enabled on channel 32
ohci1394: fw-host0: Listening enabled on channel 33
ohci1394: fw-host0: Listening enabled on channel 34
ohci1394: fw-host0: Listening enabled on channel 35
ohci1394: fw-host0: Listening enabled on channel 36
ohci1394: fw-host0: Listening enabled on channel 37
ohci1394: fw-host0: Listening enabled on channel 38
ohci1394: fw-host0: Listening enabled on channel 39
ohci1394: fw-host0: Listening enabled on channel 40
ohci1394: fw-host0: Listening enabled on channel 41
ohci1394: fw-host0: Listening enabled on channel 42
ohci1394: fw-host0: Listening enabled on channel 43
ohci1394: fw-host0: Listening enabled on channel 44
ohci1394: fw-host0: Listening enabled on channel 45
ohci1394: fw-host0: Listening enabled on channel 46
ohci1394: fw-host0: Listening enabled on channel 47
ohci1394: fw-host0: Listening enabled on channel 48
ohci1394: fw-host0: Listening enabled on channel 49
ohci1394: fw-host0: Listening enabled on channel 50
ohci1394: fw-host0: Listening enabled on channel 51
ohci1394: fw-host0: Listening enabled on channel 52
ohci1394: fw-host0: Listening enabled on channel 53
ohci1394: fw-host0: Listening enabled on channel 54
ohci1394: fw-host0: Listening enabled on channel 55
ohci1394: fw-host0: Listening enabled on channel 56
ohci1394: fw-host0: Listening enabled on channel 57
ohci1394: fw-host0: Listening enabled on channel 58
ohci1394: fw-host0: Listening enabled on channel 59
ohci1394: fw-host0: Listening enabled on channel 60
ohci1394: fw-host0: Listening enabled on channel 61
ohci1394: fw-host0: Listening enabled on channel 62
ohci1394: fw-host0: Listening enabled on channel 63
ohci1394: fw-host0: Listening disabled on channel 0
ohci1394: fw-host0: Listening disabled on channel 1
ohci1394: fw-host0: Listening disabled on channel 2
ohci1394: fw-host0: Listening disabled on channel 3
ohci1394: fw-host0: Listening disabled on channel 4
ohci1394: fw-host0: Listening disabled on channel 5
ohci1394: fw-host0: Listening disabled on channel 6
ohci1394: fw-host0: Listening disabled on channel 7
ohci1394: fw-host0: Listening disabled on channel 8
ohci1394: fw-host0: Listening disabled on channel 9
ohci1394: fw-host0: Listening disabled on channel 10
ohci1394: fw-host0: Listening disabled on channel 11
ohci1394: fw-host0: Listening disabled on channel 12
ohci1394: fw-host0: Listening disabled on channel 13
ohci1394: fw-host0: Listening disabled on channel 14
ohci1394: fw-host0: Listening disabled on channel 15
ohci1394: fw-host0: Listening disabled on channel 16
ohci1394: fw-host0: Listening disabled on channel 17
ohci1394: fw-host0: Listening disabled on channel 18
ohci1394: fw-host0: Listening disabled on channel 19
ohci1394: fw-host0: Listening disabled on channel 20
ohci1394: fw-host0: Listening disabled on channel 21
ohci1394: fw-host0: Listening disabled on channel 22
ohci1394: fw-host0: Listening disabled on channel 23
ohci1394: fw-host0: Listening disabled on channel 24
ohci1394: fw-host0: Listening disabled on channel 25
ohci1394: fw-host0: Listening disabled on channel 26
ohci1394: fw-host0: Listening disabled on channel 27
ohci1394: fw-host0: Listening disabled on channel 28
ohci1394: fw-host0: Listening disabled on channel 29
ohci1394: fw-host0: Listening disabled on channel 30
ohci1394: fw-host0: Listening disabled on channel 31
ohci1394: fw-host0: Listening disabled on channel 32
ohci1394: fw-host0: Listening disabled on channel 33
ohci1394: fw-host0: Listening disabled on channel 34
ohci1394: fw-host0: Listening disabled on channel 35
ohci1394: fw-host0: Listening disabled on channel 36
ohci1394: fw-host0: Listening disabled on channel 37
ohci1394: fw-host0: Listening disabled on channel 38
ohci1394: fw-host0: Listening disabled on channel 39
ohci1394: fw-host0: Listening disabled on channel 40
ohci1394: fw-host0: Listening disabled on channel 41
ohci1394: fw-host0: Listening disabled on channel 42
ohci1394: fw-host0: Listening disabled on channel 43
ohci1394: fw-host0: Listening disabled on channel 44
ohci1394: fw-host0: Listening disabled on channel 45
ohci1394: fw-host0: Listening disabled on channel 46
ohci1394: fw-host0: Listening disabled on channel 47
ohci1394: fw-host0: Listening disabled on channel 48
ohci1394: fw-host0: Listening disabled on channel 49
ohci1394: fw-host0: Listening disabled on channel 50
ohci1394: fw-host0: Listening disabled on channel 51
ohci1394: fw-host0: Listening disabled on channel 52
ohci1394: fw-host0: Listening disabled on channel 53
ohci1394: fw-host0: Listening disabled on channel 54
ohci1394: fw-host0: Listening disabled on channel 55
ohci1394: fw-host0: Listening disabled on channel 56
ohci1394: fw-host0: Listening disabled on channel 57
ohci1394: fw-host0: Listening disabled on channel 58
ohci1394: fw-host0: Listening disabled on channel 59
ohci1394: fw-host0: Listening disabled on channel 60
ohci1394: fw-host0: Listening disabled on channel 61
ohci1394: fw-host0: Listening disabled on channel 62
ohci1394: fw-host0: Listening disabled on channel 63
ohci1394: fw-host0: IntEvent: 00000080
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0xA
length=16 ctx=0 tlabel=3
ieee1394: received packet: 000800a0 00000000 46000000
ohci1394: fw-host0: Freeing dma_rcv_ctx 0
ohci1394: fw-host0: ISO receive legacy context deactivated





