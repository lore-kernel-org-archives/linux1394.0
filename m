From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: iso xmission and timing questions
Message-ID: <20030108141145.A21202@morpheus>
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus> <3E1B7E93.1070006@keyww.com> <20030107210905.A20028@morpheus> <3E1C6993.80105@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E1C6993.80105@keyww.com>; from tgriggs@keyww.com on Wed, Jan 08, 2003 at 10:10:27AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 11:12:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> So, if I can keep up, it'll always do two calls then. If I tell it there 
> are 4096 buffers say. I set it to 0. I call loop_iterate(), I do the 
> above. That will be queued and xmit'ed immediately. We've freed the one 
> I used up, it'll activate again. Or does that mean I will get exactly 
> one activation _next_ time? Maybe this depends on how long I wait vs. 
> how fast the DMA controller sucks the packet out and frees the context 
> for that packet?

Hmmm, I looked at the code again... Here is what will happen:

xmit_init(buf_packets = 4096, irq_interval = 2048)
xmit_start(prebuffer = 0)

loop_iterate()
	--> your handler gets called 4096 times
	loop_iterate() sends these 4096 packets into the kernel
	kernel starts transmission as soon as first packet is queued

	[ note that the kernel does not start queueing packets until
	your handler has been called all 4096 times... ]

loop_iterate()
	sleeps until at least 2048 packets have been transmitted
	--> your handler gets called at least 2048 times
	kernel queues the new packets

loop_iterate() continues on forever the same way...

> Thus my comments before about just having a write() api. I think I
> would use it in a "non-blocking" like manner. I'd just say
> write(isocFD, *packet, sizeof(packet) and if it couldn't write it,
> I'd get a E_TOO_MUCH back (or something like that).

Yes, this is how it could be done. You'd call iso_xmit_write() to
queue additional packets, until the buffer is full, at which point
it would return EAGAIN...

I see how an API like this could work better for a non-streaming
application... I could implement it in a simple way but it would have
to copy the packet data once... I could make it zero-copy by locking
down the pages but that starts to get complicated...

> Isoc cycles that the fifo isn't full yet... the hardware guy says we
> just don't do anything with the bus. So in essence, we are xmiting
> on the isoc bus, but in an async fashion. I guess the sticking point
> is how do I imitate that period where we "just don't send anything".

I don't think this behavior is compliant with the spec. AFAIK if an
isochronous transmitter does not have any data to send, it must send a
zero-length packet. (I think the Linux iso reception code can handle
this case, however it will think you are dropping packets all the
time...)

I was expecting you to say "the 1394 component looks at the buffer and
sends however many bytes are available each cycle - which could be
anywhere from 0 to 512 or more"

> What happens with zero length packets? Does the recieving side see
> them, or are they filtered out at some point?

The receiver definitely sees zero-length packets. A "zero-length"
packet still has an isochronous packet header, and is received just
like a data-bearing packet.

Regards,
Dan



