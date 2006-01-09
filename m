Message-ID: <43C28E9F.3050903@Nomadics.com>
From: Virgil Smith <Virgil@Nomadics.com>
MIME-Version: 1.0
Subject: Re: sbp2 address space
References: <43BFAEE9.7090707@s5r6.in-berlin.de>
In-Reply-To: <43BFAEE9.7090707@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  9 08:27:05 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

Why not implement a more complete solution, by adding functions for 
allocating address space at run time rather than hardcoding addresses?

A list is already being kept of non-Physical DMA address ranges to 
support notification callbacks.  Also, a short list of required 
properties (alignment, Physical-DMA vs non-Physical DMA) could be added 
to the interface along with a couple of sentences of documentation 
describing the significance of the properties.  If this function handles 
the allocation setup for Physical DMA ranges, it could avoid some 
repeated code in the drivers AND it could open up Physical DMA transfers 
to users of raw1394 (assuming the raw1394 interface provided a means of 
accessing this functionality).

Frankly the existence of such a facility would have saved me an 
embarrassing amount of development time.

Lastly, such an interface could "hide" the enabling/disabling of 
Physical DMA from individual drivers.  Since Physical DMA is such a 
performance boon, but significant security risk, options for configuring 
it have been much discussed in the past.  Such an allocation function 
could transparently provide a non-Physical DMA memory range (with no 
access callback) when a Physical DMA range is requested if the system 
configuration disallowed Physical DMA (or if the adapter did not support 
it, etc.).

== Background: Physical DMA ==
OHCI 1394 adapters support two basic modes of operation for 
non-isochronous transfers. 

One uses "context buffers" to source/receive data transmitted to / 
received from the 1394 bus.  These "context buffers" are memory blocks 
in a linked list format supplied by the host driver.  After a "context 
buffer" has been read from / written to the host controller signals an 
interrupt to the host driver.  This interrupt can be used to initiate a 
callback to the appropriate driver based on what 1394 addresses were 
accessed.

The second mode "Physical DMA" uses the 1394 addresses to directly 
address host memory.  The host controller performs DMA directly on host 
memory using the 1394 addresses and does NOT signal an interrupt to the 
host CPU/driver.  This is very useful for performing large transfers 
without consuming any host CPU time, however, it provides no indication 
when such a transfer starts or finishes.  It also turns the 1394 bus 
into a complete security gap.  If 1394 devices are all "trusted" 
devices, then this is a non-issue.  If, however, "untrusted" devices can 
be attached to the 1394 bus, then this is a complete security breach.


Stefan Richter wrote:

> Hi all,
>
> sbp2 currently puts its status FIFO at the address range of 
> 0xfffe_0000_0000 ... 0xfffe_0000_0220 (FireWire bus addresses, i.e. 
> addresses according to ISO/IEC 13213). This range must not fall into 
> the "physical range" of OHCI host adapters (OHCI 1.1 figure 1-2, see 
> also OHCI 1.1 sections 12 and 5.15).
>
> Most OHCI implementations hardwire the physical range to 
> 0x0000_0000_0000 ... 0x0000_ffff_ffff. A few however implement a 
> writable PhysicalUpperBound register. Ohci1394 sets this register to 
> the maximum allowed value which extends the physical range to 
> 0x0000_0000_0000 ... 0xfffe_ffff_ffff.
>
> Sbp2 has never worked with the latter kind of host adapters, except if 
> physical DMA was disabled. Else sbp2 always ended up in an alleged 
> login timeout. http://marc.theaimsgroup.com/?t=113639033500002
>
> What is the solution?
>  - Modify ohci1394 to keep the physical range below sbp2's status FIFO?
> Or
>  - move sbp2's status FIFO into the "upper address space" (OHCI 1.1
>    figure 1-2), between 0xffff_0000_0000 and the CSR space, i.e. below
>    0xffff_f000_0000?
>
> Are any FireWire protocols or important application programs already 
> using the upper address space? If we move sbp2's status FIFO, we don't 
> want to break other software. No other 1394 high-level driver is using 
> the upper address space. Oracle's Endpoint (SBP-2 target) seems not to 
> use it either. What about applications like AV/C "targets"?
>
> Or is it better to leave sbp2 as it is but restrict ohci1394 to use 
> the same physical range on _all_ controllers, i.e. 0x0000_0000_0000 
> ... 0x0000_ffff_ffff == 4 GB?
>
> Does PCIe provide a bigger host bus address space than PCI?


-- 
=====================================================
Virgil Smith               EMAIL: Virgil@Nomadics.com
Nomadics Inc               HTTP:  www.Nomadics.com
1024 S. Innovation Way     PHONE: 405-372-9535
Stillwater, OK 74074, USA  FAX:   405-372-9537
=====================================================






