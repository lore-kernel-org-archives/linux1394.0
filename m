Message-ID: <3EC273F3.1010806@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: cycle times don't match
References: <3EBFF041.7070701@keyww.com> <20030512223951.A7420@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 14 09:52:08 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>
Cc: Russel Hill <rhill@keyww.com>

Dan Maas wrote:
> Hi Travis -
> 

Dan, thanks for the (as usual) very helpful reply. I want to clarify a 
couple of things to make sure I've got this all right.

> The simple answer is to use a smaller transmission buffer.
> 
> There are actually two issues here - the first is the latency of the
> transmission buffer, the second is the latency of the receiver.
> 
>  > But its cycle times will be nowhere near the other (in fact they
>  > seem to consistently be ~4000 off). When the other run resumes, it
>  > will pick up where it was before the other run started.
> 
> What you are seeing is the latency of the transmission buffer. The
> transmission buffer should remain almost full at all times, if your
> program is operating correctly. If it wasn't full, that would mean
> your program is lagging behind and getting close to underflow. To put
> it another way, the natural state of the transmission buffer is to be
> within one irq_interval's worth of packets of being completely full.
> 
> The reason you are seeing a 4000-cycle discrepancy between the sender
> and the receiver is that 4000 or so packets are back-logged in the
> transmission queue, waiting to be transmitted.
> 
> If you send the current cycle time along with each packet, you should
> see that the cycle times do match - it's just that the sender operates
> one buffer-length ahead of the receiver.

What do you mean by this? How would one actually do that? I get the 
"write the cycle into the data*", but what does on do to actually 
"...see that the cycle times do match..." When you say that its "one 
buffer-length ahead", buffer-length is the value used in the xmit_init 
api, correct?

> 
> If 4000 cycles is too much latency for you, then you should use a
> smaller buffer on the transmitter. (the size of the receiver's buffer
> does not matter, although keep in mind the below-mentioned caveat
> about multi-channel mode, which limits the minimum latency of the
> receiver to 4096 bytes worth of packets).
> 
> So, the simple answer is to use a smaller transmission buffer. This
> does increase the risk of underflow, but that's a trade-off you have
> to make.

I've played with this, I'm down to 100. It's running fine. And I may go 
even lower. The profiling code shows that the delay between the two is 
indeed reduced. What I'm not so sure I understand is the determinism of 
the whole thing. The latency I don't care about, as long as it can be 
modeled accurately. See below.

> 
>  > Looking at the captured feedback, I can see a run of ever increasing
>  > cycle times for the one type of callback, and then a run of the
>  > other will occur.
> 
> Yes, that is to be expected with the packet batching. (both
> transmission and reception are proceeding simultaneously, but the
> rawiso driver delivers packets to your program in batches).
> 
> In most cases, setting irq_interval to 1 will effectively disable
> packet batching. However, I'm guessing that you are using
> multi-channel reception. There is a special limitation of the OHCI
> chipset that prevents rawiso from receiving packets one-by-one in
> multi-channel mode. The minimum batch size is 4096 bytes (one page) of
> packet data. There needs to be at least this much data in the
> reception buffer in order to get rawiso's attention. We could lower
> this limit somewhat by breaking pages into several DMA blocks, but
> unfortunately there is no way to absolutely guarantee instantaneous
> packet reception in multi-channel mode on any OHCI card.

So given, that I'm running 1 on both sender and reciever, I should have 
packet batching disabled for sending, but as you guess, since I'm using 
multi-recieve for the reciever, there's going to be some lower limit to 
not batching. Is that 4096 bytes just packet data, or does it include 
all the bytes needed to describe the packets? IOW, my recieve packets 
are currently 256 bytes (64 quads) of data. So, I'm curious how I 
compute that minimum batch value: 4096 / 256 or  4096 / (256 + some 
overhead)?

My impression was that I wouldn't have to worry about this latency 
stuff, within reason. Basically, that I could do the "real time" via the 
intrinsic nature of the isoch bus. Basically, I have data coming in on 
the reciever side. I'm not worried if its not totally deterministic in 
how fast it gets it or processes the data and produces the decisions. 
The result of the "decisions" made about the incoming data stream goes 
out on the data stream. The only thing I want to gaurantee is that there 
is a hard and fast delay between the time the data was really recieved 
and really sent. My thought was this: We run at half 1394 resolution 
(4K). So I create a circular send buffer which is 4K x len. Whenever I 
recieve data, regardless of the wall time I'm processing it at, I know 
the cycle time the data correlated with via the callback. I should be 
able to process and produce the output. The output is placed into the 
send buffer indexed by the recieved cycle time / 2 + some delay. The 
sender callbacks then simply, grab that data out of the send buffer at 
the send callback's cycle time / 2 (it only does this when the cycle 
time is odd, otherwise it sends a 0 length packet with a different tag). 
The big assumption there is that the cycle times being driven from the 
two processing threads can indeed be correlated. The lowest expected 
delay is probably around 200 1394 clocks. Have I done it wrong? Made bad 
assumptions?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




