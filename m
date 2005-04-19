Subject: Re: memory mapped I/O / DMA for ISO streams
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42653884.8000706@joow.be>
References: <42653884.8000706@joow.be>
Message-Id: <1113942113.5016.86.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 19 13:24:29 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2005-04-19 at 18:57 +0200, Pieter Palmers wrote:
> Dear 1394 addicts,
> 
> I have a question for you all:
> Are there any plans or ideas regarding memory mapped I/O for ISO streams 
> in the raw1394 - libraw1394 communication? I see that the ohci1394 
> driver uses DMA to receive ISO buffers, but the transfer to userspace 
> doesn't seem to use mmapped I/O.

Yes, it is using mmap. Make sure you are looking at the new API
implementation and not the old one. See
libraw1394/src/iso.c:do_iso_init().

> - I have a device that is sending ISO packets at a specific rate. I have 
> to make sure that the PC sends exactly as much packets at exactly the 
> same rate to this device.

That is the definition of isochronous.

> - I have two devices that are both sending ISO packets at the same rate 
> (both devices are externally synced to each other). Each device has an 
> ISO stream from and to the PC.
>  I have to make sure that the PC is sending both devices the correct 
> amount of packets at the correct rate. (They both send the same amount 
> of packets, as they are synced)

If they are on the same bus, then all devices are automatically sending
iso packets on the same clock as generated from the designated iso cycle
master.

> - I need to make sure that data captured at the same time instant but 
> with two different devices is also 'presented' to the software as 
> occuring at the same time. This means that I need some reference to 
> absolute time that is the same for both ISO streams. I would rather not 
> solve this with multichannel ISO receive due to the nature of the 
> connection setup.

Hmm, I dunno what is in AMDTP to support this. If the devices are on the
same bus, then you might be able to use the SYT offset field of the iso
packet header (CIP) to sync the streams in userspace. This information
is (at least partially) conveyed in the "cycle" callback parameter of
the raw1394_iso_recv_handler().

> - When an overrun/underrun occurs, I have to flush the buffers (also the 
> 1394 buffers) because otherwise latency is introduced (and accumulated).
> - It should be possible to use buffer sizes of 8 or 16 packets. With 8 
> frames/packet (1 frame = 1 sample*nbchannels) and an interface running 
> at 48000kHz this corresponds to a buffer latency of 1.3ms to 2.6ms. This 
> is what the windows drivers achieve (we should be able to do better ;)).

no comment yet

> I've been thinking about this sync problem for some weeks now, but I 
> don't see a solution with the current API. How do I control the output rate?

The output rate is controlled by the iso data rate (S100, S200, or
S400), the packet size, and empty packets. This is all encapsulated with
libiec61883. 





