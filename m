Subject: Slab corruption in sbp2
From: Ben Hsu <benhsu@dslextreme.com>
Message-Id: <1060788853.4315.0.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 13 22:16:38 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

(posted originally by accident to 1394-user)

Hello.

I have the following hardware and kernel:
 - Lucent FW323 1394 controller
 - ADS 1394 HD enclosure, enclosing an IDE drive
 - 2.6.0 test3 kernel with Erik Anderson's SCSI hotplug patch and the
latest (as of Aug 10th) ieee1394 directory

This setup worked in 2.4.20, but has not worked with any 2.6 kernel nor
2.4.21. Either the drive would not be detected, or the boot up will
hang.

With the above kernel, I get a "slab error in check_poison_obj" when the
sbp2 module is loaded. Previously I would get this error when I load the
sbp2 module manually, now it happens a few seconds after I turn on the
drive and the driver is loaded automatically.

I mentioned this on linux1394-user and Stefan said to report it to
linux1394-devel

Thank you for your help. The stack trace is here, and it is followed by
more possibly useful information for /var/log/messages.

-------------------------------------------------------------------
Aug 12 20:10:38 localhost kernel: Slab corruption: start=cb055758,
expend=cb0557b7, problemat=cb055788
Aug 12 20:10:38 localhost kernel: Last user:
[<d0950199>](free_hpsb_packet+0x2b/0x33 [ieee1394])
Aug 12 20:10:38 localhost kernel: Data:
************************************************D5 D6 D6 D6 01 00 00 00
***************************************A5
Aug 12 20:10:38 localhost kernel: Next: 71 F0 2C .99 01 95 D0 71 F0 2C
.....................
Aug 12 20:10:38 localhost kernel: slab error in check_poison_obj():
cache `hpsb_packet': object was modified after freeing
Aug 12 20:10:38 localhost kernel: Call Trace:
Aug 12 20:10:38 localhost kernel:  [<c0138c94>]
check_poison_obj+0x161/0x1a1
Aug 12 20:10:38 localhost kernel:  [<c0138e50>] slab_destroy+0x17c/0x184
Aug 12 20:10:38 localhost kernel:  [<c013aed6>]
reap_timer_fnc+0x126/0x1e7
Aug 12 20:10:38 localhost kernel:  [<c013adb0>] reap_timer_fnc+0x0/0x1e7
Aug 12 20:10:38 localhost kernel:  [<c01227e1>]
run_timer_softirq+0xab/0x167
Aug 12 20:10:38 localhost kernel:  [<c011e9cc>] do_softirq+0x98/0x9a
Aug 12 20:10:38 localhost kernel:  [<c010c121>] do_IRQ+0xd5/0x10d
Aug 12 20:10:38 localhost kernel:  [<c0105000>] rest_init+0x0/0x27
Aug 12 20:10:38 localhost kernel:  [<c010a8a0>]
common_interrupt+0x18/0x20
Aug 12 20:10:38 localhost kernel:  [<c0105000>] rest_init+0x0/0x27
Aug 12 20:10:38 localhost kernel:  [<c0108761>] default_idle+0x23/0x26
Aug 12 20:10:38 localhost kernel:  [<c01087c6>] cpu_idle+0x33/0x35
Aug 12 20:10:38 localhost kernel:  [<c033c673>] start_kernel+0x165/0x18c
Aug 12 20:10:38 localhost kernel:  [<c033c3ea>]
----------------------------------------------------------------

There was more in /var/log/messages, which I have included below:

Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00020010
Aug 12 20:10:22 localhost kernel: ohci1394_0: irq_handler: Bus reset
requested
Aug 12 20:10:22 localhost kernel: ohci1394_0: Cancel request received
Aug 12 20:10:22 localhost kernel: ohci1394_0: Got RQPkt interrupt
status=0x00008409
Aug 12 20:10:22 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00010000
Aug 12 20:10:22 localhost kernel: ohci1394_0: SelfID interrupt received
(phyid 1, root)
Aug 12 20:10:22 localhost kernel: ohci1394_0: SelfID packet 0x807f8792
received
Aug 12 20:10:22 localhost kernel: ohci1394_0: SelfID packet 0x817f8c74
received
Aug 12 20:10:22 localhost kernel: ohci1394_0: SelfID for this node is
0x817f8c74
Aug 12 20:10:22 localhost kernel: ohci1394_0: SelfID complete
Aug 12 20:10:22 localhost kernel: ohci1394_0:
PhyReqFilter=ffffffffffffffff
Aug 12 20:10:22 localhost kernel: ohci1394_0: Cycle master enabled
Aug 12 20:10:22 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=3, tcode=0x4, speed=2
Aug 12 20:10:22 localhost kernel: ohci1394_0: Starting transmit DMA
ctx=0
Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:22 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008003
Aug 12 20:10:22 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x03 ack=0x3 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:22 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=4, tcode=0x4, speed=2
Aug 12 20:10:22 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:22 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:22 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x04 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:22 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:22 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:22 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=56
Aug 12 20:10:22 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=5, tcode=0x4, speed=2
Aug 12 20:10:22 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:22 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:22 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x05 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:22 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:22 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:22 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:22 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=57
Aug 12 20:10:23 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=6, tcode=0x4, speed=2
Aug 12 20:10:23 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:23 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:23 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x06 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:23 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:23 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:23 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=59
Aug 12 20:10:23 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=7, tcode=0x4, speed=2
Aug 12 20:10:23 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:23 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:23 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x07 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:23 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:23 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:23 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=61
Aug 12 20:10:23 localhost kernel: ieee1394: Node 0-00:1023 has
non-standard ROM format (0 quads), cannot parse
Aug 12 20:10:23 localhost kernel: ohci1394_0: Inserting packet for node
0-63:1023, tlabel=1, tcode=0x0, speed=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:23 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008011
Aug 12 20:10:23 localhost kernel: ohci1394_0: Packet sent to node 63
tcode=0x0 tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: Inserting packet for node
0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:23 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:23 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008011
Aug 12 20:10:23 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:29 localhost kernel: ohci1394_0: IntEvent: 00020010
Aug 12 20:10:29 localhost kernel: ohci1394_0: irq_handler: Bus reset
requested
Aug 12 20:10:29 localhost kernel: ohci1394_0: Cancel request received
Aug 12 20:10:29 localhost kernel: ohci1394_0: Got RQPkt interrupt
status=0x00008409
Aug 12 20:10:29 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:29 localhost kernel: ohci1394_0: IntEvent: 00010000
Aug 12 20:10:29 localhost kernel: ohci1394_0: SelfID interrupt received
(phyid 1, root)
Aug 12 20:10:29 localhost kernel: ohci1394_0: SelfID packet 0x807f8792
received
Aug 12 20:10:29 localhost kernel: ohci1394_0: SelfID packet 0x817f8c74
received
Aug 12 20:10:29 localhost kernel: ohci1394_0: SelfID for this node is
0x817f8c74
Aug 12 20:10:29 localhost kernel: ohci1394_0: SelfID complete
Aug 12 20:10:29 localhost kernel: ohci1394_0:
PhyReqFilter=ffffffffffffffff
Aug 12 20:10:29 localhost kernel: ohci1394_0: Cycle master enabled
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=8, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Starting transmit DMA
ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x08 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=9, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x09 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel:  IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x37 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=56, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x38 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=57, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x39 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=58, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x3A ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=59, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x3B ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=60, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x3C ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=61, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x3D ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=62, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x3E ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=63, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x3F ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=0, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x00 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=1, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x01 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=2, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x02 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=3, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x03 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:30 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:30 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:30 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:30 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=4, tcode=0x4, speed=2
Aug 12 20:10:30 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:30 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x04 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=5, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x05 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=6, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x06 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=7, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x07 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=8, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x08 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=9, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x09 ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost login(pam_unix)[3845]: session opened for user
root by LOGIN(uid=0)
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost  -- root[3845]: ROOT LOGIN ON tty2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=10, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x0A ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=11, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x0B ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=12, tcode=0x4, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x4 tLabel=0x0C ack=0x12 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=51
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-63:1023, tlabel=2, tcode=0x0, speed=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008011
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 63
tcode=0x0 tLabel=0x02 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:0000, tlabel=0, tcode=0x0, speed=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008011
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Aug 12 20:10:31 localhost kernel: sbp2: $Rev$ Ben Collins
<bcollins@debian.org>
Aug 12 20:10:31 localhost kernel: scsi1 : SCSI emulation for IEEE-1394
SBP-2 Devices
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=13, tcode=0x1, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x1 tLabel=0x0D ack=0x12 spd=0 dataLength=8 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=60
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000010
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RQPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=60
Aug 12 20:10:31 localhost kernel: ieee1394: sbp2: Logged into SBP-2
device
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=14, tcode=0x0, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x0 tLabel=0x0E ack=0x12 spd=0 data=0x0F000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=61
Aug 12 20:10:31 localhost kernel: ohci1394_0: Inserting packet for node
0-00:1023, tlabel=15, tcode=0x0, speed=2
Aug 12 20:10:31 localhost kernel: ohci1394_0: Waking transmit DMA ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000001
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got reqTxComplete
interrupt status=0x00008012
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet sent to node 0
tcode=0x0 tLabel=0x0F ack=0x12 spd=0 data=0x0F000000 ctx=0
Aug 12 20:10:31 localhost kernel: ohci1394_0: IntEvent: 00000020
Aug 12 20:10:31 localhost kernel: ohci1394_0: Got RSPkt interrupt
status=0x00008451
Aug 12 20:10:31 localhost kernel: ohci1394_0: Single packet rcv'd
Aug 12 20:10:31 localhost kernel: ohci1394_0: Packet received from node
0 ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=61
Aug 12 20:10:38 localhost kernel: Slab corruption: start=cb055758,
expend=cb0557b7, problemat=cb055788
Aug 12 20:10:38 localhost kernel: Last user:
[<d0950199>](free_hpsb_packet+0x2b/0x33 [ieee1394])
Aug 12 20:10:38 localhost kernel: Data:
************************************************D5 D6 D6 D6 01 00 00 00
***************************************A5
Aug 12 20:10:38 localhost kernel: Next: 71 F0 2C .99 01 95 D0 71 F0 2C
.....................
Aug 12 20:10:38 localhost kernel: slab error in check_poison_obj():
cache `hpsb_packet': object was modified after freeing
Aug 12 20:10:38 localhost kernel: Call Trace:
Aug 12 20:10:38 localhost kernel:  [<c0138c94>]
check_poison_obj+0x161/0x1a1
Aug 12 20:10:38 localhost kernel:  [<c0138e50>] slab_destroy+0x17c/0x184
Aug 12 20:10:38 localhost kernel:  [<c013aed6>]
reap_timer_fnc+0x126/0x1e7
Aug 12 20:10:38 localhost kernel:  [<c013adb0>] reap_timer_fnc+0x0/0x1e7
Aug 12 20:10:38 localhost kernel:  [<c01227e1>]
run_timer_softirq+0xab/0x167
Aug 12 20:10:38 localhost kernel:  [<c011e9cc>] do_softirq+0x98/0x9a
Aug 12 20:10:38 localhost kernel:  [<c010c121>] do_IRQ+0xd5/0x10d
Aug 12 20:10:38 localhost kernel:  [<c0105000>] rest_init+0x0/0x27
Aug 12 20:10:38 localhost kernel:  [<c010a8a0>]
common_interrupt+0x18/0x20
Aug 12 20:10:38 localhost kernel:  [<c0105000>] rest_init+0x0/0x27
Aug 12 20:10:38 localhost kernel:  [<c0108761>] default_idle+0x23/0x26
Aug 12 20:10:38 localhost kernel:  [<c01087c6>] cpu_idle+0x33/0x35
Aug 12 20:10:38 localhost kernel:  [<c033c673>] start_kernel+0x165/0x18c
Aug 12 20:10:38 localhost kernel:  [<c033c3ea>]
unknown_bootoption+0x0/0xfd
Aug 12 20:10:38 localhost kernel:






