Message-ID: <43F3630F.5020206@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <43E9F260.808@papillon.ru> <43EA5340.5070901@s5r6.in-berlin.de> <43F32C76.2050209@papillon.ru>
In-Reply-To: <43F32C76.2050209@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 15 09:24:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote:
> Hi, thank you for useful links. It helped me much to understand how work 
> with this bus but there are some questions that i can't understand. 
> Please help me to understand following things:
> When we want to transfer asynchronous data from device PC we must make 
> following steps:
> 1)Register some address space in bus address space with 
> hpsb_register_addrspace function;
> 2)Allocate buffer for data transfer;
> 3)write ARM handlers (arm_read, arm_write, etc)
> After that if some hardware try to send some data to address space which 
> we reserved then our arm_read handler was called.

Yes. However it is important to realize that you deal with three address 
spaces:
  1. 1394 bus address space,
  2. virtual addresses, as dealt with by Linux VMM.
  3. host bus address space, e.g. PCI bus addresses.

When you register an address range by hpsb_register_addrspace, you 
handle 1394 bus addresses.

When you allocate memory with kmalloc, vmalloc, kzalloc and the like, 
you handle virtual addresses.

When the host bus adapter receives a read or write request from a remote 
node, it maps 1394 bus addresses given by the remote node to host bus 
addresses. How the host bus adapter does this depends on the type of 
adapter. (OHCI adapters direct incoming asynchronous requests either to 
asynchronous receive DMA context programs or to the physical response 
unit. AR DMA contexts behave behave differently than the physical 
response unit WRT mapping of 1394 bus addresses to host bus addresses. 
This is explained in the OHCI specification. You are probably most 
interested in AR DMA contexts since handlers which are registered with 
hpsb_register_addrspace will only be called for AR DMA, not for physical 
DMA.)

The Linux kernel has facilities to map between host bus addresses and 
virtual addresses. But you need these facilities only if you make use of 
physical DMA. The mapping between host bus addresses and virtual 
addresses will be hidden from you by the 1394 low-level driver if you 
use AR DMA.

> Let's see on raw1394 module. There is arm_register function inside it 
> which reserve address space and allocate addr_space_buffer for ARM 
> operations with vmalloc function. After that ARM handlers (for example 
> arm_read) use this buffer and copying data from it to user buffer, but 
> there isn't anywhere association addr_space_buffer and address space 
> which we reserve. It looks like magic :) How can i associate my 
> allocated buffer and address space which i want to use for transfer of 
> data ?

It depends on your application whether raw1394 is a good example for 
you. Perhaps you should first look at other drivers which register 1394 
address ranges, like eth1394 and sbp2, or csr.c of the ieee1394 base 
driver itself. (Sbp2 may again be too confusing as an example because it 
deals with both AR DMA and phys DMA.)

The 1394 low-level driver (ohci1394 or pcilynx) allocates memory for its 
own receive buffer(s) when it initializes a host bus adapter. Incoming 
requests are served through this buffer which is considered private to 
the low-level driver. 1394 high-level drivers copy data from or to the 
buffer in their ARM handler, e.g. by memcpy.

Zero-copy operation can be implemented by means of physical DMA, but 
this puts further requirements on the protocol because physical DMA does 
not cause interrupts, as mentioned. SBP-2 is a protocol which is 
suitable for physical DMA at the SBP-2 initiator.

> Best Regards !!!
> 
> Egor Rumjantsev
> 

PS: Please keep the mailinglist Cc'd when you follow up to discussions 
at the mailinglist.
-- 
Stefan Richter
-=====-=-==- --=- -====
http://arcgraph.de/sr/



