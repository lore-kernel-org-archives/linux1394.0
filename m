Message-ID: <48F8E727.1010900@joow.be>
Date: Fri, 17 Oct 2008 21:27:35 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78: Port FFADO
	to	the new firewire stack]
References: <20081017084916.GK13328@ltw.loris.tv>	<48F854B7.9090809@joow.be>	<48F87FD1.8020907@s5r6.in-berlin.de>	<48F8A597.1090105@joow.be>
	<48F8C162.5060508@s5r6.in-berlin.de>	<48F8C8D2.5030802@joow.be>
	<48F8D973.9060208@s5r6.in-berlin.de>
In-Reply-To: <48F8D973.9060208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> A side question on that: if a bus reset happens during ISO transmit or 
>> receive, we are supposed to keep on transmitting/receiving on the same 
>> channel for at max 1 second. Meanwhile we should renegotiate the 
>> channels with the device and restart them. From that point on we should 
>> be receiving/transmitting on the new channels.
>>
>> In theory this should all be done such that no packets are dropped. 
>> However in practice I think we can live with an resync when a busreset 
>> occurs.
> 
> Once Jay's isochronous resource allocation ABI extension is merged, the
> kernel will perform the reallocation of channel and/or bandwidth
> transparently.  Userspace would still have to perform CMP procedures
> (set input/output plug registers), if these apply to ffado driven devices.
The CMP procedures are needed indeed.

> 
>> The main thing is that it might be nice if we can modify the ISO streams 
>> to use a new channel without requiring a start/stop of the stream. They 
>> should also continue running after a bus reset if possible.
> 
> Well, isochronous resource management on the level of IEEE 1394 (I can't
> really speak for the level of AVC/ CMP) is built upon the idea that
> there are the potentially separate entities of an isochronous streamer
> and an initiator (a controlling instance).  The isochronous streamer
> does not care whether resources were reallocated/ re-negotiated.  The
> initiator on the bus is supposed to timely reallocate the resources, and
> in the unlikely event that this fails to tell the streamer to stop
> sending.  I.e. the iso streamer is not cooperative except that it is
> controlled by the initiator, while the initiator is cooperative with
> other initiators through the iso resource allocation/ reallocation/
> deallocation protocol.  (Of course streamer and initiator may reside on
> the same node and even be implemented in the same program.)
> 
> Anyway, what I wanted to say is:  The need to *change* to another
> channel would only arise if reallocation of the previously used channel
> failed.  But this should be _very_ unlikely to happen.  If channel
> and/or bandwidth were successfully allocated in the first place,
> subsequent reallocations should succeed too because they are done before
> any competing new allocations.  Reallocation failures will likely have a
> severe malfunction of the bus as the underlying cause, and switching to
> a different channel may not work then anymore either, as I see it.
I didn't think about it yet, so thanks for the explanation. I see that 
it should not be a problem.

> 
> But *if* you really wanted to change the channel, the current juju
> implementation requires you to create a new context (and discard the old
> one).  OHCI would allow in principle to send each packet to a different
> channel in the very same IT DMA program.  But juju always sets all
> packet headers to the preselected channel of the context:
> http://lxr.linux.no/linux+v2.6.27/drivers/firewire/fw-ohci.c#L2064
> 
> In case of IR, such a limitation is already in the OHCI spec:  You can
> change the channel of an IR DMA only while the DMA is inactive.

That's easy.

We'll see what this turns out to be once it's ok.

Greets,

Pieter



