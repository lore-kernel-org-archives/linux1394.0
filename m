Message-ID: <432D2250.9070608@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: phys_dma and ditching that other OS Boot
References: <4328BE9B.8010403@Nomadics.com> <4329DC1B.9090304@s5r6.in-berlin.de> <4329EBDB.5070303@Nomadics.com>
In-Reply-To: <4329EBDB.5070303@Nomadics.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 18 01:17:10 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Virgil Smith <Virgil@Nomadics.com>

Virgil Smith wrote on 2005-09-15:
>> But do we ever need to clear PhysicalRequestFilter in the first place? 
>> All bits in PhysicalRequestFilter shall be 0 after (bus) reset
...
> Actually according to OHCI 1.1 clause 5.14.2 all PhysicalReqResourceN 
> bits are cleared to zero.  However, the physReqResourceAllBuses bit is 
> unaffected by bus resets. 

Correct; I overlooked this rule.

> As this bit affects behavior related to 
> non-local busses, rather than behavior related to particular nodes, I'm 
> not sure how to interpret the effect of physReqResourceAllBuses being 
> set while all PhysicalReqResourceN bits are cleared.

It would mean that async physical requests from nodes behind 1394.1 
bridges (once they came into existence) would be more privileged than 
nodes on the local bus. Not very sensible.

IMO physReqResourceAllBuses should be cleared whenever any restriction 
of physical requests is desired.

> Similarly, asynReqResourceAll is not affected by bus resets, and since 
> asynReqResourceAll, if set, overrides all asynReqResourceN bits, 
> AsynchronousRequestFilter is not necessarilly <effectively> cleared on 
> bus resets.  In point of fact the lines
>    reg_write(ohci,OHCI1394_AsReqFilterHiSet, 0xffffffff);
>    reg_write(ohci,OHCI1394_AsReqFilterLoSet, 0xffffffff);
> associated with bus reset handling are redundant for this reason 
> (because asynReqResourceAll was set by the init routine).  Of course 
> non-compliant hardware would be a reason to add those otherwise 
> redundant sets, though making the set in ohci_initialize and the set in 
> the bus reset handling consistent would be a nice touch.

I agree.

>> Furthermore, OHCI1394_PhyUpperBound is only set in the bus reset 
>> interrupt handler. Should it be set in ohci_initialize() too?
> 
> I'd take the position that any device register that is used should be 
> initialized from ohci_initialize unless there are clear reasons for 
> postponing something until after the first bus reset, and that if such a 
> condition exists it should be clearly commented.

Ditto.

>> Hmm. 0x0001_0000_0000 is the value to be returned if 
>> physUpperBoundOffset is implemented as read-only instead of 
>> read/write. I did not find a clause that says that a register value of 
>> 0 (which is a valid value according to figure 5-27) shall work like an 
>> offset of 0x0001_0000_0000. Did I miss something? 
> 
> Actually I think we both missed something.
> 0 seems to be a valid value to set (if the register is read-write).
> 0 is the <value> returned by reading physUpperBoundOffset if the 
> register is read-only.
> 0x0001_0000_0000 will be the upper bound of the physical address range 
> if the register is read-only.
> 
> So, if a value of 0 is read from the physUpperBoundOffset register 
> either no addresses fall within the physical address range or the 
> physical address range is [0 - 0x0001_0000_0000).

Ugly, but correct according to the spec.

> OK, physUpperBoundOffset is NOT affected by bus resets.  I'd recommend 
> moving manipulation of this register into ohci_initialize.  The fact 
> that reading a value of 0 means that the actual upper bound is either 0 
> or 0x0001_0000_0000 impacts how this property should be reported, if it 
> ever is reported to anything, (something I hope to get to soon).

OK. Should the simple set/clear register access fix that you mentioned 
in your initial post 
http://marc.theaimsgroup.com/?l=linux1394-devel&m=112662247514797 be 
postponed until it is clear how to use the three related groups of 
registers consistently? Or shall I submit it along with the other 
pending ieee1394 updates in the next few days?
-- 
Stefan Richter
-=====-=-=-= =--= =--=-
http://arcgraph.de/sr/



