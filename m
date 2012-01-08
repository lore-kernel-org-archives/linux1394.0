Date: Sun, 8 Jan 2012 14:43:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 3.2
Message-ID: <20120108144331.7f2eb861@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux 3.2 was released last week.  The IEEE 1394 kernel drivers received
the following changes, among less notable ones:

firewire-net:
  - Increase throughput by use of unified transactions for incoming
    datagrams.

firewire-ohci:
  - Add support for TI TSB41BA3D as local PHY.  This PHY is found on
    special 1394b-400 cards.
  - Fix bus topology recognition in presence of a cycle master node with a
    wrong gap count.  The issue was observed when switching off a
    bus-powered DesktopKonnekt6 audio device.
  - Properly synchronize isochronous I/O buffers on non-coherent
    architectures.  Architectures with cache-coherent DMA like x86 or PPC
    were not affected.
-- 
Stefan Richter
-=====-===-- ---= -=---
http://arcgraph.de/sr/



