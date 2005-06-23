From: Andrew Morton <akpm@osdl.org>
Subject: 1394 nasties on pmac G5
Message-Id: <20050623213756.67398328.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 23 21:40:25 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linuxppc64-dev@lists.linuxppc.org

Just noticed this coming out on the G5 at boot time:

usb 4-2: new full speed USB device using ohci_hcd and address 2
ieee1394: impossible ack_complete from node 65535 (tcode 4)
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
Freeing unused kernel memory: 228k freed
hub 4-2:1.0: USB hub found
hub 4-2:1.0: 3 ports detected
ieee1394: impossible ack_complete from node 65535 (tcode 4)
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
usb 4-3: new full speed USB device using ohci_hcd and address 3
ieee1394: impossible ack_complete from node 65535 (tcode 4)
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
input: USB HID v1.11 Keyboard [05ac:1000] on usb-0001:02:0b.0-3
input: USB HID v1.11 Mouse [05ac:1000] on usb-0001:02:0b.0-3
ieee1394: impossible ack_complete from node 65535 (tcode 4)
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
usb 1-4.3: new low speed USB device using ehci_hcd and address 5
ieee1394: impossible ack_complete from node 65535 (tcode 4)
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ieee1394: Stopping reset loop for IRM sanity

It's with Linus's tree as-per a few hours from now.  I don't recall seeing
that before.  Is it unexpected?



