Message-ID: <42715A5E.1090002@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: memory mapped I/O / DMA for ISO streams
References: <42653884.8000706@joow.be>	 <1113942113.5016.86.camel@kino.dennedy.org>  <42714578.2010804@joow.be> <1114721577.14849.62.camel@kino.dennedy.org>
In-Reply-To: <1114721577.14849.62.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 28 14:50:21 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Lot's of questions...

Dan Dennedy wrote:

>On Thu, 2005-04-28 at 22:20 +0200, Pieter Palmers wrote:
>  
>
>>I assume that this is true for the packet rate, but the problem is that 
>>I need to control the 'frame rate' (one frame = 1 audio sample for each 
>>channel).
>>    
>>
>
>I hope Jody McIntyre can help out here because he has a FreeBob device
>and this is his primary area of interest in FireWire, and he is a
>Linux1394 developer. I still dont have a FreeBob device, but I can try
>to follow along even though I remain quite swamped supporting the video
>side of things.
>  
>
ok

>You can provide a non-callback based API over the top of libraw1394, but
>it will add latency because 1394 iso is inherently callback-oriented.
>Therefore, you'd just end up throwing a buffer between the push function
>and the libraw1394 callback. Is that what you are doing now? I believe
>you understand that iso data is driven by the iso cycle master, which
>causes the software stack to request a packet from its user on each
>cycle. However, as you suggest, the problem is more of a frame rate
>control problem, which is a libiec61883 AMDTP design flaw. Do you agree?
>  
>
I'm using a buffer between the libraw callback and the jackd read 
function. But I would think that this approach introduces extra latency.
I would think that it is better (wrt latency) to get a notification 
(e.g. by a poll() return) after a certain amount of packets (frames?) 
are ready in the kernel buffer. Those can then be decoded directly into 
the audio buffer. What I do at this moment is read the audio buffers, 
encode the audio frames into the AMDTP format ('events'), and put these 
events into a buffer. The transmit callback then reads this buffer.

>Regarding the irq interval parameter, I would have to review the details
>of the source to better understand the relationship of poll to irq
>interval. The poll reports if space is free in the kernel buffer. IRQ
>interval controls how often the DMA engine requests an interrupt while
>processing the buffer. Is this a problem; do you want to me to analyse
>this further?
>  
>

The documentation in raw1394.h is somewhat unclear:
e.g. what is a 'notification' and/or a 'wake-up' and why this function 
if the irq parameter only applies to the kernel space?

/**
 * raw1394_iso_recv_flush - flush all already received iso packets from 
kernel into user space
 * @handle: libraw1394 handle
 *
 * If you specified an irq_interval > 1 in
 * iso_recv_init, you won't be notified for every single iso packet, but
 * for groups of them. Now e.g. if irq_interval is 100, and you were just
 * notified about iso packets and after them only 20 more packets arrived,
 * no notification will be generated (20 < 100). In the case that you know
 * that there should be more packets at this moment, you can call this
 * function and all iso packets which are already received by the kernel
 * will be flushed out to user space.
 *
 * Returns: 0 on success or -1 on failure (sets errno)
 **/

and:
 * @irq_interval: maximum latency of wake-ups, in packets
 * (-1 if you don't care)

>Have you reviewed libiec61883 internals much? 
>  
>
somewhat, it seems nescessary in order to understand how to use it.

>Maybe you want to directly
>use libraw1394, and just borrow bits of logic from libiec61883 AMDTP to
>achieve what you need. Then, we can look at how to adopt your approach
>within libiec61883. Does that make sense?
>  
>
I would like to stay away from libraw1394 for now, so I'm thinking about 
adding an option to disable the frame rate control currently used by 
libiec61883.
I would add something like iec61883_amdtp_set_frames_per_callback 
(iec61883_amdtp_set_fixed_frames_per_callback?) to specify the number of 
frames each callback should request. A value of -1 would enable the 
built-in rate control, and would be the default init value.

It would then be the responsability of the application using libiec61883 
to make sure the right number of frames is sent.

>Do you still need to enhance the kernel to get the status of the buffer?
>
>  
>
There is an IOCTL available to inquire the buffer status. It's just a 
matter of adding a function to libraw1394. I added a function to find 
the amount of packets present in the kernel buffers. But at this point I 
don't need it anymore. So I'll wait for a while and see if it is usefull 
to submit a patch. (I hope this answers your question)

Pieter



