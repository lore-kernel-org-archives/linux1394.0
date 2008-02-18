Message-ID: <47B95482.80108@s5r6.in-berlin.de>
Date: Mon, 18 Feb 2008 10:48:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso transmit reliability
References: <47B8AC27.7000600@joow.be> <47B8B4D3.7020901@s5r6.in-berlin.de>
	<47B94261.3060202@joow.be>
In-Reply-To: <47B94261.3060202@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> The 02micro controller is behind a first bridge.
> The TI controller is behind another bridge (PCIe bridge). The NEC 
> controller is behind the PCMCIA bridge.

And isn't the PCMCIA bridge behind a PCIe bridge as well since this is a
PCIe based mainboard?

> In my test code I see that merely putting one printk in the packet 
> transmit handler tasklet of the ohci driver influences the lockups, 
> which leads me to suspect some sort of race condition.

printk has memory barrier properties as a side effect, so I have heard.

> I have figured out that the controller itself takes the skip branch at 
> the point where transmission stalls. Since this happens when no devices 
> are attached to the bus, bus related things like cycle loss shouldn't be 
> happening.
> 
> I was wondering what would happen if the controller is disallowed DMA 
> access to the memory that contains it's DMA program, or the payload 
> data. If that's even a possibility. I notice that only the payload data 
> is dma_sync_for_device'd, and not the actual DMA program. I suspect that 
> the memory barriers are used to ensure memory orderding of the DMA 
> program. But aren't there other side effects of dma_sync_for_device that 
> we are neglecting? Is there a specific reason not to use the 'proper' 
> dma routines for the DMA program?

dma_proc_region_alloc uses pci_alloc_consistent, i.e. uses a memory area
where no bounce buffers or whatever are necessary.

What's still necessary in those regions is to ensure the desired read
order and write order by means of respective memory barriers, i.e. to
prevent detrimental compiler optimizations and hardware optimizations.
(The latter is less of a problem on the x86 PC platform.)  This includes
ordering of any interdependent reads and writes in data buffers, DMA
program buffers, also relative to reads and writes in memory-mapped
controller registers of course.

(Alas all of the respective code and the related parts of the OHCI spec
are things which I never dealt with yet, so it's all new to me.)
-- 
Stefan Richter
-=====-==--- --=- =--=-
http://arcgraph.de/sr/



