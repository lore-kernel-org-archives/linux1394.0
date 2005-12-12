Subject: Re: How can I get the number of ISO channels of a card?
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <439C4D48.8000702@s5r6.in-berlin.de>
References: <1134279591.2425.11.camel@localhost>
	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>
	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>
	 <439C4D48.8000702@s5r6.in-berlin.de>
Message-Id: <1134394275.2345.49.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 05:33:22 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hello Stephan,

On Sun, 2005-12-11 at 17:01 +0100, Stefan Richter wrote:
> Damien Douxchamps wrote:
> > On Sun, 2005-12-11 at 12:56 +0100, Stefan Richter wrote:
> ...
> >>Do you just want to avoid that initialization of iso 
> >>reception/transmission eventually fails because application software 
> >>does not know what the limits are, and error values are too unspecific?
> > 
> > Yes. Currently there is no way to know in userspace (libdc1394) if a
> > context is already used (AFAIK). This task is left to the application
> > program using the libdc1394, which means it's often hardcoded to 0 or 1.
> > Obviously this is not a Very Good Thing (tm).
> 
> Hmm, did I misunderstand you? It looks like you indeed meant channels, 
> not IR/IT contexts. IR/IT *contexts* are resources of a FireWire 
> interface, i.e. of a FireWire card's link layer controller. OTOH, 
> *channels* are a resource of a whole bus --- consisting of all nodes on 
> the bus ---, not just of a card.

I found why I mixed things a bit... I had this article from Point Grey
in mind, among others:

http://www.ptgrey.com/support/kb/index.asp?a=4&q=146

It says:

"MAXIMUM NUMBER OF DMA CHANNELS
The number of simultaneous DMA channels (also known as isochronous
transmit / receive contexts) supported by the card determines the number
of IEEE-1394 cameras that can be running (streaming images) at the same
time. Although the 1394a standard limits the maximum number of
simultaneous isochronous channels to 16, there is currently no host
adapter that is capable of supporting 16 channels."

So it looks like from their POV it's the same. Is there a place where
the difference is explained? Any pointer would be appreciated.

> Note that isochronous *bandwidth* needs to be managed too along with 
> channels, as another bus-wide resource.

Yes, ideally this should all be merged. We'll need an interface to the
IRM to do that, I guess.

> > To fix this problem, I would like to implement an automatic ISO context
> > allocation in libdc1394.
> 
> If we speak about iso channels and bandwidth:
> 
> Firstly, there is of course the _requirement_ to allocate/ reallocate/ 
> deallocate isochronous channels and bandwidth. It is necessary in order 
> to avoid their over-utilization, else transmissions could not be 
> properly directed (to channels) and could not be isochronous (if the 
> total of iso transmissions takes longer than fits into an isochronous 
> cycle).
> 
> However, how far it can be _automated_ is another topic. Just one of the 
>   problems is that _who_ allocates/ reallocates/ deallocates is specific 
> to application protocols. I.e. is the talker, a listener, or another 
> node responsible for it?

OK, for what IIDC (cameras) are concerned, the application has to set
the ISO channel. If two cameras stream video on the same channel it
results in garbled video. This is what I want to avoid.

> Only the place _where_ to allocate/ reallocate/ 
> deallocate is standardized for all protocols on top of IEEE 1394: It is 
> the Isochronous Resource Manager. At least this answers how application 
> software can find out which channels and how much bandwidth are 
> available: They read the respective Control And Status Registers at the 
> IRM. (For actual management of channels and bandwidth, lock transactions 
> to the IRM's registers are used.)

> As far as I remember, helper functions for management of channels and 
> bandwidth are planned for libraw1394. Or maybe I mistake this for 
> another library...? Note that these helpers do not solve the two 
> fundamental issues that (a) you are dealing with bus-wide resources that 
> have to be shared by all nodes cooperatively, and (b) that 
> responsibilities in iso resource management depend on high-level protocols.

I would be very happy if there was such an interface. It would suffice
for simple topologies (one interface card per bus) with S400 devices.

> But if we speak about IT/IR *contexts*:
> 
> There does not seem to be an immediate need to manage them at 
> application level. It is not possible to over-utilize them; either you 
> get one or there are no more left to get.
> 
> > My first idea was that the number of contexts
> > would be enough but your reply made me realise that of course other
> > devices compete for the precious contexts (SBP2?). Something may thus be
> > necessary at a lower level to keep track of what is used (wild guess).
> 
> Users of iso channels, bandwidth, contexts are any isochronous 
> applications on top of raw1394, furthermore video1394 and dv1394. SBP-2 
> uses only asynchronous transactions, thus no iso channels, bandwidth, 
> contexts. SBP-3 may use isochronous transfers but there is no SBP-3 
> hardware in sight, hence no sbp3 driver. AFAIK eth1394 uses an iso 
> channel for asynchronous streams, but no iso bandwidth or contexts.
> 
> >>You are more interested in the number of _unused_ contexts than in the 
> >>total number of hardware-implemented contexts, right?
> > 
> > That's right, I need to know what's available.
> > 
> > Bonus question: how is this issue handled for DV streams (libiec61883?
> > dc1394?) 
> 
> If we speak about channels and bandwidth:
> 
> My guess is that application software at the PC needs to take care of 
> allocation/ reallocation/ deallocation of iso resources. But I actually 
> don't know the involved protocols.

OK, thanks. I think I'll have to read a bit more about the difference
between contexts and channels before I can fully understand all
that. ;-)

Damien

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/





