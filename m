Message-ID: <43C4509A.2040002@Nomadics.com>
From: Virgil Smith <Virgil@Nomadics.com>
MIME-Version: 1.0
Subject: Re: sbp2 address space
References: <43BFAEE9.7090707@s5r6.in-berlin.de> <43C28E9F.3050903@Nomadics.com> <43C2D00A.6000802@s5r6.in-berlin.de>
In-Reply-To: <43C2D00A.6000802@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 10 16:27:01 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>


Stefan Richter wrote:

> Virgil Smith wrote:
>
>> Why not implement a more complete solution, by adding functions for 
>> allocating address space at run time rather than hardcoding addresses?
>
(...)

> *But* do we actually need to allocate (and deallocate) address ranges 
> in physical range? Doesn't it suffice to merely check whether a 
> certain address range is within physical range?
>
> IOW, do applications require *exclusive* use of address ranges in 
> physical range?

Right, physical range addresses have to match host physical memory 
addresses, and using physical DMA should save you a memory copy.  So, 
right, the interface would be more along the lines of here's a callback 
to use, or here's a host memory range to use, return me the 1394 address 
I should use.  Then if phys dma can be used and no callback notification 
is requested, the core would be free to either return the appropriate 
phys dma address, or arrange for a callback that will perform the memory 
copy and return a non-phys dma address.

However, this brings up a problem with the alignment parameter.  If the 
specified host memory range itself violates the alignment constraint 
then phys dma cannot be used and the core must fall back on a memory 
copying callback to satisfy the request.  Actually, it is a little more 
complicated than that, because an "intelligent" client driver (e.g. 
sbp2) would need to break "large" user mode supplied buffers down into 
separate contiguous blocks and may separate off short sections at the 
start and end of the "buffer" to resolve alignment issues.

This also, leaves the question of what raw1394 clients should do.  A 
user mode client cannot know the physical addresses of its buffers, but 
only the virtual addresses.  raw1394 helping out by returning a list of 
physical address ranges corresponding to a given user mode buffer may 
not be a particularly agreeable interface.

So... It would be handy for raw1394 clients at least, if a function was 
provided that would setup an address range, of a particular size, 
alignment, and suitable for physical dma.  However, for other uses it 
would be better to just check if a given address range is suitable for 
physical dma.

(...)

> Another difficult problem would be filtering of physical DMA based on 
> node IDs. Among else it would require further interface extensions 
> beyond what I listed above.

I think that filtering phys dma based on node identity is probably 
pointless.  Such a scheme could never be secure from intentional attacks 
because 1394 lacks an authentication scheme.  So, there is no way to 
keep black hats from just lying about the device identity or interface.  
That still leaves the question of defective devices, but if a device has 
developed some tendency to produce (semi-)random traffic then it should 
be completely blocked rather than just blocking physical DMA.  Of course 
I don't recall how one would go about that via OHCI.

However, I suppose if one has a device that insists on predefined 
addresses on the PC side it might be handy to disable phys dma for just 
that device.  Such a device would be troublesome if the host side driver 
needed notifications of address range accesses, or if the driver could 
not allocate that particular range in physical memory.  Hmm.


(...)





