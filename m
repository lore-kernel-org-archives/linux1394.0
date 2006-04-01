From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <200604011053.00546.gene.heskett@verizon.net>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604011155.19943.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <442E4FC8.3060305@s5r6.in-berlin.de>
 <200604011053.00546.gene.heskett@verizon.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 08:56:02 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Saturday 01 April 2006 10:53, Gene Heskett wrote:

Since Andrew forwarded this to this list, I imagine he doesn't need the
noise, so I'll remove him from this reply.

>On Saturday 01 April 2006 05:02, Stefan Richter wrote:
>>> Date: Fri, 31 Mar 2006 18:12:26 -0500
>>> From: Gene Heskett <gene.heskett@verizon.net>
>>> To: linux kernel mailing list <linux-kernel@vger.kernel.org>
>>
>>...
>>
>>> its blank and kino is locked up, needing kde's emergency kill
>>> the process to kill it when I click on the closing x.
>>
>>...
>>
>>> Mar 31 17:31:28 coyote kernel: ohci1394: fw-host0: Waking dma ctx=0
>>> ... processing is probably too slow
>>
>>...
>>
>>> The last time I ran this config to do some movie editing of a
>>> wedding, along about June of last year, it all Just Worked.
>>
>>...
>>
>>If it is a kernel regression, then it may have happened already after
>>2.6.12 = before 2.6.13. That is, there were two or three users who
>>reported a post 2.6.12 regression of isochronous transmission which
>> has not been debugged yet. I don't know if reception is similarly
>> affected.
>>
>>(I don't run any isochronous applications myself.)
>
>So it appears that to help, I'll need to turn on what is called
>excessive debugging output and reboot to it.  Thats done and a
>'time ./makeit' is running.

Ok rebooted to a verbose 1394 system.  Camera is unplugged ATM, and
I grabbed this from dmesg:
-------------
ohci1394: fw-host0: Remapped memory spaces reg 0xf08a0000
ohci1394: fw-host0: Soft reset finished
ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Transmit DMA ctx=0 initialized
ohci1394: fw-host0: Transmit DMA ctx=1 initialized
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[12]  MMIO=[ec004000-ec0047ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
ieee1394: CSR: setting expire to 98, HZ=1000
ohci1394: fw-host0: IntEvent: 00020010
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received
ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
ohci1394: fw-host0: IntEvent: 00010000
ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
ohci1394: fw-host0: SelfID packet 0x807f8c56 received
ieee1394: Including SelfID 0x568c7f80
ohci1394: fw-host0: SelfID for this node is 0x807f8c56
ohci1394: fw-host0: SelfID complete
ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
ieee1394: send packet at S100: 003c0000 ffc3ffff
ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Starting transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
ohci1394: fw-host0: Packet sent to node 60 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
ieee1394: send packet local: ffc00140 ffc0ffff f0000400
ieee1394: received packet: ffc00140 ffc0ffff f0000400
ieee1394: send packet local: ffc00160 ffc00000 00000000 f2270404
ieee1394: received packet: ffc00160 ffc00000 00000000 f2270404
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
ieee1394: send packet local: ffc00d60 ffc00000 00000000 5603d000
ieee1394: received packet: ffc00d60 ffc00000 00000000 5603d000
ieee1394: send packet local: ffc01140 ffc0ffff f0000410
ieee1394: received packet: ffc01140 ffc0ffff f0000410
ieee1394: send packet local: ffc01160 ffc00000 00000000 d886a800
ieee1394: received packet: ffc01160 ffc00000 00000000 d886a800
ieee1394: send packet local: ffc01550 ffc0ffff f0000400 04000000
ieee1394: received packet: ffc01550 ffc0ffff f0000400 04000000
ieee1394: send packet local: ffc01570 ffc00000 00000000 04000000
ieee1394: received packet: ffc01570 ffc00000 00000000 04000000
ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00d0035600a886d8]
------------------------
And the dups from messages:
------------------------
Apr  1 10:59:14 coyote init: Entering runlevel: 3
Apr  1 10:59:28 coyote kernel: ohci_hcd 0000:00:02.0: OHCI Host Controller
Apr  1 10:59:15 coyote ieee1394.agent[1462]: ... no drivers for IEEE1394 product 0x/0x/0x
...
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Remapped memory spaces reg 0xf08a0000
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Soft reset finished
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Transmit DMA ctx=0 initialized
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Transmit DMA ctx=1 initialized
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[12]  MMIO=[ec004000-ec0047ff]  Max Packet=[2048]
IR/IT contexts=[4/8]
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: IntEvent: 00020010
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: irq_handler: Bus reset requested
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Cancel request received
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: IntEvent: 00010000
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: SelfID packet 0x807f8c56 received
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: SelfID for this node is 0x807f8c56
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: SelfID complete
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Starting transmit DMA ctx=0
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 10:59:29 coyote kernel: ohci1394: fw-host0: Packet sent to node 60 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
...
-----------------------------
Now I've started a tail on /var/log/messages and plugging in the
turned off camera.. which generated no messages, turning it on now..
-------------------------warning, lots of data--------------------
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00020010
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: irq_handler: Bus reset requested
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Cancel request received
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00010000
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: SelfID packet 0x807f0882 received
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: SelfID packet 0x817f8c74 received
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: SelfID for this node is 0x817f8c74
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: SelfID complete
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Cycle master enabled
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Starting transmit DMA ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x4, speed=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=6 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=6
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x4, speed=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:15 coyote ieee1394.agent[4163]: ... no drivers for IEEE1394 product 0x/0x/0x
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=7 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:15 coyote ieee1394.agent[4177]: ... no drivers for IEEE1394 product 0x/0x/0x
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=7
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x4, speed=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=8 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=8
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x4, speed=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:15 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=9 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=9
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=10 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=10
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=11 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=11
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=12 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=12
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=13 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=13
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=14 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=14
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=15 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=15
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=16 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=16
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=17 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:16 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=17
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=18 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=18
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=19 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=19
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=20 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=20
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=21, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=21 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=21
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=22, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=22 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=22
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=23, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=23 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=23
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=24, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=24 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=24
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=25, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=25 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=25
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=26, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=26 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=26
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=27, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=27 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=27
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=28, tcode=0x4, speed=0
Apr  1 11:26:17 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=28 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=28
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=29, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=29 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=29
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=30, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=30 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=30
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=31, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=31 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=31
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=32, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=32 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=32
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=33, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=33 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=33
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=34, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=34 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=34
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=35, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=35 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=35
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=36, tcode=0x4, speed=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=36 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:18 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=36
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=37, tcode=0x4, speed=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=37 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=37
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=38, tcode=0x4, speed=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=38 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=38
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=39, tcode=0x4, speed=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=39 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:26:19 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=39
Apr  1 11:26:19 coyote kernel: ieee1394: raw1394: /dev/raw1394 device initialized
================
and thats just from turning it on!
Ok, start kino.. it opens on its default edit screen
================
Apr  1 11:30:10 coyote gconfd (root-4321): starting (version 2.6.0), pid 4321 user 'root'
Apr  1 11:30:10 coyote gconfd (root-4321): Resolved address "xml:readonly:/etc/gconf/gconf.xml.mandatory" to a read-only config source at position 0
Apr  1 11:30:10 coyote gconfd (root-4321): Resolved address "xml:readwrite:/root/.gconf" to a writable config source at position 1
Apr  1 11:30:10 coyote gconfd (root-4321): Resolved address "xml:readonly:/etc/gconf/gconf.xml.defaults" to a read-only configsource at position 2
Apr  1 11:30:10 coyote bonobo-activation-server (root-4324): iid OAFIID:BrokenNoType:20000808 has a NULL type
Apr  1 11:30:10 coyote bonobo-activation-server (root-4324): invalid character '#' in iid 'OAFIID:This#!!%$iid%^$%_|~!OAFIID_ContainsBadChars'
================
whats that last line trying to say?
Anyway, switch to its prefs window..
==================lots of data again!================
Apr  1 11:32:48 coyote kernel: raw1394:read_request called
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=40, tcode=0x4, speed=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=40 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=40
Apr  1 11:32:48 coyote kernel: raw1394:read_request called
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=41, tcode=0x4, speed=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=41 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=41
Apr  1 11:32:48 coyote kernel: raw1394:read_request called
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=42, tcode=0x4, speed=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=42 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:48 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=42
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=43, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=43 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=43
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=44, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=44 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=44
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=45, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=45 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=45
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=46, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=46 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=46
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=47, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=47 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=47
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=48, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=48 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=48
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=49, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=49 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=49
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=50, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=50 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=50
Apr  1 11:32:49 coyote kernel: raw1394:read_request called
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=51, tcode=0x4, speed=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:49 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=51 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=51
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=52, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=52 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=52
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=53, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=53 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=53
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=54, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=54 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=54
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=55, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=55 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=55
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=56, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=56 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=56
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=57, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=57 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=57
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=58, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=58 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=58
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=59, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=59 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=59
Apr  1 11:32:50 coyote kernel: raw1394:read_request called
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=60, tcode=0x4, speed=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:50 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=60 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=60
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=61, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=61 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=61
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=62, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=62 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=62
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=63, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=63 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=63
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=0 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=0
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=1 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=1
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=2, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=2 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=2
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=3, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=3 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=3
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=4, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=4 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=4
Apr  1 11:32:51 coyote kernel: raw1394:read_request called
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=5, tcode=0x4, speed=0
Apr  1 11:32:51 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=5 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=5
Apr  1 11:32:52 coyote kernel: raw1394:write_request called
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x1, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=6 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=6
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=6, tcode=0x2, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: cycleTimer: bfbb29b4 timeStamp: 00001bb2
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Starting transmit DMA ctx=1
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=6 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:52 coyote kernel: raw1394:write_request called
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x1, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=7 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=7
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=7, tcode=0x2, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: cycleTimer: bfbe80e7 timeStamp: 00001be8
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:52 coyote kernel: raw1394:write_request called
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x1, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=7 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=8 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=8
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=8, tcode=0x2, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: cycleTimer: bfc1db6e timeStamp: 00001c1d
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:52 coyote kernel: raw1394:write_request called
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x1, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=9 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=8 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=9
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=9, tcode=0x2, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: cycleTimer: bfc570c5 timeStamp: 00001c57
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:52 coyote kernel: raw1394:write_request called
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x1, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=9 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=10 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=10
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=10, tcode=0x2, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: cycleTimer: bfc88594 timeStamp: 00001c88
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=10 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:52 coyote kernel: raw1394:write_request called
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x1, speed=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:52 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=11 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=11
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11, tcode=0x2, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: cycleTimer: bfcbdb14 timeStamp: 00001cbd
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:53 coyote kernel: raw1394:write_request called
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x1, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=12 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=11 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=12
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=12, tcode=0x2, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: cycleTimer: bfcf30c9 timeStamp: 00001cf3
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:53 coyote kernel: raw1394:write_request called
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x1, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=13 ack=0x11 spd=0 dataLength=8 ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=12 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000010
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got RQPkt interrupt status=0x00008412
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x12 spd=0 tcode=0x1 length=28 ctx=0 tlabel=13
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=13, tcode=0x2, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: cycleTimer: bfd2896c timeStamp: 00001d28
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=1
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000002
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got respTxComplete interrupt status=0x00008011
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x2 tLabel=13 ack=0x11 spd=0 data=0x00000000 ctx=1
Apr  1 11:32:53 coyote kernel: raw1394:read_request called
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=14 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=14
Apr  1 11:32:53 coyote kernel: raw1394:read_request called
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=15 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:32:53 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=15
Apr  1 11:32:53 coyote kernel: raw1394:read_request called
====================
And, in the prefs-->ieee1394--->VCR (AV/C) Control,
it has now correctly found and identified the camera.  IT CANNOT DO
this with the debugging turned off!

Ok, now switching kino to the capture screen, poor video is visible 
in the viewfinder as its dark in here.  This locked up kino and I
had to kill it by waiting for kde to ask me if I wanted to stop
the process as it wasn't responding to the close button.  And it 
generated this..
================
Apr  1 11:32:53 coyote last message repeated 11 times
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: IR legacy activated
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Listening enabled on channel 63
Apr  1 11:39:19 coyote kernel: raw1394:read_request called
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=0
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000001
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=16 ack=0x12 spd=0 data=0x00000000 ctx=0
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: IntEvent: 00000020
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008411
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:39:19 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0x6 length=20 ctx=0 tlabel=16
Apr  1 11:39:19 coyote kernel: eived packet: 01e87fa0 b0007800 ffff0080 0f496795
...............evidence the logging path was saturated & dropping data?..........
...............and as much of this is a loop, big snip to near the end.............

Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0xA length=496 ctx=0 tlabel=31
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Split packet rcv'd
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Inserting dma buf ctx=0 idx=10
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0xA length=496 ctx=0 tlabel=31
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Listening disabled on channel 63
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: IntEvent: 00000080
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0xA length=496 ctx=0 tlabel=31
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Single packet rcv'd
Apr  1 11:39:54 coyote kernel: ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=0 tcode=0xA length=496 ctx=0 tlabel=31
Apr  1 11:39:55 coyote kernel: ohci1394: fw-host0: ISO legacy receive context stopped
=================

Kino's capture display screen flashed once as it was initialized, but
that was the last response from kino.  I might add that the above data
was comeing in at considerably less that frame rate for ntsc.  3-5 lines
a second maximum.

The $64K question of course is:  Is there any usefull data here?
And the $32K question: is this so big the server refuses it?  So I
snipped some more.
 
-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



