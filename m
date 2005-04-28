Subject: Re: memory mapped I/O / DMA for ISO streams
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42714578.2010804@joow.be>
References: <42653884.8000706@joow.be>
	 <1113942113.5016.86.camel@kino.dennedy.org>  <42714578.2010804@joow.be>
Message-Id: <1114721577.14849.62.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 28 13:59:43 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2005-04-28 at 22:20 +0200, Pieter Palmers wrote:
> I assume that this is true for the packet rate, but the problem is that 
> I need to control the 'frame rate' (one frame = 1 audio sample for each 
> channel).

I hope Jody McIntyre can help out here because he has a FreeBob device
and this is his primary area of interest in FireWire, and he is a
Linux1394 developer. I still dont have a FreeBob device, but I can try
to follow along even though I remain quite swamped supporting the video
side of things.

You can provide a non-callback based API over the top of libraw1394, but
it will add latency because 1394 iso is inherently callback-oriented.
Therefore, you'd just end up throwing a buffer between the push function
and the libraw1394 callback. Is that what you are doing now? I believe
you understand that iso data is driven by the iso cycle master, which
causes the software stack to request a packet from its user on each
cycle. However, as you suggest, the problem is more of a frame rate
control problem, which is a libiec61883 AMDTP design flaw. Do you agree?

Regarding the irq interval parameter, I would have to review the details
of the source to better understand the relationship of poll to irq
interval. The poll reports if space is free in the kernel buffer. IRQ
interval controls how often the DMA engine requests an interrupt while
processing the buffer. Is this a problem; do you want to me to analyse
this further?

Have you reviewed libiec61883 internals much? Maybe you want to directly
use libraw1394, and just borrow bits of logic from libiec61883 AMDTP to
achieve what you need. Then, we can look at how to adopt your approach
within libiec61883. Does that make sense?
Do you still need to enhance the kernel to get the status of the buffer?





