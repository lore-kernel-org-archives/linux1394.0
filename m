Message-Id: <200402241934.i1OJYho5009853@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Some VIA based OHCI adapters return bogus max_packet
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 11:44:06 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There are some VIA Technologies based host bus adapters that
return 0 instead of 0xa on

  (reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf

in ohci_initialize(). As a result, all write transactions with a
payload bigger than 2 are blocked by the driver as far as I
understand. These host adapters are known by the log line

  kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[feadf800-feadffff]  Max Packet=[2]

(MMIO varies of course but the OHCI rev was always 1.0 and the
Max Packet size 2 as of now.) The solution is simple: Overwrite
ohci->max_packet with 2048 and all is well. What do you think?
Should we add a workaround to ohci_initialize() that
 1. checks for max_packet==2,
 2. checks for other characteristic features of the affected
    adapters, e.g. OHCI version 1.0 or even a manufacturer ID(?),
 3. logs a warning, and finally
 4. overrides max_packet with 2048?

We discussed it already briefly in May 2003. Here are empirical
data:

http://sourceforge.net/mailarchive/forum.php?thread_id=2069168&forum_id=5387
with conclusion posted by Volker Kuhlmann in
http://sourceforge.net/mailarchive/forum.php?thread_id=2079790&forum_id=5387

http://sourceforge.net/mailarchive/forum.php?thread_id=3765731&forum_id=5387
Patricio Bruna answered by personal mail that the overide indeed
fixed the problem.

There was also, among other problems, a too small packet size
limit reported in this thread:
http://sourceforge.net/mailarchive/forum.php?thread_id=2068285&forum_id=5387
But the problem-solving process was alas a bit too chaotic to
draw any conclusions from it. :-)
-- 
Stefan Richter
-=====-=-=-- --=- ==---
http://arcgraph.de/sr/




