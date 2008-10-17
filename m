Message-ID: <48F8A597.1090105@joow.be>
Date: Fri, 17 Oct 2008 16:47:51 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78: Port FFADO
	to	the new firewire stack]
References: <20081017084916.GK13328@ltw.loris.tv> <48F854B7.9090809@joow.be>
	<48F87FD1.8020907@s5r6.in-berlin.de>
In-Reply-To: <48F87FD1.8020907@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Adrian Knoth wrote:
>>> Hi!
>>>
>>> I don't know if ffadotrac is subscribed to the linux1394-devel list. ;)
>> AFAIK linux1394 doesn't require subscription... but we'll see...
> 
> Yes, it is possible to post without being subscribed.
> 
> There is some moderation in place, but _only_ for mails which are bigger 
> than 100kB or which were flagged by sf.net's spam filters.
> 
>>> Is it possible to address these two issues?
>>>
>>>    - initialization of handle->iso.fd earlier in libraw1394
>>>    - iterating the (callback) handlers
> [...]
>>>  > For the new stack, things are pretty much the same, except that
>>>  handle->fd is now handle->iso.fd and initialized by
>>>  raw1394_iso_xmit_init(). In other words, the raw1394_read_cycle_timer()
>>>  calls can only succeed after ISO initialization.
> [...]
>>>  This means that the juju implementation is not backward compatible 
>>> to the
>>>  old one. There is no reason to tie the cycle timer read to an ISO
>>>  descriptor since it's not related to an ISO stream. It's a global 
>>> function
>>>  of the card, not the stream.
> 
> In juju's ABI, the client does not access the card but a node. 
> Nevertheless, there may be ways to fix libraw1394's juju backend to 
> allow raw1394_read_cycle_timer independent of the existence of an IT or 
> IR context.
That would be nice.

> 
> This just shows once more the major problem that libraw1394's juju 
> backend is facing:  The libraw1394 API (towards application programs) is 
> lower-level than juju's kernel-to-userspace API/ABI.
I don't really understand what you mean here. I certainly hope I will 
have more direct control over the behavior of the juju stack compared to 
the old one.

[...]

> 
>>>  > However, moving to the new stack should IMHO be accompanied by 
>>> switching
>>>  to the new API. There's no need to hurry, since Juju won't be fully
>>>  featured before Linux 2.6.29. On the other hand, there's no use in
>>>  developing for the old stack for years. One could expect 2.6.29 
>>> within six
>>>  months. It might be worthwhile to keep and maintain the 2.0 release 
>>> branch
>>>  while changing the trunk to Juju.
>>>
>>>  Something like that is the idea, but priority is on releasing 2.0 at 
>>> the
>>>  moment. After all, if libraw is 100% backwards compatible it doesn't
>>>  matter what stack the user runs. The main issue with switching to 
>>> juju is
>>>  that it will take quite some time before it has propagated to the 
>>> majority
>>>  of users.
>>>
>>>  >
>>>  > I feel, ffado-3.0 is way too late for this. It should be targeted 
>>> as the
>>>  follow-up release to the 2.0.
>>>
>>>  There is no reason to put juju support in the 2.0 series, since the old
>>>  style should keep working, even on juju systems. As far as I can assess
>>>  it, the changes required to make efficient use of the juju native 
>>> API will
>>>  be fairly extensive.
> 
> You are probably aware that some of the juju ABI features (some of which 
> are in the process to be added) are meant to accommodate libdc1394, a 
> library which can make good use of an interface that is a little bit 
> higher-level than the (lib)raw1394 interface.  I think that ffado is in 
> a similar category.  I.e. we should use the fact that the juju ABI is 
> still young in order to shape it to the requirements of users like ffado.
> 
>>>  The main issue is that the current implementation is
>>>  built around the per-packet callback paradigm, where the new style 
>>> would
>>>  be based around a per audio-buffer callback. One of the challenges with
>>>  that is that the number of packets that constitute one audio buffer is
>>>  variable. The scheduling of hardware interrupts will have to be done
>>>  taking that into account, which is not really accounted for with the
>>>  current implementation.
> 
> Is the problem that it is not possible to vary the handler function from 
> packet to packet, or is the problem with when the handler is called?

The problem I'm referring to here is that the current stack doesn't 
allow to set the 'callback interval' ('interrupt') in a flexible way. 
I'll try and explain what we need, but I don't really have time to 
refine it.

What we require is very good control over the time instant where we are 
notified of new packets. Currently we can only specify a certain 
interval, but we don't know the absolute time instant. We therefore have 
to use a safety margin that is as large as the interrupt interval since 
we can be woken up anywhere between '0' and 'interrupt_interval' after a 
packet has arrived.

What we require is that the hardware and the stack notifies us once a 
specific amount of payload has been received, not when a specific amount 
of packets have been received. Currently we can only specify the number 
of packets between wakeups, and that is not good enough since the amount 
of payload can vary between packets.

You have to keep in mind that a target goal for FFADO is minimal 
round-trip latency. This means that we want to minimize the 
receive->process->transmit interval, hence we need very good control 
over timing. We also want minimal CPU load, therefore minimal interrupt 
frequency. At the same time we also have to be able to align the 
incoming and outgoing streams.

The most interesting receive model would be one where we can specify the 
amount of payload that triggers an interrupt/wakeup. Suppose we have a 
frame rate of 48000frames/sec. This means that on average there are 6 
frames per packet. However the spec uses 8 frames per packet and now and 
then inserts (1 out of 4) empty packets to match the rate. If the audio 
system uses a buffer size of e.g. 64 frames, we want to be woken as soon 
as there are 64 frames of payload in the buffer. This can be anywhere 
between 8 and 11 packets. It should then be possible to process exactly 
64 frames of payload (which will be an integer number of packets), and 
leave the remaining packets for the next wakeup.

For a transmit stream a similar model should be present: we should be 
woken once a certain amount of payload data is transmitted. In most 
cases it's not really critical since we are usually driven by the 
receive stream. Nevertheless the data we write has to be 'flushed' to 
the device at the right time. If that's too early, we haven't written 
our data yet, if it's too late the card runs out of data.

I'd think this 'flush' can be done at the time we write the data. This 
would eliminate the need for a transmit 'packet processed' interrupt. 
There is one exception to this: transmit-only scenario's where we can 
use the firewire wakeup timing as reference.

A second issue is that it should be possible to modify the wakeup 
timing, since this is required to align the incoming and outgoing 
streams efficiently. Sometimes it is required to drop or add a few 
frames (or even packets) in order to ensure that the roundtrip latency 
is what we want it to be. Since dropping/adding frames will change 
either the transmit or the receive buffer fill, we have to be able to 
adjust the wakeup timing. A sidenote is that you only have the required 
information to calculate the correction when the streams are running, so 
it has to be possible to do this at runtime.

Also note that we do device combining, meaning that we have multiple 
incoming and outgoing streams that have to be aligned.

What I would like to implement for FFADO is the simple 2-buffer DMA model:

The audio system uses 64 frames per 'period'. We allocate 2 periods 
worth of buffering on the receive side, and two on the transmit side. 
The transmit buffers are prefilled with zeros. We initiate streaming, 
both receive and transmit. The transmit buffer gets emptied by the OHCI 
card, the receive buffer gets filled. Once 64 frames of payload have 
been received, the stack wakes us. We process the frames and write the 
result to the transmit buffer. The write also updates the DMA program of 
the controller to add the new packets. We wait for the next 64 frames.

I don't have the time to be more specific at this moment, so I hope this 
gives an idea of the requirements.

Greets,

Pieter







