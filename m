From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311175345.B6441@morpheus>
References: <1047418641.10181.327.camel@insanity.tek.net> <NDBBLGIKBJENLAMOLFHGKEOFBKAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGKEOFBKAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Tue, Mar 11, 2003 at 02:25:00PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 14:55:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

> > During a cycle, a number of packets may be transmitted over the
> > bus.  What are the limits on the number and sizes of packets that
> > may be transmitted?

>From rawiso's point of view, each isochronous context (i.e. one
raw1394 handle) can send one packet per cycle. There can be more than
one context operating on the same bus, as long as they don't all try
to send on the same channel. 

There are 64 different channels. It's unlikely that they would all be
in use at the same time however. The OHCI card has a fixed number of
DMA contexts for transmission and reception (my cards have 8
transmission and 8 reception contexts).

There is an aggregate isochronous bandwidth limit for the entire bus
(IIRC it's around 80% of the nominal bus capacity of 400
megabits/sec). A 1394-compliant device that wants to transmit is
supposed to reserve a piece of this bandwidth by communicating with
the IRM. (raw1394 does NOT do this at the moment, but it's planned).

An isochronous packet can contain any amount of data, from zero bytes
up to a maximum size that depends on the transmission speed (~500
bytes at 100 megabits, ~1000 bytes at 200, and ~2000 bytes at
400). There is a difference between sending a zero-byte packet and not
sending anything at all.

> Also, I'm confused as to when the interrupt occurs from the card.  You
> said before that I could get an interrupt (or a callback I think; I
> assume the callback originates from the interrupt handler) when there is
> space in the transmit buffer for a lower bound X packets.  Is the
> interrupt based on the card's clock?  Ie, is it at all possible to get a
> periodic interrupt for sending packets?

The interrupt is not based on time. It is based on number of packets
transmitted. 

When you queue a packet to the OHCI card for transmission, you can set
a flag that says "send an interrupt immediately after this packet is
transmitted." rawiso sets this flag at intervals of 'irq_interval'
packets. So if irq_interval is 1, then every single packet will
trigger an interrupt as soon as the card transmits it. 

In applications that don't have strict latency requirements, it is
better to make irq_interval greater than one so that interrupts don't
come in so often. This puts less of a load on the CPU because you
don't wake up and transition to user space as often.

Keep in mind that the kernel interrupt handler isn't guaranteed to run
within any specific time period after the OHCI card asserts its
interrupt. Usually the kernel will react to the interrupt in less than
1 millisecond, but under some conditions it can be delayed, even for
up to 1 second or longer (if some badly-behaved driver leaves
interrupts disabled for that long).

The rawiso transmission and reception callbacks are triggered by the
OHCI kernel interrupt handler. The interrupt handler wakes up the
rawiso application by returning POLLIN on poll() or select(). libraw
then calls an ioctl() to read the current status of the DMA buffer
(how much space there is), and then it calls your packet
handler. After calling your packet handler, libraw makes one more
ioctl() to queue the new packets for transmission (or de-queue
received packets).

The kernel interrupt handler and packet handler are not synchronous
with the hardware interrupt. They will be executed some time after the
hardware interrupt comes in; usually very quickly (< 1 ms), but there
is no actual limit on the latency. (this is another way of saying
"Linux is not a real-time OS").

Regards,
Dan



