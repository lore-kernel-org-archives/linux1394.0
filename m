Message-ID: <3E15B195.9080200@t-online.de>
From: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
MIME-Version: 1.0
Subject: Problems with nForce2 Firewire
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  3 07:52:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have a ASUS A7N8X board based on the nVidia nForce2 Chipset, which
has an intergrated FW OHCI Host Bridge:

00:0d.0 Class 0c00: 10de:006e (rev a3) (prog-if 10)
         Subsystem: 1043:809a
         Flags: bus master, 66Mhz, fast devsel, latency 0, IRQ 12
         Memory at dd083000 (32-bit, non-prefetchable) [size=2K]
         Memory at dd084000 (32-bit, non-prefetchable) [size=64]
         Capabilities: <available only to root>

The interface is detected, but the Oxsemi 911 Interface on the
bus is not.

Here's what the kernel log (with verbose debugging) has to say:

ohci1394: $Rev: 578 $ Ben Collins <bcollins@debian.org>
ohci1394_0: Remapped memory spaces reg 0xe1cb7000
ohci1394_0: Soft reset finished
ohci1394_0: Iso contexts reg: 000000a8 implemented: 0000000f
ohci1394_0: 4 iso receive contexts available
ohci1394_0: Iso contexts reg: 00000098 implemented: 0000000f
ohci1394_0: 4 iso transmit contexts available
ohci1394_0: GUID: 00e01800:000c5734
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=1 initialized
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=0 initialized
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[12]  MMIO=[dd083000-dd0837ff]  Max 
Packet=[2048]
ohci1394_0: request csr_rom address: ca9dc000
ohci1394_0: devctl: Bus reset requested
ohci1394_0: IntEvent: 00030010
ohci1394_0: irq_handler: Bus reset requested
ohci1394_0: Cancel request received
ohci1394_0: Got RQPkt interrupt status=0x00008409
ohci1394_0: SelfID interrupt received (phyid 0, not root)
ohci1394_0: SelfID packet 0x807f8862 received
ohci1394_0: SelfID for this node is 0x807f8862
ohci1394_0: SelfID packet 0x817f8470 received
ohci1394_0: SelfID complete
ohci1394_0: PhyReqFilter=0000000000000000

ohci1394_0: IntEvent: 00020000
ohci1394_0: irq_handler: Bus reset requested
ohci1394_0: Cancel request received
ohci1394_0: Single packet rcv'd

Here it stops, where the other Firewire controller that I have
(Lucent FW323) would continue and finally detect the device.

 From a quick inspection of the source code, it seems that the
value in 'PhyReqFilter' is the problem.

Can anybody give a hint what I could change to the source
or try next?

Thanks,

Jo Deisenhofer




