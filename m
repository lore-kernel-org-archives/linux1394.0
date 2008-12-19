Message-ID: <494BA9C7.6070806@s5r6.in-berlin.de>
Date: Fri, 19 Dec 2008 15:03:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Two applications steal their isoc packets from each other
References: <494A5F34.7090300@mpifr-bonn.mpg.de>
	<494AE2E3.6030602@s5r6.in-berlin.de>
	<494B9356.2070000@mpifr-bonn.mpg.de>
In-Reply-To: <494B9356.2070000@mpifr-bonn.mpg.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: en <en@mpifr-bonn.mpg.de>
Cc: linux1394-devel@lists.sf.net

en wrote:
> Stefan Richter schrieb:
>> en wrote:
>>> Hello
>>>
>>> Recently, I detected an unattractive behavior when
>>> receiving data from an isochronous channel. I'm
>>> using Debian (Etch and Lenny), OHCI 1.1, and I
>>> guess it's the old stack.
>> 
>> Etch has the old stack (distrowatch tells me it's on kernel 2.6.18).
>> AFAIU Lenny had the new stack for a while but is now back at the old
>> one.  "ls /sys/bus/{firewire,ieee1394}/devices/" shows you which one is
>> active.
> 
> gives:
> 00e0180000bb2edd  00e0180000bb2edd-0  fw-host0

...and, I presume, also a message regarding firewire/devices/ not
existing (firewire-core not loaded) or at least empty (just
firewire-ohci not loaded).

The ieee1394 directory (with device names as you got them) is exposed by
the classic ieee1394 stack, while the new firewire stack alias juju
exposes the firewire directory.

>> From OHCI 1.1 clause 10.4.3:  "If more than one IR DMA context specifies
>> receives for packets from the same isochronous channel, the context
>> destination for that channel's packets is undefined."
> 
> One fundamental idea of isochronous streams is that they are
> broadcasts. There can 0 to n listeners on the same channel at
> the same time. It is a pitty that this advantage ends at
> clause 10.4.3.

Well, they still /are/ broadcasts as per IEEE 1394, regardless of this
OHCI clause.

IEEE 1394 broadcast transactions (i.e. all isochronous transactions and
some special types of asynchronous transactions) are received by _all_
link layers on the bus, or at least by all link layers which listen to
the respective channel.

And sure enough, all the link layers which you attached to the bus do
indeed receive the iso stream.  There can be 0..n link layers listening
to the stream --- as many link layers as you can fit into your box.

The details how link layer implementations write broadcast data into
local system memory and how OS software exposes these memory buffers to
application software is an entirely different question.  It's out of
scope of IEEE 1394 but (in parts) in scope of OHCI.

>> The library and drivers let you create multiple iso receive contexts for
>> the same channel, but then these contexts will behave randomly as the
>> OHCI spec says.
> 
> That means it makes no sense to have multiple contexts for the
> same channel.

Let's analyze this layer by layer.  First the hardware layer:  Obviously
it makes no sense to dedicate multiple DMA units (hardware resources) to
do the same thing twice or more times.

Now the operating system software layer:  The rawiso and the
firewire-cdev kernel-to-userspace APIs for isochronous contexts simply
map 1 client context to 1 hardware context.  This clearly limits what
such an iso context can do for you.  But it also enables a very
efficient and simple implementation... or at least "very efficient and
simple" for a large majority of use cases.  libraw1394, as a thin
userspace part of the operating system software layer, inherits the
pluses and minuses of the kernel layer.

Most application software won't care about the drawback.  But if you
require the data to be multiplexed from one IEEE 1394 link layer to
several client applications, you have to
  a) come up with your own solution on top of libraw1394, or
  b) come up with your own solution directly on top of one of the
     kernel-to-userspace APIs, or
  c) stick with the early linux-2.4/ early linux-2.6/ libraw1394-1.x
     old isochronous API.

b) wouldn't gain you anything over a), except a lower level of control
over buffer management and iso receive event notification.  c) cannot be
recommended because you would be stuck with old system software.

>>> My questions now:
>>> Is this behavior known and tolerated? Will the new
>>> stack handle this better so that there can be multiple
>>> applications on the same machine reading from the same
>>> isochronous channel at the same time?
>> 
>> At the moment, the new firewire drivers behave just like rawiso, i.e.
>> raw1394_iso_recv_init and friends:  There can be several contexts for
>> the same channel, but they will behave in random ways.
>> 
>> We will most certainly not implement something to duplicate packets from
>> one channel to multiple clients --- at least not in the new firewire
>> drivers because that would clash with the current zero-copy isochronous ABI.
> 
> Hmm...? Multiple clients could all read out of the same buffer
> to avoid duplicating packets, couldn't they? At latest at this
> point I should stop to discuss this further, because I have not
> the knowledge about the firewire stack and how it works internally.

Yes, multiple threads or even processes can of course share a buffer.
But then you have to coordinate buffer management of course, and this is
probably not a trivial matter.  There would have to be one thread which
acts as the mediator between all the other clients on one hand and the
stupid simplistic kernel (or libraw1394) on the other hand.

> Stefan, very thanks for your answer. For my problem I will find
> a workaround (just avoid having multiple clients).
> 
> Merry Christmas.
> 
> eddy
> 

Merry Christmas to you too,
-- 
Stefan Richter
-=====-==--- ==-- =--==
http://arcgraph.de/sr/

