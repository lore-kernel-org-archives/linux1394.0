Message-ID: <4329DC1B.9090304@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: phys_dma and ditching that other OS Boot
References: <4328BE9B.8010403@Nomadics.com>
In-Reply-To: <4328BE9B.8010403@Nomadics.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 15 13:41:18 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Virgil Smith <Virgil@Nomadics.com>

Virgil Smith wrote:
> } else {
>   reg_write(ohci,OHCI1394_PhyReqFilterHiClear, 0xffffffff);
>   reg_write(ohci,OHCI1394_PhyReqFilterLoClear, 0xffffffff);

You are of course right about set registers versus clear registers. But 
do we ever need to clear PhysicalRequestFilter in the first place? All 
bits in PhysicalRequestFilter shall be 0 after (bus) reset as per OHCI 
1.1 clause 5.14.2. BTW, AsynchronousRequestFilter is cleared on bus 
reset too.

>   reg_write(ohci,OHCI1394_PhyUpperBound, 0x00010000);
> }
...
> The reason for setting the PhyUpperBound to 0x00010000 is that when I 
> left it at 0xffffffff my host controller didn't perform "posted writes" 
> (or notify the driver of anything at all) even though the PhyReqFilter 
> was cleared out.

Seems like a hardware bug. Nevertheless it would not hurt to take the 
physUpperBoundOffset down if physical DMA was disabled.

Furthermore, OHCI1394_PhyUpperBound is only set in the bus reset 
interrupt handler. Should it be set in ohci_initialize() too?

> In other words stopping the "physical unit" didn't 
> free up any address range for "posted writes" with the "async unit".
> I'd suggest setting the PhyUpperBound to 0 so that the entire address 
> range could actually function, but the ohci docs state that when the 
> PhyUpperBound register is set to 0 the operating "Physical Upper Bound" 
> is effectively 0x0001_00000_0000.

Hmm. 0x0001_0000_0000 is the value to be returned if 
physUpperBoundOffset is implemented as read-only instead of read/write. 
I did not find a clause that says that a register value of 0 (which is a 
valid value according to figure 5-27) shall work like an offset of 
0x0001_0000_0000. Did I miss something?

> So, I'm assuming that value is a minimum and suggesting that minimum.

Does anybody know what the magic offset of 0x0001_0000_0000 (4GB) 
actually stands for?
-- 
Stefan Richter
-=====-=-=-= =--= -====
http://arcgraph.de/sr/



