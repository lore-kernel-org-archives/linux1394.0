Message-ID: <47B94261.3060202@joow.be>
Date: Mon, 18 Feb 2008 09:31:29 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso transmit reliability
References: <47B8AC27.7000600@joow.be> <47B8B4D3.7020901@s5r6.in-berlin.de>
In-Reply-To: <47B8B4D3.7020901@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Can anyone tell me to what extent ISO transmission is tested/used in the 
>> old stack?
> 
> It's a sure bet that only /very/ few people use this feature of the
> stack, compared to iso reception and to async I/O.
> 
>> I'm seeing a lot of weirdness once packet sizes get larger than 1k. I'm 
>> trying to figure out why this is, but I can't grasp it yet. I'm starting 
>> to wonder whether the memory barrier approach used still holds when pci 
>> bridges start to play a role...
> 
> Interesting thought.  I will stow your mail away to hopefully examine
> the code WRT this later this month.
> 
> You wrote earlier that an O2Micro controller and a TI controller (the
> latter a PCIe one) but not a NEC controller were affected.  Is the NEC
> controller in a PC without PCI bridge?  Did transmission work for you
> better on older machines, or do you use it more extensively or with
> other parameters nowadays?

The 02micro controller is behind a first bridge.
The TI controller is behind another bridge (PCIe bridge). The NEC 
controller is behind the PCMCIA bridge.

In my test code I see that merely putting one printk in the packet 
transmit handler tasklet of the ohci driver influences the lockups, 
which leads me to suspect some sort of race condition.

I have figured out that the controller itself takes the skip branch at 
the point where transmission stalls. Since this happens when no devices 
are attached to the bus, bus related things like cycle loss shouldn't be 
happening.

I was wondering what would happen if the controller is disallowed DMA 
access to the memory that contains it's DMA program, or the payload 
data. If that's even a possibility. I notice that only the payload data 
is dma_sync_for_device'd, and not the actual DMA program. I suspect that 
the memory barriers are used to ensure memory orderding of the DMA 
program. But aren't there other side effects of dma_sync_for_device that 
we are neglecting? Is there a specific reason not to use the 'proper' 
dma routines for the DMA program?

Greets,

Pieter



