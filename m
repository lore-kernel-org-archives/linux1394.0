Message-ID: <22317325.593191361989585461.JavaMail.defaultUser@defaultHost>
Date: Wed, 27 Feb 2013 19:26:25 +0100 (CET)
From: "STOCKERT@terra.es" <STOCKERT@terra.es>
Subject: error
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_Part_71159_9118818.1361989585457"
Reply-To: STOCKERT@terra.es
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

------=_Part_71159_9118818.1361989585457
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello, I have the next error:

  3.961441] firewire_ohci 0000:09:00.0: PCI INT A -> GSI 17 (level, low) -> IRQ 17
[    3.961456] firewire_ohci 0000:09:00.0: setting latency timer to 64
[    3.985061] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:1d.0/usb2/2-1/2-1.2/2-1.2:1.0/input/input5
[    3.985913] generic-usb 0003:046D:C526.0001: input,hidraw0: USB HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:00:1d.0-1.2/input0
[    3.987806] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:1d.0/usb2/2-1/2-1.2/2-1.2:1.1/input/input6
[    3.988629] generic-usb 0003:046D:C526.0002: input,hiddev0,hidraw1: USB HID v1.11 Device [Logitech USB Receiver] on usb-0000:00:1d.0-1.2/input1
[    3.988660] usbcore: registered new interface driver usbhid
[    3.988663] usbhid: USB HID core driver
[    4.003444] tg3 0000:0a:00.0: eth0: Tigon3 [partno(BCM95761) rev 5761100] (PCI Express) MAC address d0:67:e5:4d:ed:d0
[    4.003450] tg3 0000:0a:00.0: eth0: attached PHY is 5761 (10/100/1000Base-T Ethernet) (WireSpeed[1], EEE[0])
[    4.003453] tg3 0000:0a:00.0: eth0: RXcsums[1] LinkChgREG[0] MIirq[0] ASF[0] TSOcap[1]
[    4.003456] tg3 0000:0a:00.0: eth0: dma_rwctrl[76180000] dma_mask[64-bit]
[    4.014208] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
[    4.014213] firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
[    4.513411] firewire_core: created device fw0: GUID 06c02f21354fc000, S400

The computer is a laptop DELL latitude E5520 and the system is a Ubuntu 12.04 (32bits)
Best regards, Federico Stockert
------=_Part_71159_9118818.1361989585457
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

Hello, I have the next error:<br><br>&nbsp; 3.961441] firewire_ohci 0000:09=
:00.0: PCI INT A -&gt; GSI 17 (level, low) -&gt; IRQ 17<br>[&nbsp;&nbsp;&nb=
sp; 3.961456] firewire_ohci 0000:09:00.0: setting latency timer to 64<br>[&=
nbsp;&nbsp;&nbsp; 3.985061] input: Logitech USB Receiver as /devices/pci000=
0:00/0000:00:1d.0/usb2/2-1/2-1.2/2-1.2:1.0/input/input5<br>[&nbsp;&nbsp;&nb=
sp; 3.985913] generic-usb 0003:046D:C526.0001: input,hidraw0: USB HID v1.11=
 Mouse [Logitech USB Receiver] on usb-0000:00:1d.0-1.2/input0<br>[&nbsp;&nb=
sp;&nbsp; 3.987806] input: Logitech USB Receiver as /devices/pci0000:00/000=
0:00:1d.0/usb2/2-1/2-1.2/2-1.2:1.1/input/input6<br>[&nbsp;&nbsp;&nbsp; 3.98=
8629] generic-usb 0003:046D:C526.0002: input,hiddev0,hidraw1: USB HID v1.11=
 Device [Logitech USB Receiver] on usb-0000:00:1d.0-1.2/input1<br>[&nbsp;&n=
bsp;&nbsp; 3.988660] usbcore: registered new interface driver usbhid<br>[&n=
bsp;&nbsp;&nbsp; 3.988663] usbhid: USB HID core driver<br>[&nbsp;&nbsp;&nbs=
p; 4.003444] tg3 0000:0a:00.0: eth0: Tigon3 [partno(BCM95761) rev 5761100] =
(PCI Express) MAC address d0:67:e5:4d:ed:d0<br>[&nbsp;&nbsp;&nbsp; 4.003450=
] tg3 0000:0a:00.0: eth0: attached PHY is 5761 (10/100/1000Base-T Ethernet)=
 (WireSpeed[1], EEE[0])<br>[&nbsp;&nbsp;&nbsp; 4.003453] tg3 0000:0a:00.0: =
eth0: RXcsums[1] LinkChgREG[0] MIirq[0] ASF[0] TSOcap[1]<br>[&nbsp;&nbsp;&n=
bsp; 4.003456] tg3 0000:0a:00.0: eth0: dma_rwctrl[76180000] dma_mask[64-bit=
]<br>[&nbsp;&nbsp;&nbsp; 4.014208] firewire_ohci: Register access failure -=
 please notify linux1394-devel@lists.sf.net<br>[&nbsp;&nbsp;&nbsp; 4.014213] =
firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT c=
ontexts, quirks 0x10<br>[&nbsp;&nbsp;&nbsp; 4.513411] firewire_core: create=
d device fw0: GUID 06c02f21354fc000, S400<br><br>The computer is a laptop D=
ELL latitude E5520 and the system is a Ubuntu 12.04 (32bits)<br>Best regard=
s, Federico Stockert=

------=_Part_71159_9118818.1361989585457--


