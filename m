Message-Id: <200305072129.h47LTVGU002973@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: tiny ohci->max_packet_size
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  7 14:30:17 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Cut'n'paste from linux1394-user:

May  5 17:12:18 hihi kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[12] MMIO=[cfff6800-cfff6fff]  Max Packet=[2]
May  5 17:12:18 hihi kernel: ieee1394: SelfID completion called outside of bus reset!
May  5 17:12:19 hihi kernel: ieee1394: Host added: Node[00:1023]  GUID[000102031c9cc545] [Linux OHCI-1394]
May  5 17:12:19 hihi kernel: ieee1394: Device added: Node[01:1023]  GUID[0800460900033047] [SONY]
May  5 17:13:06 hihi kernel: ohci1394_0: Transmit packet size 8 is too big
May  5 17:13:26 hihi kernel: ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

This is with a PCI card (X-Net 1394VS, VT6306 chipset), reported
by Volker Kuhlmann:
http://sourceforge.net/mailarchive/forum.php?thread_id=2069168&forum_id=5387

Another report, actual OHCI adapter not mentioned:
http://sourceforge.net/mailarchive/forum.php?thread_id=2068285&forum_id=5387

Shouldn't ohci->max_packet_size be much bigger, and what may have
caused this value being so low?
-- 
Stefan Richter
-=====-=--== -=-= --===
http://arcgraph.de/sr/




