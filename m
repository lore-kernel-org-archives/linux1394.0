From: "Aadu Karu" <fuppel@hot.ee>
Subject: SPB2 error-16
Message-ID: <ckljj0$3ob$1@sea.gmane.org>
Reply-To: "Aadu Karu" <fuppel@hot.ee>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 14 03:33:12 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!
>From kernel 2.6 my external HD doesn't work anymore. Attached log from last 
2.6.9-rc4-mm1 kernel. What is wrong?
How to solve this problem? Any hint or help, please.

ieee1394: NodeMgr: raw=0x00ff5000 irmc=0 cmc=0 isc=0 bmc=0 pmc=0 
cyc_clk_acc=255 max_rec=64 max_rom=4 gen=0 lspd=0
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0030e000e00083a0]
ieee1394: send packet local: ffc10140 ffc1ffff f0000400
ieee1394: received packet: ffc10140 ffc1ffff f0000400
ieee1394: send packet local: ffc10160 ffc10000 00000000 a8f10404
ieee1394: received packet: ffc10160 ffc10000 00000000 a8f10404
ieee1394: send packet local: ffc10540 ffc1ffff f0000404
ieee1394: received packet: ffc10540 ffc1ffff f0000404
ieee1394: send packet local: ffc10560 ffc10000 00000000 34393331
ieee1394: received packet: ffc10560 ffc10000 00000000 34393331
ieee1394: send packet local: ffc10940 ffc1ffff f0000408
ieee1394: received packet: ffc10940 ffc1ffff f0000408
ieee1394: send packet local: ffc10960 ffc10000 00000000 32a264e0
ieee1394: received packet: ffc10960 ffc10000 00000000 32a264e0
ieee1394: send packet local: ffc10d40 ffc1ffff f000040c
ieee1394: received packet: ffc10d40 ffc1ffff f000040c
ieee1394: send packet local: ffc10d60 ffc10000 00000000 26953000
ieee1394: received packet: ffc10d60 ffc10000 00000000 26953000
ieee1394: send packet local: ffc11140 ffc1ffff f0000410
ieee1394: received packet: ffc11140 ffc1ffff f0000410
ieee1394: send packet local: ffc11160 ffc10000 00000000 265602b0
ieee1394: received packet: ffc11160 ffc10000 00000000 265602b0
ieee1394: send packet local: ffc11550 ffc1ffff f0000400 04000000
ieee1394: received packet: ffc11550 ffc1ffff f0000400 04000000
ieee1394: send packet local: ffc11570 ffc10000 00000000 04000000
ieee1394: received packet: ffc11570 ffc10000 00000000 04000000
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: send packet 100: ffff0500 ffc1ffff f0000234 1f0000c0
ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=1, 
tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0 tLabel=0x01 ack=0x11 
spd=0 data=0x1F0000C0 ctx=0
ieee1394: send packet 100: 01800000 fe7fffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, 
tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 
spd=0 data=0x00000000 ctx=0
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: send packet 400: ffc0e510 ffc10000 00000000 00080000
ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=57, 
tcode=0x1, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x39 ack=0x12 
spd=2 dataLength=8 ctx=0
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x2 
length=16 ctx=0 tlabel=59
ieee1394: received packet: ffc1e520 ffc07000 00000000
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
sbp2: probe of 0030e000e00083a0-1 failed with error -16






