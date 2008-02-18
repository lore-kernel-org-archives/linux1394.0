Message-ID: <47B96428.8080503@joow.be>
Date: Mon, 18 Feb 2008 11:55:36 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso transmit reliability
References: <47B8AC27.7000600@joow.be> <47B8B4D3.7020901@s5r6.in-berlin.de>
	<47B94261.3060202@joow.be> <47B95482.80108@s5r6.in-berlin.de>
In-Reply-To: <47B95482.80108@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> The 02micro controller is behind a first bridge.
>> The TI controller is behind another bridge (PCIe bridge). The NEC 
>> controller is behind the PCMCIA bridge.
> 
> And isn't the PCMCIA bridge behind a PCIe bridge as well since this is a
> PCIe based mainboard?

I have to be honest... I don't know. I'm not very up-to-date regarding 
modern bus configurations.

FWIW:

ppalmers@ox-D820:~$ lspci -vt
-[0000:00]-+-00.0  Intel Corporation Mobile 945GM/PM/GMS, 943/940GML and 
945GT Express Memory Controller Hub
            +-01.0-[0000:01]----00.0  nVidia Corporation G72M [Quadro 
NVS 110M/GeForce Go 7300]
            +-1b.0  Intel Corporation 82801G (ICH7 Family) High 
Definition Audio Controller
            +-1c.0-[0000:0b]--
            +-1c.1-[0000:0c]----00.0  Intel Corporation PRO/Wireless 
3945ABG Network Connection
            +-1c.2-[0000:09]----00.0  Broadcom Corporation NetXtreme 
BCM5752 Gigabit Ethernet PCI Express
            +-1c.3-[0000:0d-0e]--
            +-1d.0  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #1
            +-1d.1  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #2
            +-1d.2  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #3
            +-1d.3  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #4
            +-1d.7  Intel Corporation 82801G (ICH7 Family) USB2 EHCI 
Controller
            +-1e.0-[0000:03-07]--+-01.0  O2 Micro, Inc. Cardbus bridge
            |                    \-01.4  O2 Micro, Inc. Firewire (IEEE 1394)
            +-1f.0  Intel Corporation 82801GBM (ICH7-M) LPC Interface Bridge
            +-1f.2  Intel Corporation 82801GBM/GHM (ICH7 Family) SATA 
IDE Controller
            \-1f.3  Intel Corporation 82801G (ICH7 Family) SMBus Controller

The cardbus/pci-express cards are not shown since I don't have them 
available here. If I recall correctly, the pci-express card adds a 
PCIe-PCI bridge and after that the 1394 controller. The NEC cardbus card 
shows up as a child of the "01.0  O2 Micro, Inc. Cardbus bridge".

> 
>> In my test code I see that merely putting one printk in the packet 
>> transmit handler tasklet of the ohci driver influences the lockups, 
>> which leads me to suspect some sort of race condition.
> 
> printk has memory barrier properties as a side effect, so I have heard.
that could explain things. And it also would give even more reason to 
suspect memory timing issues.

> 
>> I have figured out that the controller itself takes the skip branch at 
>> the point where transmission stalls. Since this happens when no devices 
>> are attached to the bus, bus related things like cycle loss shouldn't be 
>> happening.
>>
>> I was wondering what would happen if the controller is disallowed DMA 
>> access to the memory that contains it's DMA program, or the payload 
>> data. If that's even a possibility. I notice that only the payload data 
>> is dma_sync_for_device'd, and not the actual DMA program. I suspect that 
>> the memory barriers are used to ensure memory orderding of the DMA 
>> program. But aren't there other side effects of dma_sync_for_device that 
>> we are neglecting? Is there a specific reason not to use the 'proper' 
>> dma routines for the DMA program?
> 
> dma_proc_region_alloc uses pci_alloc_consistent, i.e. uses a memory area
> where no bounce buffers or whatever are necessary.
> 
> What's still necessary in those regions is to ensure the desired read
> order and write order by means of respective memory barriers, i.e. to
> prevent detrimental compiler optimizations and hardware optimizations.
> (The latter is less of a problem on the x86 PC platform.)  This includes
> ordering of any interdependent reads and writes in data buffers, DMA
> program buffers, also relative to reads and writes in memory-mapped
> controller registers of course.
The used approach seems to be ok to me too, at least as far as I 
understand all API functions and their side-effects.

> 
> (Alas all of the respective code and the related parts of the OHCI spec
> are things which I never dealt with yet, so it's all new to me.)

I'm starting to get familiar with them :). I'm going to conduct some 
more experiments over the next days to figure out what is happening. One 
of the first things I'm going to try is to use a preallocated, fixed 
payload block. That way I hope to figure out whether the issues are due 
to the payload DMA or the program DMA.

I also tried to reproduce this on the juju stack, but I couldn't get my 
test program running... maybe someone with a working juju stack can try it?

Greets,

Pieter



