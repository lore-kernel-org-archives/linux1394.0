Message-ID: <43C6EFF6.3020102@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 address space
References: <43BFAEE9.7090707@s5r6.in-berlin.de>
In-Reply-To: <43BFAEE9.7090707@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 12 16:12:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Virgil Smith <Virgil@Nomadics.com>

I wrote:
> sbp2 currently puts its status FIFO at the address range of 
> 0xfffe_0000_0000 ... 0xfffe_0000_0220
[...which is in the physical range of some OHCI adapters...]
> What is the solution?
>  - Modify ohci1394 to keep the physical range below sbp2's status FIFO?
> Or
>  - move sbp2's status FIFO into the "upper address space" (OHCI 1.1
>    figure 1-2), between 0xffff_0000_0000 and the CSR space, i.e. below
>    0xffff_f000_0000?

I realized by the comment in sbp2.h that 0xfffe_0000_0000 was 
deliberately chosen to benefit from posted writes (OHCI 1.1 section 
3.3.3). I am not sure that this is safe. Sbp2 does not detect and 
recover from lost writes to the status FIFO. Wouldn't a crowded PCI bus 
lead to "aborting sbp2 command"s...?

I think I will implement several of Virgil's ideas and also address 
related issues. In particular,

1. extend ieee1394's low level interface to let host controllers specify
    features of address ranges (physical DMA capability, also posted
    writes).

2. Extend ieee1394' high level interface to allow for allocation of
    address ranges with special features.

3. Let sbp2 allocate variable address ranges for its status FIFOs which
    are guaranteed to reside outside of the physical range. I think they
    should also reside outside posted writes area.

4. Let sbp2 check if physical DMA is available for data and ORBs. If
    not, register the lower 4GB address space as if
    CONFIG_IEEE1394_SBP2_PHYS_DMA was set. Still crude, but better than
    the compile option which I will then eliminate.

5. Change ohci1394 to set the physical upper bound to considerably less
    than 0xffff_0000_0000 on LLCs which feature a programmable physical
    upper bound. This leaves a range which features posted writes but is
    not served by the physical response unit.

6. While we are at it, correct the disabling of physical DMA. Virgil
    commented on that in September.

7. Add a check in ohci_irq_handler() for IntEvent.PostedWriteErr.
    IMO there should be a warning about this host bus error at least if
    compiled for excessive debugging output. Same for events like
    cycleLost.

The essence of step 3 can be implemented before steps 1 and 2. Since it 
is an overdue bug fix I will start with step 3.

If we disable posted writes for sbp2's status FIFO, we _might_ get rid 
of some "aborting command" situations at the cost of some asynchronous 
bandwidth. One reason more to implement gap count optimization. :-)

Whoever is interested in the new features of steps 1 and 2 should follow 
up and extend raw1394 and libraw1394 to make the features available to 
user space.

Does anybody have objections, corrections, further ideas?
-- 
Stefan Richter
-=====-=-==- ---= -==-=
http://arcgraph.de/sr/



