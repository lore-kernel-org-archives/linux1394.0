Message-ID: <20040325175923.77423.qmail@web40414.mail.yahoo.com>
From: Todd <to_dd@yahoo.com>
Subject: video1394/ieee1394/dvconnect running on PPC 
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 10:00:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I'm working on running dvconnect on a PPC with a cPCI
firewire card.  I am using the video1394 driver, since
it is available with the sources delivered with my
2.4.18 kernel from Timesys.  dvconnect is talking with
the video1394 driver, but once the DMA channel is
established it appears to stop listening on channel
63:

bash-2.05# dmesg -c
mask: 8000000000000000 usage: 0000000000000000
video1394_0: Iso receive DMA: 8 buffers of size 163840
allocated for a frame size 163840, each with 41 prgs
video1394_0: iso context 1 listen on channel 63
video1394_0: Starting iso DMA ctx=1
video1394_0: Iso receive context 1 stop listening on
channel 63
video1394_0: Freeing dma_iso_ctx 1
ohci1394_0: IntEvent: 00000080
ohci1394_0: Got isochRx interrupt status=0xD0008400
isoRecvIntEvent=00000002
video1394_0: Iso event Recv: 00000002 Xmit: 00000000
video1394_0: Iso receive event received but context
not allocated

I noticed that I don't have an entry in /proc/bus/ for
ieee1394/devices.  Is this something that I can
correct ??  I have used gscan on the pc to validate
the presence of firewire devices on the bus, but I
think it requires X windows to run....is there another
tool available to see devices on the firewire bus ??

thanks in advance for any help.

best regards,
Todd



Here is the debug output when the modules are
installed:
ohci1394: $Revision: 1.80 $ Ben Collins
<bcollins@debian.org>
ohci1394_0: Remapped memory spaces reg 0xf7fff800
ohci1394_0: Soft reset finished
ohci1394_0: GUID: 0030db00:000010a7
ohci1394_0: Iso contexts reg: 000000a8 implemented:
0000000f
ohci1394_0: 4 iso receive contexts available
ohci1394_0: Iso contexts reg: 00000098 implemented:
000000ff
ohci1394_0: 8 iso transmit contexts available
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Receive DMA ctx=1 initialized
ohci1394_0: Transmit DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=1 initialized
ohci1394_0: Receive DMA ctx=2 initialized
ohci1394_0: Transmit DMA ctx=2 initialized
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[7] 
MMIO=[f7fff800-f8000000]  Max Packet=[2048]
ohci1394_0: request csr_rom address: c7362000
ohci1394_0: devctl: Bus reset requested
ohci1394_0: Get PHY Reg timeout
[0x00000100/0x00000000/100]
ohci1394_0: IntEvent: 00020010
ohci1394_0: irq_handler: Bus reset requested
ohci1394_0: Cancel request received
ohci1394_0: Got RQPkt interrupt status=0x00008409
ohci1394_0: Single packet rcv'd
ohci1394_0: Got phy packet ctx=0 ... discarded
video1394: Installed video1394 module
bash-2.05#









__________________________________
Do you Yahoo!?
Yahoo! Finance Tax Center - File online. File on time.
http://taxes.yahoo.com/filing.html



