Message-Id: <200402282055.i1SKtiMl020336@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: trunk drivers freeze during/after init
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 13:08:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 28 Feb, I wrote:
> The syslog lines that get through to the console are:
[...]
> kernel: ohci1394: fw-host0: Transmit DMA ctx=0 initialized
> kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=... MMIO=... Max Packet=...

Sometimes the messages from the selfid phase are also looged up
until the first "Single packet rcv'd". After that, previous
drivers broadcast a packet. But rev 1166 gets perhaps stuck when
composing this packet.
-- 
Stefan Richter
-=====-=-=-- --=- ===--
http://arcgraph.de/sr/




