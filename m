Subject: Re: OXFW 911 Dual IDE problem
From: Patric <pakar@imperialnet.org>
In-Reply-To: <1093119176.7715.152.camel@localhost>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de>
	 <1093092764.7775.10.camel@localhost>  <1093115156.7714.69.camel@localhost>
	 <1093117594.7715.111.camel@localhost> <1093119176.7715.152.camel@localhost>
Content-Type: multipart/mixed; boundary="=-jNW1ZbLQTbfjyuSGQYSC"
Message-Id: <1093474942.10287.5.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 27 15:59:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-jNW1ZbLQTbfjyuSGQYSC
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi all,

Getting a bit tired of reading code, and trying to get a picture of it
all... Maybe someone could take a look at the log and maybe direct me in
a direction of what's going wrong...

To me atleast it seems like the configrom gets decoded as it should, but
then only one device gets activated(?)...

Any ideas?

/Patric





--=-jNW1ZbLQTbfjyuSGQYSC
Content-Disposition: attachment; filename=log.txt
Content-Type: text/plain; name=log.txt
Content-Transfer-Encoding: 7bit

Aug 25 22:58:03 slicky syslog-ng[6180]: new configuration initialized
Aug 25 22:58:03 slicky syslog-ng[6180]: Changing permissions on special file /dev/tty12
Aug 25 22:58:11 slicky ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
Aug 25 22:58:11 slicky ACPI: PCI interrupt 0000:02:02.0[A] -> GSI 19 (level, low) -> IRQ 19
Aug 25 22:58:11 slicky ohci1394: fw-host0: Remapped memory spaces reg 0xe094b000
Aug 25 22:58:11 slicky ohci1394: fw-host0: Soft reset finished
Aug 25 22:58:11 slicky ieee1394.agent[10404]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 25 22:58:11 slicky ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
Aug 25 22:58:11 slicky ohci1394: fw-host0: 4 iso receive contexts available
Aug 25 22:58:11 slicky ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
Aug 25 22:58:11 slicky ohci1394: fw-host0: 8 iso transmit contexts available
Aug 25 22:58:11 slicky ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 25 22:58:11 slicky ohci1394: fw-host0: Receive DMA ctx=0 initialized
Aug 25 22:58:11 slicky ohci1394: fw-host0: Transmit DMA ctx=0 initialized
Aug 25 22:58:11 slicky ohci1394: fw-host0: Transmit DMA ctx=1 initialized
Aug 25 22:58:11 slicky ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[d2007000-d20077ff]  Max Packet=[2048]
Aug 25 22:58:11 slicky ieee1394: CSR: setting expire to 98, HZ=1000
Aug 25 22:58:12 slicky ohci1394: fw-host0: IntEvent: 00020010
Aug 25 22:58:12 slicky ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 25 22:58:12 slicky ohci1394: fw-host0: Cancel request received
Aug 25 22:58:12 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 25 22:58:12 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:12 slicky ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 25 22:58:12 slicky ohci1394: fw-host0: IntEvent: 00010000
Aug 25 22:58:12 slicky ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
Aug 25 22:58:12 slicky ohci1394: fw-host0: SelfID packet 0x807f8882 received
Aug 25 22:58:12 slicky ieee1394: Including SelfID 0x82887f80
Aug 25 22:58:12 slicky ohci1394: fw-host0: SelfID for this node is 0x807f8882
Aug 25 22:58:12 slicky ohci1394: fw-host0: SelfID packet 0x817f80d6 received
Aug 25 22:58:12 slicky ieee1394: Including SelfID 0xd6807f81
Aug 25 22:58:12 slicky ohci1394: fw-host0: SelfID complete
Aug 25 22:58:12 slicky ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 25 22:58:12 slicky ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Aug 25 22:58:12 slicky ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00140 ffc0ffff f0000400
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00160 ffc00000 00000000 65e20404
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00160 ffc00000 00000000 65e20404
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00540 ffc0ffff f0000404
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00540 ffc0ffff f0000404
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00940 ffc0ffff f0000408
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00940 ffc0ffff f0000408
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00960 ffc00000 00000000 32a264e0
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00960 ffc00000 00000000 32a264e0
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00d40 ffc0ffff f000040c
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc00d60 ffc00000 00000000 088b5000
Aug 25 22:58:12 slicky ieee1394: received packet: ffc00d60 ffc00000 00000000 088b5000
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc01140 ffc0ffff f0000410
Aug 25 22:58:12 slicky ieee1394: received packet: ffc01140 ffc0ffff f0000410
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc01160 ffc00000 00000000 fe700380
Aug 25 22:58:12 slicky ieee1394: received packet: ffc01160 ffc00000 00000000 fe700380
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc01550 ffc0ffff f0000400 04000000
Aug 25 22:58:12 slicky ieee1394: received packet: ffc01550 ffc0ffff f0000400 04000000
Aug 25 22:58:12 slicky ieee1394: send packet local: ffc01570 ffc00000 00000000 04000000
Aug 25 22:58:12 slicky ieee1394: received packet: ffc01570 ffc00000 00000000 04000000
Aug 25 22:58:12 slicky ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
Aug 25 22:58:12 slicky ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00508b08800370fe]
Aug 25 22:58:12 slicky ieee1394: send packet 400: ffc10140 ffc0ffff f0000400
Aug 25 22:58:12 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=0, tcode=0x4, speed=2
Aug 25 22:58:12 slicky ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 25 22:58:12 slicky ieee1394.agent[10419]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 25 22:58:12 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:12 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008054
Aug 25 22:58:12 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x00 ack=0x14 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc10540 ffc0ffff f0000400
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=1, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x01 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc00560 ffc10000 00000000 02ff3c04
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc10940 ffc0ffff f0000404
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=2, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x02 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc00960 ffc10000 00000000 34393331
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc10d40 ffc0ffff f0000408
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=3, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x03 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc00d60 ffc10000 00000000 0250ff00
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc11140 ffc0ffff f000040c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=4, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x04 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc01160 ffc10000 00000000 01e03000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc11540 ffc0ffff f0000410
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=5, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x05 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc01560 ffc10000 00000000 991091ee
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc11940 ffc0ffff f0000414
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=6, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x06 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc01960 ffc10000 00000000 611f0600
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc11d40 ffc0ffff f0000418
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=7, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x07 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc01d60 ffc10000 00000000 c083000c
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc12140 ffc0ffff f000041c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=8, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x08 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc02160 ffc10000 00000000 e0300003
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc12540 ffc0ffff f0000420
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=9, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x09 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc02560 ffc10000 00000000 14000081
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc12940 ffc0ffff f0000424
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=10, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc02960 ffc10000 00000000 11f90004
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc12d40 ffc0ffff f0000428
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=11, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc02d60 ffc10000 00000000 1e000081
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc13140 ffc0ffff f000042c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=12, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc03160 ffc10000 00000000 010000d1
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc13540 ffc0ffff f0000430
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=13, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc03560 ffc10000 00000000 09d50f00
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc13940 ffc0ffff f0000434
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=14, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc03960 ffc10000 00000000 9e600012
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc13d40 ffc0ffff f0000438
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=15, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x0F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc03d60 ffc10000 00000000 83040113
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc14140 ffc0ffff f000043c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=16, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x10 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc04160 ffc10000 00000000 3700003c
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc14540 ffc0ffff f0000440
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=17, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x11 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc04560 ffc10000 00000000 00c00054
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc14940 ffc0ffff f0000444
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=18, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x12 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc04960 ffc10000 00000000 083c003a
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc14d40 ffc0ffff f0000448
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=19, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x13 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc04d60 ffc10000 00000000 9e600038
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc15140 ffc0ffff f000044c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=20, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x14 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc05160 ffc10000 00000000 d8040139
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc15540 ffc0ffff f0000450
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=21, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x15 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc05560 ffc10000 00000000 0000003b
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc15940 ffc0ffff f0000454
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=22, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x16 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel0000 00000000 00004e14
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc16140 ffc0ffff f000045c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=24, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x18 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc06160 ffc10000 00000000 00000017
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc16540 ffc0ffff f0000460
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=25, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x19 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc06560 ffc10000 00000000 15000081
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc16940 ffc0ffff f0000464
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=26, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x1A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: G0000 00000000 9b010b00
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc17940 ffc0ffff f0000474
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=30, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x1E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc07960 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc17d40 ffc0ffff f0000478
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=31, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x1F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc07d60 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc18140 ffc0ffff f000047c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=32, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x20 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet nterrupt status=0x00008451
Aug 25 22:58:13 slicky ohci130000 00000000 75646e6f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc19140 ffc0ffff f000048c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=36, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x24 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc09160 ffc10000 00000000 726f7463
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc19540 ffc0ffff f0000490
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=37, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x25 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc09560 ffc10000 00000000 64744c20
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc19940 ffc0ffff f0000494
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=38, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x26 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt statusaking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x28 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0a160 ffc10000 00000000 00000020
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1a540 ffc0ffff f00004a0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=41, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x29 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0a560 ffc10000 00000000 93bf0400
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1a940 ffc0ffff f00004a4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=42, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0a960 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1ad40 ffc0ffff f00004a8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=43, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0ad60 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1b140 ffc0ffff f00004ac
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=44, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0b160 ffc10000 00000000 5746584f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1b540 ffc0ffff f00004b0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=45, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ieee1394.agent[10433]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0b560 ffc10000 00000000 31313920
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1b940 ffc0ffff f00004b4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=46, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0b960 ffc10000 00000000 984a0700
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1bd40 ffc0ffff f00004b8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=47, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x2F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0bd60 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1c140 ffc0ffff f00004bc
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=48, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x30 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0c160 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1c540 ffc0ffff f00004c0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=49, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x31 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0c560 ffc10000 00000000 4f46584f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1c940 ffc0ffff f00004c4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=50, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x32 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0c960 ffc10000 00000000 49204452
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1cd40 ffc0ffff f00004c8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=51, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x33 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0cd60 ffc10000 00000000 44204544
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1d140 ffc0ffff f00004cc
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=52, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x34 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0d160 ffc10000 00000000 63697665
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1d540 ffc0ffff f00004d0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=53, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x35 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0d560 ffc10000 00000000 00000065
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1d940 ffc0ffff f00004d4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=54, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x36 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0d960 ffc10000 00000000 984a0700
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1dd40 ffc0ffff f00004d8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=55, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x37 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0dd60 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1e140 ffc0ffff f00004dc
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=56, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x38 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0e160 ffc10000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1e540 ffc0ffff f00004e0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=57, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x39 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0e560 ffc10000 00000000 4f46584f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1e940 ffc0ffff f00004e4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=58, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0e960 ffc10000 00000000 49204452
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1ed40 ffc0ffff f00004e8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=59, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0ed60 ffc10000 00000000 44204544
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1f140 ffc0ffff f00004ec
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=60, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0f160 ffc10000 00000000 63697665
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc1f540 ffc0ffff f00004f0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=61, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x3D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=12
Aug 25 22:58:13 slicky ieee1394: received packet: ffc0f560 ffc10000 00000000 00000065
Aug 25 22:58:13 slicky ieee1394: NodeMgr: raw=0x00ff5002 irmc=0 cmc=0 isc=0 bmc=0 pmc=0 cyc_clk_acc=255 max_rec=64 max_rom=4 gen=0 lspd=2
Aug 25 22:58:13 slicky ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0030e001ee911099]
Aug 25 22:58:13 slicky ieee1394: send packet 100: ffff0100 ffc0ffff f0000234 1f0000c0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=0, tcode=0x0, speed=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x00 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 25 22:58:13 slicky ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
Aug 25 22:58:13 slicky ieee1394: send packet 100: 00800000 ff7fffff
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00020010
Aug 25 22:58:13 slicky ohci1394: fw-host0: irq_handler: Bus reset requested
Aug 25 22:58:13 slicky ohci1394: fw-host0: Cancel request received
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00010000
Aug 25 22:58:13 slicky ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
Aug 25 22:58:13 slicky ohci1394: fw-host0: SelfID packet 0x807f8096 received
Aug 25 22:58:13 slicky ieee1394: Including SelfID 0x96807f80
Aug 25 22:58:13 slicky ohci1394: fw-host0: SelfID packet 0x817f88c2 received
Aug 25 22:58:13 slicky ieee1394: Including SelfID 0xc2887f81
Aug 25 22:58:13 slicky ohci1394: fw-host0: SelfID for this node is 0x817f88c2
Aug 25 22:58:13 slicky ohci1394: fw-host0: SelfID complete
Aug 25 22:58:13 slicky ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Aug 25 22:58:13 slicky ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
Aug 25 22:58:13 slicky ohci1394: fw-host0: Cycle master enabled
Aug 25 22:58:13 slicky ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc01940 ffc1ffff f0000400
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Starting transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x06 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc11960 ffc00000 00000000 02ff3c04
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc01d40 ffc1ffff f0000404
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x07 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc11d60 ffc00000 00000000 34393331
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc02140 ffc1ffff f0000408
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x08 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc12160 ffc00000 00000000 0250ff00
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc02540 ffc1ffff f000040c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x09 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc12560 ffc00000 00000000 01e03000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc02940 ffc1ffff f0000410
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc12960 ffc00000 00000000 991091ee
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc02d40 ffc1ffff f0000414
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc12d60 ffc00000 00000000 611f0600
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc03140 ffc1ffff f0000418
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc13160 ffc00000 00000000 c083000c
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc03540 ffc1ffff f000041c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc13560 ffc00000 00000000 e0300003
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc03940 ffc1ffff f0000420
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc13960 ffc00000 00000000 14000081
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc03d40 ffc1ffff f0000424
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x0F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc13d60 ffc00000 00000000 11f90004
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc04140 ffc1ffff f0000428
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x10 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc14160 ffc00000 00000000 1e000081
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc04540 ffc1ffff f000042c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x11 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc14560 ffc00000 00000000 010000d1
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc04940 ffc1ffff f0000430
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x12 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc14960 ffc00000 00000000 09d50f00
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc04d40 ffc1ffff f0000434
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x13 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc14d60 ffc00000 00000000 9e600012
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc05140 ffc1ffff f0000438
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x14 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc15160 ffc00000 00000000 83040113
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc05540 ffc1ffff f000043c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=21, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x15 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc15560 ffc00000 00000000 3700003c
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc05940 ffc1ffff f0000440
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=22, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x16 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc15960 ffc00000 00000000 00c00054
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc05d40 ffc1ffff f0000444
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=23, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x17 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc15d60 ffc00000 00000000 083c003a
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc06140 ffc1ffff f0000448
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=24, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x18 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc16160 ffc00000 00000000 9e600038
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc06540 ffc1ffff f000044c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=25, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x19 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc16560 ffc00000 00000000 d8040139
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc06940 ffc1ffff f0000450
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=26, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc16960 ffc00000 00000000 0000003b
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc06d40 ffc1ffff f0000454
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=27, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabelnterrupt status=0000 00000000 00000017
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc07940 ffc1ffff f0000460
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=30, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc17960 ffc00000 00000000 15000081
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc07d40 ffc1ffff f0000464
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=31, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x1F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc17d60 ffc00000 00000000 01004e14
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc08140 ffc1ffff f0000468
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=32, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x20 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci10000 00000000 9b010b00
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc08d40 ffc1ffff f0000474
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=35, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x23 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc18d60 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc09140 ffc1ffff f0000478
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=36, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x24 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc19160 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc09540 ffc1ffff f000047c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=37, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x25 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1390000 00000000 75646e6f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0a540 ffc1ffff f000048c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=41, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohainterrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1a560 ffc00000 00000000 726f7463
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0a940 ffc1ffff f0000490
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=42, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1a960 ffc00000 00000000 64744c20
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0ad40 ffc1ffff f0000494
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=43, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1ad60 ffc00000 00000000 2020202e
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0b140 ffc1ffff f0000498
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=44, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Wakeceived from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1b160 ffc00000 00000000 20202020
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0b540 ffc1ffff f000049c
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=45, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1b560 ffc00000 00000000 00000020
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0b940 ffc1ffff f00004a0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=46, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1b960 ffc00000 00000000 93bf0400
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0bd40 ffc1ffff f00004a4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=47, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x2F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1bd60 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0c140 ffc1ffff f00004a8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=48, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x30 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1c160 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0c540 ffc1ffff f00004ac
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=49, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x31 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1c560 ffc00000 00000000 5746584f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0c940 ffc1ffff f00004b0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=50, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x32 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1c960 ffc00000 00000000 31313920
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0cd40 ffc1ffff f00004b4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=51, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x33 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1cd60 ffc00000 00000000 984a0700
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0d140 ffc1ffff f00004b8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=52, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x34 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1d160 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0d540 ffc1ffff f00004bc
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=53, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x35 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1d560 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0d940 ffc1ffff f00004c0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=54, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x36 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1d960 ffc00000 00000000 4f46584f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0dd40 ffc1ffff f00004c4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=55, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x37 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1dd60 ffc00000 00000000 49204452
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0e140 ffc1ffff f00004c8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=56, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x38 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1e160 ffc00000 00000000 44204544
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0e540 ffc1ffff f00004cc
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=57, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x39 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1e560 ffc00000 00000000 63697665
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0e940 ffc1ffff f00004d0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=58, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3A ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1e960 ffc00000 00000000 00000065
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0ed40 ffc1ffff f00004d4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=59, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3B ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1ed60 ffc00000 00000000 984a0700
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0f140 ffc1ffff f00004d8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=60, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3C ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1f160 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0f540 ffc1ffff f00004dc
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=61, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3D ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1f560 ffc00000 00000000 00000000
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0f940 ffc1ffff f00004e0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=62, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3E ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1f960 ffc00000 00000000 4f46584f
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc0fd40 ffc1ffff f00004e4
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=63, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x3F ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1fd60 ffc00000 00000000 49204452
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc00140 ffc1ffff f00004e8
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x00 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10160 ffc00000 00000000 44204544
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc00540 ffc1ffff f00004ec
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x01 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10560 ffc00000 00000000 63697665
Aug 25 22:58:13 slicky ieee1394: send packet 400: ffc00940 ffc1ffff f00004f0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=2, tcode=0x4, speed=2
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0x02 ack=0x12 spd=2 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:13 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=14
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10960 ffc00000 00000000 00000065
Aug 25 22:58:13 slicky ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc1f940 ffc1ffff f0000400
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1f940 ffc1ffff f0000400
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc1f960 ffc10000 00000000 65e20404
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1f960 ffc10000 00000000 65e20404
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc1fd40 ffc1ffff f0000404
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1fd40 ffc1ffff f0000404
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc1fd60 ffc10000 00000000 34393331
Aug 25 22:58:13 slicky ieee1394: received packet: ffc1fd60 ffc10000 00000000 34393331
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10140 ffc1ffff f0000408
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10140 ffc1ffff f0000408
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10160 ffc10000 00000000 32a264e0
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10160 ffc10000 00000000 32a264e0
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10540 ffc1ffff f000040c
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10540 ffc1ffff f000040c
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10560 ffc10000 00000000 088b5000
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10560 ffc10000 00000000 088b5000
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10940 ffc1ffff f0000410
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10940 ffc1ffff f0000410
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10960 ffc10000 00000000 fe700380
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10960 ffc10000 00000000 fe700380
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10d50 ffc1ffff f0000400 04000000
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10d50 ffc1ffff f0000400 04000000
Aug 25 22:58:13 slicky ieee1394: send packet local: ffc10d70 ffc10000 00000000 04000000
Aug 25 22:58:13 slicky ieee1394: received packet: ffc10d70 ffc10000 00000000 04000000
Aug 25 22:58:13 slicky ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Aug 25 22:58:13 slicky ieee1394: send packet 100: ffff0500 ffc1ffff f0000234 1f0000c0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1, tcode=0x0, speed=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 25 22:58:13 slicky ieee1394: send packet 100: 01800000 fe7fffff
Aug 25 22:58:13 slicky ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:13 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:13 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Aug 25 22:58:13 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 25 22:58:13 slicky ieee1394.agent[10447]: ... no drivers for IEEE1394 product 0x/0x/0x
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_module_init
Aug 25 22:58:13 slicky sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
Aug 25 22:58:13 slicky ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_probe
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_alloc_device
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_alloc_device: allocated hostinfo
Aug 25 22:58:13 slicky scsi7 : SCSI emulation for IEEE-1394 SBP-2 Devices
Aug 25 22:58:13 slicky scanning...
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_parse_unit_directory
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_firmware_revision = 37
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_management_agent_addr = f0030000
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_unit_characteristics = 3c08
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_command_set_spec_id = 609e
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_command_set = 104d8
Aug 25 22:58:13 slicky In here !?
Aug 25 22:58:13 slicky Adding device..
Aug 25 22:58:13 slicky ieee1394: sbp2: sbp2_start_device
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2_start_device)alloc(1): consistent DMA region for login FIFO
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2_start_device)alloc(2): consistent DMA region for query logins ORB
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2_start_device)alloc(3): consistent DMA region for query logins response
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2_start_device)alloc(4): consistent DMA region for reconnect ORB
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2_start_device)alloc(5): consistent DMA region for logout ORB
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2_start_device)alloc(6): consistent DMA region for login ORB
Aug 25 22:58:13 slicky ieee1394: sbp2: New SBP-2 device inserted, SCSI ID = 0
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2util_create_command_orb_pool)alloc(7): single command orb DMA
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2util_create_command_orb_pool)alloc(8): scatter_gather_element
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2util_create_command_orb_pool)alloc(9): single command orb DMA
Aug 25 22:58:13 slicky ieee1394: sbp2(sbp2util_create_command_orb_pool)alloc(10): scatter_gather_element
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: password_hi/lo initialized
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: login_response_hi/lo initialized
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_query_logins: set lun to 1
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: lun_misc initialized
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: passwd_resp_lengths initialized
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: status FIFO initialized
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: orb byte-swapped
Aug 25 22:58:14 slicky [sbp2 login orb, 0x11a10000]  
Aug 25 22:58:14 slicky 00 00 00 00   00 00 00 00   ff c1 00 00   1a 29 20 00   
Aug 25 22:58:14 slicky 90 00 00 01   00 00 00 10   ff c1 ff fe   00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: login_response/status FIFO memset
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: prepared to write to f0030000
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc00d10 ffc1ffff f0030000 00080000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=3, tcode=0x1, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x03 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=23
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10d20 ffc00000 00000000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_login_device: written
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=23
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_handle_status_write
Aug 25 22:58:14 slicky [sbp2 status write by device]  
Aug 25 22:58:14 slicky 41 00 00 00   11 a1 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2util_find_command_for_orb): could not match command orb 11a10000
Aug 25 22:58:14 slicky ieee1394: sbp2: command_block_agent_hi = ffc0ffff
Aug 25 22:58:14 slicky ieee1394: sbp2: command_block_agent_lo = f0100000
Aug 25 22:58:14 slicky ieee1394: sbp2: Logged into SBP-2 device
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_set_busy_timeout
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc01100 ffc1ffff f0000210 0f000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=4, tcode=0x0, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x04 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc11120 ffc00000 00000000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_agent_reset
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc01500 ffc1ffff f0100004 0f000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=5, tcode=0x0, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x05 ack=0x12 spd=2 data=0x0F000000 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc11520 ffc00000 00000000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_max_speed_and_size
Aug 25 22:58:14 slicky ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_queuecommand
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_send_command
Aug 25 22:58:14 slicky [scsi command]
Aug 25 22:58:14 slicky 0x12 00 00 00 24 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI transfer size = 24
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI s/g elements = 0
Aug 25 22:58:14 slicky ieee1394: sbp2: No scatter/gather
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_create_command_orb)alloc(11): single bulk
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_command
Aug 25 22:58:14 slicky [sbp2 command orb, 0x1f186080]  
Aug 25 22:58:14 slicky 80 00 00 00   00 00 00 00   ff c1 00 00   00 52 9e 80   
Aug 25 22:58:14 slicky 8a 90 00 24   12 00 00 00   24 00 00 00   00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): sending command orb df186080, total orbs = 1
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent, command orb df186080
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc01910 ffc1ffff f0100008 00080000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x1, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent complete
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x06 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc11920 ffc00000 00000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_handle_status_write
Aug 25 22:58:14 slicky [sbp2 status write by device]  
Aug 25 22:58:14 slicky 41 00 00 00   1f 18 60 80 
Aug 25 22:58:14 slicky ieee1394: sbp2: Found status for command ORB
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): matched command orb df186080
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2util_free_command_dma)free(10): single bulk
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): completing command orb df186080
Aug 25 22:58:14 slicky ieee1394: sbp2: Completing SCSI command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_complete_command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_response
Aug 25 22:58:14 slicky ieee1394: sbp2: Changing TYPE_SDAD to TYPE_DISK
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): command orb completed
Aug 25 22:58:14 slicky Vendor: HDS72251  Model: 6VLAT20           Rev:     
Aug 25 22:58:14 slicky Type:   Direct-Access                      ANSI SCSI revision: 06
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_queuecommand
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_send_command
Aug 25 22:58:14 slicky [scsi command]
Aug 25 22:58:14 slicky 0x00 00 00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI transfer size = 0
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI s/g elements = 0
Aug 25 22:58:14 slicky ieee1394: sbp2: No data transfer
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_command
Aug 25 22:58:14 slicky [sbp2 command orb, 0x1ea58080]  
Aug 25 22:58:14 slicky 80 00 00 00   00 00 00 00   00 00 00 00   00 00 00 00   
Aug 25 22:58:14 slicky 8a 90 00 00   00 00 00 00   00 00 00 00   00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): sending command orb dea58080, total orbs = 1
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent, command orb dea58080
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc01d10 ffc1ffff f0100008 00080000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x1, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent complete
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x07 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc11d20 ffc00000 00000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_handle_status_write
Aug 25 22:58:14 slicky [sbp2 status write by device]  
Aug 25 22:58:14 slicky 41 00 00 00   1e a5 80 80 
Aug 25 22:58:14 slicky ieee1394: sbp2: Found status for command ORB
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): matched command orb dea58080
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): completing command orb dea58080
Aug 25 22:58:14 slicky ieee1394: sbp2: Completing SCSI command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_complete_command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_response
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): command orb completed
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_queuecommand
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_send_command
Aug 25 22:58:14 slicky [scsi command]
Aug 25 22:58:14 slicky 0x25 00 00 00 00 00 00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI transfer size = 8
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI s/g elements = 0
Aug 25 22:58:14 slicky ieee1394: sbp2: No scatter/gather
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_create_command_orb)alloc(11): single bulk
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_command
Aug 25 22:58:14 slicky [sbp2 command orb, 0x1f186080]  
Aug 25 22:58:14 slicky 80 00 00 00   00 00 00 00   ff c1 00 00   00 52 8e 00   
Aug 25 22:58:14 slicky 8a 90 00 08   25 00 00 00   00 00 00 00   00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): sending command orb df186080, total orbs = 1
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent, command orb df186080
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc02110 ffc1ffff f0100008 00080000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x1, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent complete
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x08 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc12120 ffc00000 00000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_handle_status_write
Aug 25 22:58:14 slicky [sbp2 status write by device]  
Aug 25 22:58:14 slicky 41 00 00 00   1f 18 60 80 
Aug 25 22:58:14 slicky ieee1394: sbp2: Found status for command ORB
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): matched command orb df186080
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2util_free_command_dma)free(10): single bulk
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): completing command orb df186080
Aug 25 22:58:14 slicky ieee1394: sbp2: Completing SCSI command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_complete_command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_response
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): command orb completed
Aug 25 22:58:14 slicky SCSI device sda: 321672960 512-byte hdwr sectors (164697 MB)
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_queuecommand
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_send_command
Aug 25 22:58:14 slicky [scsi command]
Aug 25 22:58:14 slicky 0x1a 00 08 00 04 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI transfer size = 4
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI s/g elements = 0
Aug 25 22:58:14 slicky ieee1394: sbp2: No scatter/gather
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_create_command_orb)alloc(11): single bulk
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_command
Aug 25 22:58:14 slicky ieee1394: sbp2: Convert MODE_SENSE_6 to MODE_SENSE_10
Aug 25 22:58:14 slicky [sbp2 command orb, 0x1ea58080]  
Aug 25 22:58:14 slicky 80 00 00 00   00 00 00 00   ff c1 00 00   00 52 8e 00   
Aug 25 22:58:14 slicky 8a 90 00 04   5a 00 08 00   00 00 00 00   04 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): sending command orb dea58080, total orbs = 1
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent, command orb dea58080
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc02510 ffc1ffff f0100008 00080000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x1, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent complete
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x09 ack=0x12 spd=2 dataLength=8 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc12520 ffc00000 00000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=36 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00100000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_handle_status_write
Aug 25 22:58:14 slicky [sbp2 status write by device]  
Aug 25 22:58:14 slicky 43 00 00 00   1e a5 80 80   02 05 20 00   00 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: Found status for command ORB
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): matched command orb dea58080
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2util_free_command_dma)free(10): single bulk
Aug 25 22:58:14 slicky ieee1394: sbp2: CHECK CONDITION
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_status_to_sense_data
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): completing command orb dea58080
Aug 25 22:58:14 slicky ieee1394: sbp2: Completing SCSI command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_complete_command
Aug 25 22:58:14 slicky ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
Aug 25 22:58:14 slicky 0x1a 00 08 00 04 00 
Aug 25 22:58:14 slicky Current bh: sense = 70  5
Aug 25 22:58:14 slicky ASC=20 ASCQ= 0
Aug 25 22:58:14 slicky Raw sense data:0x70 0x00 0x05 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00 0x00 0x20 0x00 0x00 0x00 0x00 0x00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): command orb completed
Aug 25 22:58:14 slicky sda: asking for cache data failed
Aug 25 22:58:14 slicky sda: assuming drive cache: write through
Aug 25 22:58:14 slicky /dev/scsi/host7/bus0/target0/lun0:<3>ieee1394: sbp2: sbp2scsi_queuecommand
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_send_command
Aug 25 22:58:14 slicky [scsi command]
Aug 25 22:58:14 slicky 0x28 00 00 00 00 00 00 00 08 00 
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI transfer size = 1000
Aug 25 22:58:14 slicky ieee1394: sbp2: SCSI s/g elements = 1
Aug 25 22:58:14 slicky ieee1394: sbp2: Use scatter/gather
Aug 25 22:58:14 slicky ieee1394: sbp2: Only one s/g element
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_create_command_orb)alloc(11): single page scatter element
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_command
Aug 25 22:58:14 slicky [sbp2 command orb, 0x1f186080]  
Aug 25 22:58:14 slicky 80 00 00 00   00 00 00 00   ff c1 00 00   11 e9 80 00   
Aug 25 22:58:14 slicky 8a 90 10 00   28 00 00 00   00 00 00 00   08 00 00 00 
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): sending command orb df186080, total orbs = 1
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent, command orb df186080
Aug 25 22:58:14 slicky ieee1394: send packet 400: ffc02910 ffc1ffff f0100008 00080000
Aug 25 22:58:14 slicky ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x1, speed=2
Aug 25 22:58:14 slicky ohci1394: fw-host0: Waking transmit DMA ctx=0
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_link_orb_command): write command agent complete
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000001
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x0A ack=0x12 spd=2 dataLength=8 ctx=0
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000020
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc12920 ffc00000 00000000
Aug 25 22:58:14 slicky ohci1394: fw-host0: IntEvent: 00000010
Aug 25 22:58:14 slicky ohci1394: fw-host0: Got RQPkt interrupt status=0x00008451
Aug 25 22:58:14 slicky ohci1394: fw-host0: Single packet rcv'd
Aug 25 22:58:14 slicky ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=24
Aug 25 22:58:14 slicky ieee1394: received packet: ffc10910 ffc0fffe 00000000 00080000
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_handle_status_write
Aug 25 22:58:14 slicky [sbp2 status write by device]  
Aug 25 22:58:14 slicky 41 00 00 00   1f 18 60 80 
Aug 25 22:58:14 slicky ieee1394: sbp2: Found status for command ORB
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): matched command orb df186080
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2util_free_command_dma)free(10): single page
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): completing command orb df186080
Aug 25 22:58:14 slicky ieee1394: sbp2: Completing SCSI command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2scsi_complete_command
Aug 25 22:58:14 slicky ieee1394: sbp2: sbp2_check_sbp2_response
Aug 25 22:58:14 slicky ieee1394: sbp2(sbp2_handle_status_write): command orb completed
Aug 25 22:58:14 slicky p1
Aug 25 22:58:14 slicky Attached scsi disk sda at scsi7, channel 0, id 0, lun 0
Aug 25 22:58:14 slicky Attached scsi generic sg0 at scsi7, channel 0, id 0, lun 0,  type 0
Aug 25 22:58:15 slicky scsi.agent[10477]: disk at /devices/pci0000:00/0000:00:1e.0/0000:02:02.0/fw-host0/0030e001ee911099/0030e001ee911099-0/host7/7:0:0:0

--=-jNW1ZbLQTbfjyuSGQYSC--




