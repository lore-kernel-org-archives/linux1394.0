Message-ID: <1068219305.3fabbba98d1f7@webmail.netregistry.net>
From: Dmitri Katchalov <dmitrik@users.sourceforge.net>
Subject: ohci1394 continued...
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  7 07:36:03 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings,

I enabled verbose debug and I got some more information.
Log attached. I snipped a few hundred MBs to make it more
manageable:) I'm open to any suggestions.

Regards,
Dmitri


Nov  8 10:40:08 box kernel: ohci1394: $Rev: 1067 $ Ben Collins <bcollins@debian.org>
Nov  8 10:40:08 box kernel: ohci1394_0: Remapped memory spaces reg 0xf89d1000
Nov  8 10:40:08 box kernel: ohci1394_0: Soft reset finished
Nov  8 10:40:08 box kernel: ohci1394_0: Iso contexts reg: 000000a8 implemented:
0000000f
Nov  8 10:40:08 box kernel: ohci1394_0: 4 iso receive contexts available
Nov  8 10:40:08 box kernel: ohci1394_0: Iso contexts reg: 00000098 implemented:
000000ff
Nov  8 10:40:08 box kernel: ohci1394_0: 8 iso transmit contexts available
Nov  8 10:40:08 box kernel: ohci1394_0: GUID: 00508d00:00f067f0
Nov  8 10:40:08 box kernel: ohci1394_0: Receive DMA ctx=0 initialized
Nov  8 10:40:08 box kernel: ohci1394_0: Receive DMA ctx=0 initialized
Nov  8 10:40:08 box kernel: ohci1394_0: Transmit DMA ctx=0 initialized
Nov  8 10:40:08 box kernel: ohci1394_0: Transmit DMA ctx=1 initialized
Nov  8 10:40:08 box kernel: ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[17] 
MMIO=[f2008000-f20087ff]  Max Packet=[2048]
Nov  8 10:40:08 box kernel: ohci1394_0: request csr_rom address: ed477000
Nov  8 10:40:08 box kernel: ieee1394: CSR: setting expire to 98, HZ=1000
Nov  8 10:40:08 box kernel: Debug: sleeping function called from invalid context
at mm/slab.c:1856
Nov  8 10:40:08 box kernel: in_atomic():1, irqs_disabled():0
Nov  8 10:40:08 box kernel: Call Trace:
Nov  8 10:40:08 box kernel:  [__might_sleep+171/201] __might_sleep+0xab/0xc9
Nov  8 10:40:08 box kernel:  [kmem_cache_alloc+464/469] kmem_cache_alloc+0x1d0/0x1d5
Nov  8 10:40:08 box kernel:  [dup_task_struct+41/218] dup_task_struct+0x29/0xda
Nov  8 10:40:08 box kernel:  [copy_process+192/3524] copy_process+0xc0/0xdc4
Nov  8 10:40:08 box kernel:  [vt_console_print+107/790] vt_console_print+0x6b/0x316
Nov  8 10:40:08 box kernel:  [do_fork+77/375] do_fork+0x4d/0x177
Nov  8 10:40:08 box kernel:  [call_console_drivers+117/314]
call_console_drivers+0x75/0x13a
Nov  8 10:40:08 box kernel:  [kernel_thread+133/143] kernel_thread+0x85/0x8f
Nov  8 10:40:08 box kernel:  [_end+945223603/1069536040]
nodemgr_host_thread+0x0/0x19a [ieee1394]
Nov  8 10:40:08 box kernel:  [kernel_thread_helper+0/11]
kernel_thread_helper+0x0/0xb
Nov  8 10:40:08 box kernel:  [_end+945224747/1069536040]
nodemgr_add_host+0x106/0x15d [ieee1394]
Nov  8 10:40:08 box kernel:  [_end+945223603/1069536040]
nodemgr_host_thread+0x0/0x19a [ieee1394]
Nov  8 10:40:08 box kernel:  [_end+945206139/1069536040]
highlevel_add_host+0x90/0x9e [ieee1394]
Nov  8 10:40:08 box kernel:  [_end+945203098/1069536040] hpsb_add_host+0x6f/0x95
[ieee1394]
Nov  8 10:40:08 box kernel:  [_end+945597593/1069536040]
ohci1394_pci_probe+0x480/0x60f [ohci1394]
Nov  8 10:40:08 box kernel:  [_end+945586865/1069536040]
ohci_irq_handler+0x0/0xb74 [ohci1394]
Nov  8 10:40:08 box kernel:  [pci_device_probe_static+77/94]
pci_device_probe_static+0x4d/0x5e
Nov  8 10:40:08 box kernel:  [__pci_device_probe+56/75] __pci_device_probe+0x38/0x4b
Nov  8 10:40:08 box kernel:  [pci_device_probe+44/72] pci_device_probe+0x2c/0x48
Nov  8 10:40:08 box kernel:  [bus_match+61/101] bus_match+0x3d/0x65
Nov  8 10:40:08 box kernel:  [driver_attach+89/131] driver_attach+0x59/0x83
Nov  8 10:40:08 box kernel:  [bus_add_driver+158/177] bus_add_driver+0x9e/0xb1
Nov  8 10:40:08 box kernel:  [pci_register_driver+122/154]
pci_register_driver+0x7a/0x9a
Nov  8 10:40:08 box kernel:  [_end+945128253/1069536040] ohci1394_init+0x15/0x3e
[ohci1394]
Nov  8 10:40:08 box kernel:  [sys_init_module+381/788] sys_init_module+0x17d/0x314
Nov  8 10:40:08 box kernel:  [syscall_call+7/11] syscall_call+0x7/0xb
Nov  8 10:40:08 box kernel: 
Nov  8 10:40:08 box kernel: ohci1394_0: IntEvent: 00020010
Nov  8 10:40:08 box kernel: ohci1394_0: irq_handler: Bus reset requested
Nov  8 10:40:08 box kernel: ohci1394_0: Cancel request received
Nov  8 10:40:08 box kernel: ohci1394_0: Got RQPkt interrupt status=0x00008409
Nov  8 10:40:08 box kernel: ohci1394_0: Single packet rcv'd
Nov  8 10:40:08 box kernel: ohci1394_0: Got phy packet ctx=0 ... discarded
Nov  8 10:40:08 box kernel: ohci1394_0: IntEvent: 00010000
Nov  8 10:40:08 box kernel: ohci1394_0: SelfID interrupt received (phyid 0, root)
Nov  8 10:40:08 box kernel: ohci1394_0: SelfID packet 0x807f8c56 received
Nov  8 10:40:08 box kernel: ieee1394: Including SelfID 0x568c7f80
Nov  8 10:40:08 box kernel: ohci1394_0: SelfID for this node is 0x807f8c56
Nov  8 10:40:08 box kernel: ohci1394_0: SelfID complete
Nov  8 10:40:08 box kernel: ohci1394_0: PhyReqFilter=ffffffffffffffff
Nov  8 10:40:08 box kernel: ieee1394: selfid_complete called with successful
SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Nov  8 10:40:08 box kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Nov  8 10:40:08 box kernel: ieee1394: Initiating ConfigROM request for node
0-00:1023
Nov  8 10:40:08 box kernel: ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Nov  8 10:40:08 box kernel: ieee1394: received packet: ffc00140 ffc0ffff f0000400
Nov  8 10:40:08 box kernel: ieee1394: send packet local: ffc00160 ffc00000
00000000 d9e40404
Nov  8 10:40:08 box kernel: ieee1394: received packet: ffc00160 ffc00000
00000000 d9e40404

[snipped about 20-30 similar messages]

Nov  8 10:40:08 box kernel: ieee1394: send packet local: ffc05960 ffc00000
00000000 c083000c
Nov  8 10:40:08 box kernel: ieee1394: received packet: ffc05960 ffc00000
00000000 c083000c
Nov  8 10:40:08 box kernel: ieee1394: Host added: ID:BUS[0-00:1023] 
GUID[00508d0000f067f0]
Nov  8 10:40:08 box kernel: ieee1394: send packet 100: ffff0100 ffc0ffff
f0000234 1f0000c0
Nov  8 10:40:08 box kernel: ohci1394_0: Inserting packet for node 0-63:1023,
tlabel=0, tcode=0x0, speed=0
Nov  8 10:40:08 box kernel: ohci1394_0: Starting transmit DMA ctx=0
Nov  8 10:40:08 box kernel: ohci1394_0: IntEvent: 00000001
Nov  8 10:40:08 box kernel: ohci1394_0: Got reqTxComplete interrupt
status=0x00008011
Nov  8 10:40:08 box kernel: ohci1394_0: Packet sent to node 63 tcode=0x0
tLabel=0x00 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Nov  8 10:40:13 box kernel: raw1394: /dev/raw1394 device initialized

[Plugging in the device]

Nov  8 10:55:24 box kernel: ohci1394_0: IntEvent: 00020010
Nov  8 10:55:24 box kernel: ohci1394_0: irq_handler: Bus reset requested
Nov  8 10:55:24 box kernel: ohci1394_0: Cancel request received
Nov  8 10:55:24 box kernel: ohci1394_0: Got RQPkt interrupt status=0x00008409
Nov  8 10:55:24 box kernel: ohci1394_0: Single packet rcv'd
Nov  8 10:55:24 box kernel: ohci1394_0: Got phy packet ctx=0 ... discarded

[4 lines below repeated about 2000000 times]

Nov  8 10:57:43 box kernel: ohci1394_0: Got RQPkt interrupt status=0x00009409
Nov  8 10:57:43 box kernel: ohci1394_0: Single packet rcv'd
Nov  8 10:57:43 box kernel: ohci1394_0: Got phy packet ctx=0 ... discarded
Nov  8 10:57:43 box kernel: ohci1394_0: IntEvent: 00000010

Nov  8 10:57:43 box kernel: ohci1394_0: Got RQPkt interrupt status=0x00009409
Nov  8 10:57:43 box kernel: ohci1394_0: Single packet rcv'd
Nov  8 10:57:43 box kernel: ohci1394_0: Got phy packet ctx=0 ... discarded

[Unplugging the device]

Nov  8 10:57:43 box kernel: ohci1394_0: IntEvent: 00010000
Nov  8 10:57:43 box kernel: ohci1394_0: SelfID interrupt received (phyid 0, root)
Nov  8 10:57:43 box kernel: ohci1394_0: SelfID packet 0x807f8c56 received
Nov  8 10:57:43 box kernel: ieee1394: Including SelfID 0x568c7f80
Nov  8 10:57:43 box kernel: ohci1394_0: SelfID for this node is 0x807f8c56
Nov  8 10:57:43 box kernel: ohci1394_0: SelfID complete
Nov  8 10:57:43 box kernel: ohci1394_0: PhyReqFilter=ffffffffffffffff
Nov  8 10:57:43 box kernel: ieee1394: selfid_complete called with successful
SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Nov  8 10:57:43 box kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Nov  8 10:57:44 box kernel: ieee1394: Initiating ConfigROM request for node
0-00:1023
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc05d40 ffc0ffff f0000400
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc05d40 ffc0ffff f0000400
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc05d60 ffc00000
00000000 d9e40404
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc05d60 ffc00000
00000000 d9e40404
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06140 ffc0ffff f0000404
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06140 ffc0ffff f0000404
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06160 ffc00000
00000000 34393331
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06160 ffc00000
00000000 34393331
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06540 ffc0ffff f0000408
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06540 ffc0ffff f0000408
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06560 ffc00000
00000000 02a000e0
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06560 ffc00000
00000000 02a000e0
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06940 ffc0ffff f000040c
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06940 ffc0ffff f000040c
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06960 ffc00000
00000000 008d5000
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06960 ffc00000
00000000 008d5000
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06d40 ffc0ffff f0000410
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06d40 ffc0ffff f0000410
Nov  8 10:57:44 box kernel: ieee1394: send packet local: ffc06d60 ffc00000
00000000 f067f000
Nov  8 10:57:44 box kernel: ieee1394: received packet: ffc06d60 ffc00000
00000000 f067f000
Nov  8 10:57:44 box kernel: ieee1394: send packet 100: ffff0500 ffc0ffff
f0000234 1f0000c0
Nov  8 10:57:44 box kernel: ohci1394_0: Inserting packet for node 0-63:1023,
tlabel=1, tcode=0x0, speed=0
Nov  8 10:57:44 box kernel: ohci1394_0: Starting transmit DMA ctx=0
Nov  8 10:57:44 box kernel: ohci1394_0: IntEvent: 00000001
Nov  8 10:57:44 box kernel: ohci1394_0: Got reqTxComplete interrupt
status=0x00008011
Nov  8 10:57:44 box kernel: ohci1394_0: Packet sent to node 63 tcode=0x0
tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0






