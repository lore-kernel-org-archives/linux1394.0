Message-Id: <200402281949.i1SJnJMl016341@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: trunk drivers freeze during/after init
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 12:01:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Shortly after the rev 1172 drivers are loaded, the system
freezes. Even sysrq is unavailable. The syslog lines that get
through to the console are:

ieee1394.agent: ... no drivers for IEEE1394 product 0x/0x/0x
kernel: ohci1394: $Rev: 1172 $ Ben Collins...
kernel: ohci1394: fw-host0: Remapped meomory...
kernel: ohci1394: fw-host0: Soft reset finished
kernel: ohci1394: fw-host0: Iso contexts reg:...
kernel: ohci1394: fw-host0: 8 iso receive contexts available
kernel: ohci1394: fw-host0: Iso contexts reg:...
kernel: ohci1394: fw-host0: 8 iso transmit contexts available
kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
kernel: ohci1394: fw-host0: Receive DMA ctx=0 initialized
kernel: ohci1394: fw-host0: Transmit DMA ctx=0 initialized
kernel: ohci1394: fw-host0: Transmit DMA ctx=0 initialized
kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=... MMIO=... Max Packet=...
(typed from screen)

System: kernel 2.6.3 on x86. I don't know yet which particular
revision introduced the bug. I used the original drivers of
kernel 2.6.3 before.
-- 
Stefan Richter
-=====-=-=-- --=- ===--
http://arcgraph.de/sr/




