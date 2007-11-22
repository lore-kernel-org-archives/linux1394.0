Message-ID: <47457E2D.6030105@joow.be>
Date: Thu, 22 Nov 2007 14:03:41 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>	
	<47434DDD.3050807@redhat.com> <4743D47A.5030603@s5r6.in-berlin.de>	
	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>	
	<47447333.1010802@joow.be>
	<59ad55d30711212033s2d3de7afq9f09b8d388baa9a8@mail.gmail.com>
In-Reply-To: <59ad55d30711212033s2d3de7afq9f09b8d388baa9a8@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On Nov 21, 2007 1:04 PM, Pieter Palmers <pieterp@joow.be> wrote:
> ...
>>> We can do this in two ways: either add a new iso_receive ioctl that
>>> takes the payload size and returns the iso cycle timestamps, or we can
>>> just change the existing ioctl.  I think it makes more sense to just
>>> add a new ioctl, even though it's probably just fedora that uses the
>>> new stack at this point.
>> I haven't looked at the juju API yet, but I guess it's now I have to ask...
>>
>> Does Juju have an API that allows me to specify a set of buffers to copy
>> the packets in? i.e. one buffer into which all headers are put, and one
>> where the payload is put as one big uninterrupted 'stream'?
> 
> It does but this will require an OHCI 1.1 chipset to work in a
> zero-copy mode, since what you're describing is essentially the
> dual-buffer iso-receive mode that's exclusive to 1.1.    OHCI 1.0 does
> have a "throw away iso header" mode, which is what video1394 uses, but
> it's not useful for audio since it 1) throws the header away and 2)
> can only split out the ieee1394 iso header and not the iec61883
> streaming headers.
> 
> The dual-buffer is ideal for receiving iec61883 streams, even though
> it's a little tricky to use.  The idea of behind doing the software
> fallback in-kernel is to make it easy for appications to take
> advantage of dual buffer.  If the card doesn't support dual-buffer,
> there will have be a memcpy somewhere to reassemble the stream anyway.
I think I can live with 'dual-buffer' emulation for OHCI 1.0 cards, 
since that would mean I don't have to do it myself :).

> 
> At this point there is no libraw1394 API for this functionality but
> the juju ioctls gives access to this and we should define a few
> libraw1394 extensions that exports this.  Suggestions welcome :)

I'll describe the way we'd like to implement our streaming engine, I 
guess that will give enough information for a useful API.

The scheme we use for our streaming engine is very similar to the OSX 
CoreAudio style.
The basic idea is that we use the timestamp information embedded in the 
stream to feed a delay-locked-loop that will predict the time instant at 
which we have one 'period' of data available. Once the time has come to 
transfer the data to the client, the data buffer contents are demuxed 
and converted to the appropriate data type.

This means that the ISO reception callback currently is not much more 
than checking the validity of the packets and putting the payload into 
one large continuous data buffer.

So if the Juju stack would allow us to supply a certain piece of memory 
that is used to DMA the payload in, and another one to DMA the header 
in, we're happy (i.e. dual buffer). The ideal situation would be that 
the DMA engine treats these buffers as circular buffers. But that's not 
really necessary.

The main point is that we do need accurate info regarding the buffer 
content and the DMA engine status. The current implementation of 
libraw1394 makes it very difficult to figure out how many packets are 
buffered by the receive section, or the number of packets that are 
queued in the transmit buffers. This is mostly due to the 'pull' nature 
of libraw, whereas I'd prefer a 'push' model where the application is 
responsible for writing the data to the buffers on time.

As a side-note I think it would be nice to also keep the current 'pull' 
model since it's way easier to use when there is no latency constraint.

Greets,

Pieter



