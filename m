Message-Id: <200403102240.i2AMeNe5010852@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Shared Interrupt problems?
In-Reply-To: <404DC97A.3050506@controlnet.com>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-424238335-1078958591=:6281"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 15:28:06 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: mknecht@controlnet.com

---1463798016-424238335-1078958591=:6281
Content-Type: TEXT/plain; charset=us-ascii

On  9 Mar, Mark Knecht wrote:
> Hi,
>     Is there any (known) reason why I should see /var/log/syslog filling 
> up with endless messages like this:
> 
> Mar  9 05:22:01 Gentoo2 syslogd 1.4.1: restart.
> Mar  9 05:22:02 Gentoo2 kernel: klogd 1.4.1, log source = /proc/kmsg 
> started.
> Mar  9 05:22:02 Gentoo2 kernel: Cannot find map file.
> Mar  9 05:22:02 Gentoo2 kernel: Loaded 115 symbols from 4 modules.
> Mar  9 05:22:02 Gentoo2 kernel: i1394_0: Got phy packet ctx=0 ... discarded
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: IntEvent: 00000010
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Got RQPkt interrupt 
> status=0x0000940
> 9
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Single packet rcv'd
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Got phy packet ctx=0 ... 
> discarded

The status 0x00009409 means (quotes from OHCI 1.1):

run = The run bit is set by software to enable descriptor
  processing for a context and cleared by software to stop
  descriptor processing. The Host Controller shall only
  change this bit on a hardware or software reset to set it
  to 0.

wake = Software sets this bit to 1 to cause the Host Controller
  to continue or resume descriptor processing. The Host
  Controller shall clear this bit on every descriptor fetch.

active = The Host Controller sets this bit to 1 when it is
  processing descriptors.

speed = S100

evt_bus_reset = Identifies a PHY packet in the receive buffer as
  being the synthesized bus reset packet.
  To assist software in determining which asynchronous request
  packets arrived before and after a bus reset, necessary since
  node numbers may have changed, the Host Controller inserts a
  synthesized PHY packet into the AR DMA Request Context buffer
  (if active) as soon as a bus reset condition is detected.
  The bus reset interrupt (IntEvent.busReset) is independent of
  the time when this packet goes from the FIFO into a host
  buffer. This interrupt shall occur as soon as possible after
  a bus reset has been detected. The bus-reset packet is no
  different from any other packet going into the AR Request
  buffer in that IntEvent.RQPkt will be generated like it would
  for other packets.

So it looks like the card generates synthesized bus reset packets
and the respective interrupt over and over again. But actual bus
reset interrupts are not generated, at least according to the log
snippet in the parent post.

For reference, I attached a log that Mark posted yesterday at
linux1394-user. The initial bus reset event is reported in this
log.

Maybe the Audigy needs some hint by the driver that one
synthesized bus reset packet per reset is already just about
enough? If so, how could we pass the hint down?
-- 
Stefan Richter
-=====-=-=-- --== -=-=-
http://arcgraph.de/sr/

---1463798016-424238335-1078958591=:6281
Content-Type: TEXT/plain; name="dmesg.txt"
Content-Disposition: attachment; filename="dmesg.txt"

ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 00:09.2
ohci1394_0: Remapped memory spaces reg 0xe092e000
ohci1394_0: Soft reset finished
ohci1394_0: Iso contexts reg: 000000a8 implemented: 0000000f
ohci1394_0: 4 iso receive contexts available
ohci1394_0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394_0: 8 iso transmit contexts available
ohci1394_0: GUID: 00023c00:21074a52
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=1 initialized
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[d6800000-d68007ff]  Max Packet=[2048]
ohci1394_0: request csr_rom address: df3a9000
ieee1394: CSR: setting expire to 10, HZ=100
ohci1394_0: IntEvent: 00020010
ohci1394_0: irq_handler: Bus reset requested
ohci1394_0: Cancel request received
ohci1394_0: Got RQPkt interrupt status=0x00008409
ohci1394_0: Single packet rcv'd
ohci1394_0: Got phy packet ctx=0 ... discarded
ohci1394_0: IntEvent: 00010000
ohci1394_0: SelfID interrupt received (phyid 0, root)
ohci1394_0: SelfID packet 0x807f8c52 received
ieee1394: Including SelfID 0x528c7f80
ohci1394_0: SelfID for this node is 0x807f8c52
ohci1394_0: SelfID complete
ohci1394_0: PhyReqFilter=ffffffffffffffff
ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
ieee1394: NodeMgr: Processing host reset for knodemgrd_0
raw1394: /dev/raw1394 device initialized
sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
ieee1394: Initiating ConfigROM request for node 0-00:1023
ieee1394: send packet local: ffc00140 ffc0ffff f0000400
ieee1394: received packet: ffc00140 ffc0ffff f0000400
ieee1394: send packet local: ffc00160 ffc00000 00000000 8b120404
ieee1394: received packet: ffc00160 ffc00000 00000000 8b120404
ieee1394: send packet local: ffc00540 ffc0ffff f0000404
ieee1394: received packet: ffc00540 ffc0ffff f0000404
ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
ieee1394: send packet local: ffc00940 ffc0ffff f0000408
ieee1394: received packet: ffc00940 ffc0ffff f0000408
ieee1394: send packet local: ffc00960 ffc00000 00000000 02a000e0
ieee1394: received packet: ffc00960 ffc00000 00000000 02a000e0
ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
ieee1394: received packet: ffc00d40 ffc0ffff f000040c
ieee1394: send packet local: ffc00d60 ffc00000 00000000 003c0200
ieee1394: received packet: ffc00d60 ffc00000 00000000 003c0200
ieee1394: send packet local: ffc01140 ffc0ffff f0000410
ieee1394: received packet: ffc01140 ffc0ffff f0000410
ieee1394: send packet local: ffc01160 ffc00000 00000000 524a0721
ieee1394: received packet: ffc01160 ffc00000 00000000 524a0721
ieee1394: send packet local: ffc01540 ffc0ffff f0000400
ieee1394: received packet: ffc01540 ffc0ffff f0000400
ieee1394: send packet local: ffc01560 ffc00000 00000000 8b120404
ieee1394: received packet: ffc01560 ffc00000 00000000 8b120404
ieee1394: send packet local: ffc01940 ffc0ffff f0000414
ieee1394: received packet: ffc01940 ffc0ffff f0000414
ieee1394: send packet local: ffc01960 ffc00000 00000000 760f0300
ieee1394: received packet: ffc01960 ffc00000 00000000 760f0300
ieee1394: send packet local: ffc01d40 ffc0ffff f0000418
ieee1394: received packet: ffc01d40 ffc0ffff f0000418
ieee1394: send packet local: ffc01d60 ffc00000 00000000 28000803
ieee1394: received packet: ffc01d60 ffc00000 00000000 28000803
ieee1394: send packet local: ffc02140 ffc0ffff f000041c
ieee1394: received packet: ffc02140 ffc0ffff f000041c
ieee1394: send packet local: ffc02160 ffc00000 00000000 02000081
ieee1394: received packet: ffc02160 ffc00000 00000000 02000081
ieee1394: send packet local: ffc02540 ffc0ffff f0000424
ieee1394: received packet: ffc02540 ffc0ffff f0000424
ieee1394: send packet local: ffc02560 ffc00000 00000000 ab030600
ieee1394: received packet: ffc02560 ffc00000 00000000 ab030600
ieee1394: send packet local: ffc02940 ffc0ffff f0000420
ieee1394: received packet: ffc02940 ffc0ffff f0000420
ieee1394: send packet local: ffc02960 ffc00000 00000000 c083000c
ieee1394: received packet: ffc02960 ffc00000 00000000 c083000c
ieee1394: NodeMgr: raw=0xe000a002 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=0 max_rec=2048 gen=0 lspd=2
ieee1394: send packet local: ffc02d40 ffc0ffff f0000400
ieee1394: received packet: ffc02d40 ffc0ffff f0000400
ieee1394: send packet local: ffc02d60 ffc00000 00000000 8b120404
ieee1394: received packet: ffc02d60 ffc00000 00000000 8b120404
ieee1394: send packet local: ffc03140 ffc0ffff f0000414
ieee1394: received packet: ffc03140 ffc0ffff f0000414
ieee1394: send packet local: ffc03160 ffc00000 00000000 760f0300
ieee1394: received packet: ffc03160 ffc00000 00000000 760f0300
ieee1394: send packet local: ffc03540 ffc0ffff f0000418
ieee1394: received packet: ffc03540 ffc0ffff f0000418
ieee1394: send packet local: ffc03560 ffc00000 00000000 28000803
ieee1394: received packet: ffc03560 ffc00000 00000000 28000803
ieee1394: send packet local: ffc03940 ffc0ffff f000041c
ieee1394: received packet: ffc03940 ffc0ffff f000041c
ieee1394: send packet local: ffc03960 ffc00000 00000000 02000081
ieee1394: received packet: ffc03960 ffc00000 00000000 02000081
ieee1394: send packet local: ffc03d40 ffc0ffff f0000424
ieee1394: received packet: ffc03d40 ffc0ffff f0000424
ieee1394: send packet local: ffc03d60 ffc00000 00000000 ab030600
ieee1394: received packet: ffc03d60 ffc00000 00000000 ab030600
ieee1394: send packet local: ffc04140 ffc0ffff f0000428
ieee1394: received packet: ffc04140 ffc0ffff f0000428
ieee1394: send packet local: ffc04160 ffc00000 00000000 00000000
ieee1394: received packet: ffc04160 ffc00000 00000000 00000000
ieee1394: send packet local: ffc04540 ffc0ffff f000042c
ieee1394: received packet: ffc04540 ffc0ffff f000042c
ieee1394: send packet local: ffc04560 ffc00000 00000000 00000000
ieee1394: received packet: ffc04560 ffc00000 00000000 00000000
ieee1394: send packet local: ffc04940 ffc0ffff f0000430
ieee1394: received packet: ffc04940 ffc0ffff f0000430
ieee1394: send packet local: ffc04960 ffc00000 00000000 756e694c
ieee1394: received packet: ffc04960 ffc00000 00000000 756e694c
ieee1394: send packet local: ffc04d40 ffc0ffff f0000434
ieee1394: received packet: ffc04d40 ffc0ffff f0000434
ieee1394: send packet local: ffc04d60 ffc00000 00000000 484f2078
ieee1394: received packet: ffc04d60 ffc00000 00000000 484f2078
ieee1394: send packet local: ffc05140 ffc0ffff f0000438
ieee1394: received packet: ffc05140 ffc0ffff f0000438
ieee1394: send packet local: ffc05160 ffc00000 00000000 312d4943
ieee1394: received packet: ffc05160 ffc00000 00000000 312d4943
ieee1394: send packet local: ffc05540 ffc0ffff f000043c
ieee1394: received packet: ffc05540 ffc0ffff f000043c
ieee1394: send packet local: ffc05560 ffc00000 00000000 00343933
ieee1394: received packet: ffc05560 ffc00000 00000000 00343933
ieee1394: send packet local: ffc05940 ffc0ffff f0000420
ieee1394: received packet: ffc05940 ffc0ffff f0000420
ieee1394: send packet local: ffc05960 ffc00000 00000000 c083000c
ieee1394: received packet: ffc05960 ffc00000 00000000 c083000c
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00023c0021074a52]
ieee1394: send packet 100: ffff0100 ffc0ffff f0000234 1f0000c0
ohci1394_0: Inserting packet for node 0-63:1023, tlabel=0, tcode=0x0, speed=0
ohci1394_0: Starting transmit DMA ctx=0
ohci1394_0: IntEvent: 00000001
ohci1394_0: Got reqTxComplete interrupt status=0x00008011
ohci1394_0: Packet sent to node 63 tcode=0x0 tLabel=0x00 ack=0x11 spd=0 data=0x1F0000C0 ctx=0

---1463798016-424238335-1078958591=:6281--



