From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: cycle times don't match
Message-ID: <20030517195814.A5250@morpheus>
References: <3EBFF041.7070701@keyww.com> <20030512223951.A7420@morpheus> <3EC273F3.1010806@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3EC273F3.1010806@keyww.com>; from tgriggs@keyww.com on Wed, May 14, 2003 at 09:50:59AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 17 16:59:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>, Russel Hill <rhill@keyww.com>

* Travis Griggs (tgriggs@keyww.com) wrote:
> > If you send the current cycle time along with each packet, you should
> > see that the cycle times do match - it's just that the sender operates
> > one buffer-length ahead of the receiver.
> 
> What do you mean by this? How would one actually do that? I get the 
> "write the cycle into the data*", but what does on do to actually 
> "...see that the cycle times do match..." 

This is just an experiment you could do if you wanted to assure
yourself that you can trust the cycle numbers - you could write a
little test program that sends the cycle number as the contents of a
packet. Then you could write a receive handler that checks this
against the cycle number passed as a parameter. You should see that
both values agree - you can trust that the cycle numbers passed to
your handlers will always be correct. (unless the value is -1, which
will happen for the first few cycles on the transmitter if you don't
specify a starting cycle).

I've done this experiment myself, and it has always worked for me.

> When you say that its "one buffer-length ahead", buffer-length is
> the value used in the xmit_init api, correct?

Yes.

> I've played with this, I'm down to 100. It's running fine. And I may go 
> even lower. The profiling code shows that the delay between the two is 
> indeed reduced. What I'm not so sure I understand is the determinism of 
> the whole thing. The latency I don't care about, as long as it can be 
> modeled accurately. See below.

Yes. There is one more source of latency I didn't mention last time -
there is a very small amount of latency in the OHCI hardware itself
(specifically the transmit FIFO). It should be no more than 2-3
cycles. This is the absolute lowest latency you can get with the OHCI
chipset. Software factors such as interrupt delivery latency, the 4096
byte thing, and packet batching will add on top of this.

Since Linux is not a real-time OS you can't absolutely positively
guarantee that the latency will never exceed a certain number of
cycles. (The standard Linux kernel does not offer any way to deliver
interrupts with guaranteed latency). Howerver, as you increase the
size of the buffer, the chance of missing the deadline (buffer
under/over-flow) becomes smaller, in a roughly exponential
way. e.g. you may see an underflow 1% of the time with a
10-packet buffer, and 0.0001% of the time with a 100-packet buffer.

With a large enough buffer, you should almost never see a missed
deadline. But there is no absolute guarantee - e.g. if you are working
on medical equipment, where a missed deadline could mean the patient
dies, then you shouldn't be using Linux. But for most applications the
chance of missing a deadline can be made sufficiently small that it
does not pose a problem. Fortunately raw1394 provides a way to detect
buffer underflows (via the flag passed to your packet handlers), so
you can take whatever measures are necessary to get the system going
again if that ever happens.

> So given, that I'm running 1 on both sender and reciever, I should have 
> packet batching disabled for sending, but as you guess, since I'm using 
> multi-recieve for the reciever, there's going to be some lower limit to 
> not batching.

Yes, the 4096 byte "trigger level" is going to be the limiting factor
in reducing your latency. If that causes a problem for you, we could
add some code that would reduce the level to 2048, or 1024, etc... The
absolute lower limit is the 2 or 3 cycles of latency in the OHCI
hardware transmit FIFO.

> Is that 4096 bytes just packet data, or does it include 
> all the bytes needed to describe the packets?

That includes packet data, plus 8 bytes per packet in overhead. There
is an additional wrinkle - packet payloads are aligned to 4 bytes by
the OHCI hardware. So, if the payload size is not a multiple of 4,
more overhead bytes will be added to pad the size out to the next
highest multiple of 4... e.g. with a payload of 2 bytes, the buffer
size occupied will be 2 (payload) + 8 (overhead) + 2 (padding).

> The big assumption there is that the cycle times being driven from
> the two processing threads can indeed be correlated. The lowest
> expected delay is probably around 200 1394 clocks.

That all sounds good. Is all this activity occurring on the same bus?
The only problem I can forsee is that if you are receiving on one bus
and transmitting on a different bus, and the buses have different
cycle masters, then the sender and receiver would gradually drift out
of sync due to the slight difference in frequency between the two
buses. (no two oscillators are guaranteed to operate at *exactly*
8KHz). But as long as the sender and receiver are operating at the
same frequency, there should be no problem. 200 bus cycles is 25ms max
latency, which should be achieveable on a standard Linux kernel, as
long as the system isn't doing a whole lot of other work in addition
to handling the 1394 packets.

Regards,
Dan



