Message-ID: <439C4D48.8000702@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How can I get the number of ISO channels of a card?
References: <1134279591.2425.11.camel@localhost>	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>
In-Reply-To: <1134308184.2425.60.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 11 08:03:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> On Sun, 2005-12-11 at 12:56 +0100, Stefan Richter wrote:
...
>>Do you just want to avoid that initialization of iso 
>>reception/transmission eventually fails because application software 
>>does not know what the limits are, and error values are too unspecific?
> 
> Yes. Currently there is no way to know in userspace (libdc1394) if a
> context is already used (AFAIK). This task is left to the application
> program using the libdc1394, which means it's often hardcoded to 0 or 1.
> Obviously this is not a Very Good Thing (tm).

Hmm, did I misunderstand you? It looks like you indeed meant channels, 
not IR/IT contexts. IR/IT *contexts* are resources of a FireWire 
interface, i.e. of a FireWire card's link layer controller. OTOH, 
*channels* are a resource of a whole bus --- consisting of all nodes on 
the bus ---, not just of a card.

Note that isochronous *bandwidth* needs to be managed too along with 
channels, as another bus-wide resource.

> To fix this problem, I would like to implement an automatic ISO context
> allocation in libdc1394.

If we speak about iso channels and bandwidth:

Firstly, there is of course the _requirement_ to allocate/ reallocate/ 
deallocate isochronous channels and bandwidth. It is necessary in order 
to avoid their over-utilization, else transmissions could not be 
properly directed (to channels) and could not be isochronous (if the 
total of iso transmissions takes longer than fits into an isochronous 
cycle).

However, how far it can be _automated_ is another topic. Just one of the 
  problems is that _who_ allocates/ reallocates/ deallocates is specific 
to application protocols. I.e. is the talker, a listener, or another 
node responsible for it? Only the place _where_ to allocate/ reallocate/ 
deallocate is standardized for all protocols on top of IEEE 1394: It is 
the Isochronous Resource Manager. At least this answers how application 
software can find out which channels and how much bandwidth are 
available: They read the respective Control And Status Registers at the 
IRM. (For actual management of channels and bandwidth, lock transactions 
to the IRM's registers are used.)

As far as I remember, helper functions for management of channels and 
bandwidth are planned for libraw1394. Or maybe I mistake this for 
another library...? Note that these helpers do not solve the two 
fundamental issues that (a) you are dealing with bus-wide resources that 
have to be shared by all nodes cooperatively, and (b) that 
responsibilities in iso resource management depend on high-level protocols.

But if we speak about IT/IR *contexts*:

There does not seem to be an immediate need to manage them at 
application level. It is not possible to over-utilize them; either you 
get one or there are no more left to get.

> My first idea was that the number of contexts
> would be enough but your reply made me realise that of course other
> devices compete for the precious contexts (SBP2?). Something may thus be
> necessary at a lower level to keep track of what is used (wild guess).

Users of iso channels, bandwidth, contexts are any isochronous 
applications on top of raw1394, furthermore video1394 and dv1394. SBP-2 
uses only asynchronous transactions, thus no iso channels, bandwidth, 
contexts. SBP-3 may use isochronous transfers but there is no SBP-3 
hardware in sight, hence no sbp3 driver. AFAIK eth1394 uses an iso 
channel for asynchronous streams, but no iso bandwidth or contexts.

>>You are more interested in the number of _unused_ contexts than in the 
>>total number of hardware-implemented contexts, right?
> 
> That's right, I need to know what's available.
> 
> Bonus question: how is this issue handled for DV streams (libiec61883?
> dc1394?) 

If we speak about channels and bandwidth:

My guess is that application software at the PC needs to take care of 
allocation/ reallocation/ deallocation of iso resources. But I actually 
don't know the involved protocols.

If we speak about IT/IR contexts:

I guess they try to get what they need.
-- 
Stefan Richter
-=====-=-=-= ==-- -=-==
http://arcgraph.de/sr/



