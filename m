Message-ID: <4A7C34A6.3030306@s5r6.in-berlin.de>
Date: Fri, 07 Aug 2009 16:05:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list,

it has been reported on libdc1394-devel that dual buffer IR DMA does not 
work with LSI/Agere FW643, while firewire-ohci forced to 
packet-per-buffer IR DMA does work.

(I would have liked to link to the report in the libdc1394-devel list 
archive now but, as usual, lists.sourceforge.net has infinite response 
times at the moment.)

So, really, how many OHCI 1.1 chips with /working/ dual buffer 
implementation are there at all?

I have got:
   - TI TSB82AA2 -- seems to work in dual buffer IR mode,
   - TI TSB43AB22(A) -- the one with the bug related to descriptor
     addresses above 2 GB, but I haven't tested it yet myself
     without the quirk fix on a machine with high-mem allocations,
   - ALi M5271 -- can't test it yet because we need to fix
     http://bugzilla.kernel.org/show_bug.cgi?id=10935 first,
   - JMicron JMB381 -- seems to work in dual buffer IR mode.

Actually, the JMicron family of FireWire PCIe chips has a chance to 
become wider-spread over time as cheap onboard 1394a solutions.  People 
won't have much joy with them however; I have seen its DMA units getting 
stuck sometimes with either of our two 1394 driver stacks.

TSB43AB22A is nowadays also found on quite a number of motherboards, but 
we can use its dual buffer mode only with a 32 bit kernel.  ALi chips 
(which perhaps support dual buffer correctly or perhaps don't) are not 
as widely in use.

Does anybody know of other OHCI 1.1 chips which could be relevant WRT 
sold units?

Anyhow.  We should find out whether there are real performance benefits 
of dual buffer mode (when it works).  Depending on the outcome, we 
should remove dual buffer IR from firewire-ohci.
-- 
Stefan Richter
-=====-==--= =--- --===
http://arcgraph.de/sr/



