Message-ID: <43C2D00A.6000802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 address space
References: <43BFAEE9.7090707@s5r6.in-berlin.de> <43C28E9F.3050903@Nomadics.com>
In-Reply-To: <43C28E9F.3050903@Nomadics.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  9 13:06:33 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Virgil Smith <Virgil@Nomadics.com>

Virgil Smith wrote:
> Why not implement a more complete solution, by adding functions for 
> allocating address space at run time rather than hardcoding addresses?

Now that you say this, I think sbp2 should deal with its status FIFO the 
same as eth1394 does with its sender_unicast_FIFO: Use 
hpsb_allocate_and_register_addrspace(). AFAIU this has the following 
benefits:
  - start address not fixed; will intermingle nicely with other apps,
  - phys DMA problem accounted for.

So there is already a 1394 mid-level function for dynamically allocated 
address space. It just doesn't implement all of what you suggest...

> A list is already being kept of non-Physical DMA address ranges to 
> support notification callbacks.  Also, a short list of required 
> properties (alignment, Physical-DMA vs non-Physical DMA) could be added 
> to the interface along with a couple of sentences of documentation 
> describing the significance of the properties.  If this function handles 
> the allocation setup for Physical DMA ranges, it could avoid some 
> repeated code in the drivers AND it could open up Physical DMA transfers 
> to users of raw1394 (assuming the raw1394 interface provided a means of 
> accessing this functionality).

...in particular, hpsb_allocate_and_register_addrspace() has OHCI's 
maximum physicalUpperBound (the start of OHCI's "Upper Address Space") 
hardwired into it. I.e. there are just interfaces missing
  - for low level drivers to tell the core if and where phys DMA is
    done,
  - for high level drivers and userspace to specify whether they want
    phys DMA.

The LLD interface could be extended by means of new fields in struct 
hpsb_host. The HLD interface could be extended
  - by means of new fields in struct hpsb_address_ops or
  - by a new function alongside hpsb_allocate_and_register_addrspace()
    and hpsb_register_addrspace() or
  - by adding special constants to be used in @start and @end of
    hpsb_allocate_and_register_addrspace(). Remark: We currently use the
    constant range ~0ULL...~0ULL to specify "any address range above
    OHCI's Middle Address Space, i.e. out of maximum possible physical
    range".
The userspace interface (libraw1394) could be extended
  - by adding flags to one of raw1394_arm_register()'s arguments of type
    arm_options_t
  - or by adding a new function, e.g raw1394_arm_allocate_and_register().

BTW, alignment is already considered by 
hpsb_allocate_and_register_addrspace() but raw1394_arm_register() does not.

*But* do we actually need to allocate (and deallocate) address ranges in 
physical range? Doesn't it suffice to merely check whether a certain 
address range is within physical range?

IOW, do applications require *exclusive* use of address ranges in 
physical range?

> Frankly the existence of such a facility would have saved me an 
> embarrassing amount of development time.
> 
> Lastly, such an interface could "hide" the enabling/disabling of 
> Physical DMA from individual drivers.  Since Physical DMA is such a 
> performance boon, but significant security risk, options for configuring 
> it have been much discussed in the past.  Such an allocation function 
> could transparently provide a non-Physical DMA memory range (with no 
> access callback) when a Physical DMA range is requested if the system 
> configuration disallowed Physical DMA (or if the adapter did not support 
> it, etc.).

I hope it is sufficient to configure physical DMA only at the moment 
when the host is added, i.e. not during runtime. :-) Otherwise high 
level and userspace would be required to _reallocate_ address ranges, in 
addition to allocation and deallocation of address ranges.

Another difficult problem would be filtering of physical DMA based on 
node IDs. Among else it would require further interface extensions 
beyond what I listed above.

But back to sbp2. Fully dynamic allocation of address ranges in sbp2 
would be quite expensive. Sbp2 allocates only the memory of status FIFO 
and Operation Request Blocks. The actual data buffers come from the 
block I/O layer or SCSI layer. For now, sbp2 lazily registers a 4 GB big 
address range (0x0000_0000_0000...0x0000_ffff_fffc) for data and ORBs if 
compiled for hosts without physical DMA.

> == Background: Physical DMA ==
> OHCI 1394 adapters support two basic modes of operation for 
> non-isochronous transfers.
> One uses "context buffers" to source/receive data transmitted to / 
> received from the 1394 bus.  These "context buffers" are memory blocks 
> in a linked list format supplied by the host driver.  After a "context 
> buffer" has been read from / written to the host controller signals an 
> interrupt to the host driver.  This interrupt can be used to initiate a 
> callback to the appropriate driver based on what 1394 addresses were 
> accessed.
> 
> The second mode "Physical DMA" uses the 1394 addresses to directly 
> address host memory.  The host controller performs DMA directly on host 
> memory using the 1394 addresses and does NOT signal an interrupt to the 
> host CPU/driver.  This is very useful for performing large transfers 
> without consuming any host CPU time, however, it provides no indication 
> when such a transfer starts or finishes.  It also turns the 1394 bus 
> into a complete security gap.  If 1394 devices are all "trusted" 
> devices, then this is a non-issue.  If, however, "untrusted" devices can 
> be attached to the 1394 bus, then this is a complete security breach.

Indeed.

PS: What we are discussing here should not distract us from fixing the 
sbp2<->ohci1394 bug ("login timed out") quickly...! I will look into 
suitability of hpsb_allocate_and_register_addrspace() for such a quick 
fix ASAP.
-- 
Stefan Richter
-=====-=-==- ---= -=--=
http://arcgraph.de/sr/



