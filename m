MIME-Version: 1.0
From: Mathieu Malaterre <mathieu.malaterre@gmail.com>
Date: Sat, 16 Mar 2013 19:01:37 +0100
Message-ID: <CA+7wUsxbSgg0PQFLzaQO1VsZZes1UOvKAZvbXnJpMxW3eHfjjw@mail.gmail.com>
Subject: firewire_ohci: Register access failure
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

Hi all,

  As reported in my dmesg output, I am sending this email. Here is
what dmesg says:

[    2.085064] ehci_hcd 0000:00:1d.0: setting latency timer to 64
[    2.085074] ehci_hcd 0000:00:1d.0: EHCI Host Controller
[    2.085091] ehci_hcd 0000:00:1d.0: new USB bus registered, assigned
bus number 4
[    2.085131] ehci_hcd 0000:00:1d.0: debug port 2
[    2.089021] firewire_ohci: Register access failure - please notify
linux1394-devel@lists.sf.net
[    2.089030] ehci_hcd 0000:00:1d.0: cache line size of 64 is not supported
[    2.089047] ehci_hcd 0000:00:1d.0: irq 21, io mem 0xf7f37000
[    2.089104] firewire_ohci: Added fw-ohci device 0000:0c:00.0, OHCI
v1.10, 8 IR + 8 IT contexts, quirks 0x10
[    2.104872] ehci_hcd 0000:00:1d.0: USB 2.0 started, EHCI 1.00
[    2.104899] usb usb4: New USB device found, idVendor=1d6b, idProduct=0002
[    2.104901] usb usb4: New USB device strings: Mfr=3, Product=2,
SerialNumber=1
[    2.104904] usb usb4: Product: EHCI Host Controller
[    2.104906] usb usb4: Manufacturer: Linux 3.2.0-4-amd64 ehci_hcd
[    2.104908] usb usb4: SerialNumber: 0000:00:1d.0
[    2.105180] hub 4-0:1.0: USB hub found
[    2.105184] hub 4-0:1.0: 2 ports detected
[    2.105295] ahci 0000:00:1f.2: version 3.0


And here is what lcpci reveals:

$ lspci -s 0c:00.0 -vv
0c:00.0 FireWire (IEEE 1394): O2 Micro, Inc. 1394 OHCI Compliant Host
Controller (rev 05) (prog-if 10 [OHCI])
	Subsystem: Dell Device 053f
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-
Stepping- SERR- FastB2B- DisINTx-
	Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
	Latency: 0, Cache Line Size: 64 bytes
	Interrupt: pin A routed to IRQ 19
	Region 0: Memory at f7c03000 (32-bit, non-prefetchable) [size=4K]
	Capabilities: <access denied>
	Kernel driver in use: firewire_ohci

Let me know if you need anything else.

Thanks,

-- 
Mathieu

