Message-ID: <3E1C92A6.90401@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: iso xmission and timing questions
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus> <3E1B7E93.1070006@keyww.com> <20030107210905.A20028@morpheus> <3E1C6993.80105@keyww.com> <20030108141145.A21202@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:06:07 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
> 
>>So, if I can keep up, it'll always do two calls then. If I tell it there 
>>are 4096 buffers say. I set it to 0. I call loop_iterate(), I do the 
>>above. That will be queued and xmit'ed immediately. We've freed the one 
>>I used up, it'll activate again. Or does that mean I will get exactly 
>>one activation _next_ time? Maybe this depends on how long I wait vs. 
>>how fast the DMA controller sucks the packet out and frees the context 
>>for that packet?
> 
> 
> Hmmm, I looked at the code again... Here is what will happen:
> 
> xmit_init(buf_packets = 4096, irq_interval = 2048)
> xmit_start(prebuffer = 0)
> 
> loop_iterate()
> 	--> your handler gets called 4096 times
> 	loop_iterate() sends these 4096 packets into the kernel
> 	kernel starts transmission as soon as first packet is queued
> 
> 	[ note that the kernel does not start queueing packets until
> 	your handler has been called all 4096 times... ]
> 
> loop_iterate()
> 	sleeps until at least 2048 packets have been transmitted
> 	--> your handler gets called at least 2048 times
> 	kernel queues the new packets
> 
> loop_iterate() continues on forever the same way...

Hmmm, wonder what happens when you go to buf_packets = 2 :)


>>Thus my comments before about just having a write() api. I think I
>>would use it in a "non-blocking" like manner. I'd just say
>>write(isocFD, *packet, sizeof(packet) and if it couldn't write it,
>>I'd get a E_TOO_MUCH back (or something like that).
> 
> 
> Yes, this is how it could be done. You'd call iso_xmit_write() to
> queue additional packets, until the buffer is full, at which point
> it would return EAGAIN...
> 
> I see how an API like this could work better for a non-streaming
> application... I could implement it in a simple way but it would have
> to copy the packet data once... I could make it zero-copy by locking
> down the pages but that starts to get complicated...

I do know its doable. We do it in QNX :). It's convoluted in that you 
assemble this big old packet structure. And then you dispatch it to the 
device. But it wraps up nicely as a sendOneIsoPacket(uint8_t *data, 
uint32_t count) api. And it sends pretty much _now_.

So how many copies total from the app programmers point of view? As it 
is now, I have to write my data into the data* of the callback, so 
there's one copy in the current. Would it be just the one, or would 
there actually be two copies?

> 
<snip, researching spec>
> 
> 
>>What happens with zero length packets? Does the recieving side see
>>them, or are they filtered out at some point?
> 
> 
> The receiver definitely sees zero-length packets. A "zero-length"
> packet still has an isochronous packet header, and is received just
> like a data-bearing packet.

Yuck. You'd think there'd be a way to filter this stuff out for 
performance reasons. Why waste time processing dataless callbacks?




-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




