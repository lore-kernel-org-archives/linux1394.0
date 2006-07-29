Message-ID: <44CB2E38.4010501@s5r6.in-berlin.de>
Date: Sat, 29 Jul 2006 11:45:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
References: <200607252341.k6PNfhIn016798@auster.physics.adelaide.edu.au>
	<CA698356-24B4-41D0-A3F5-4E3C94026D20@dasice.com>
In-Reply-To: <CA698356-24B4-41D0-A3F5-4E3C94026D20@dasice.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dave <linux1394-devel@dasice.com>
Cc: linux1394-devel@lists.sourceforge.net

Dave wrote:
[...]
> As to the idea of Asynchronous streams, I am intrigued with their use  
> if they are more reliable. Part of my reluctance to use them is the
> fact that the application that I am trying to get working is a
> multicasting application.  I want to multicast data over the IEEE1394
> bus to multiple computers simultaneously.

Note, there are two possibilities to broadcast asynchronously: async 
broadcast transactions and async streams.

1. Asynchronous broadcast transactions

These are very similar to normal transactions, except that they are sent 
to the "broadcast PHY ID" 63. Async request packets are handled by the 
transaction layer and AT DMA. The differences to other transactions are: 
The requests are received by all nodes. No ACKs and no reply packets are 
generated (buggy hardware excepted). The transactions are already 
complete once the request went out. There is no chance for error 
detection and retransmission. Of course only write requests make sense 
for broadcast transactions.

Broadcast transactions must be sent at a speed that is supported by all 
links and cable hops. Our drivers simply send those packets at S100, as 
you already have already noticed. I suppose we could optimize the code 
to send at the minimum speed supported by all nodes. At least I did not 
find any clause in the spec which demands S100. (PHY packets are always 
sent at S100, but although they are broadcast, they are not broadcast 
transactions.)

2. Asynchronous streams (new in IEEE 1394a-2000)

These are similar to isochronous streams. As such they are addressed to 
channels, not to nodes. Like iso streams, all nodes whose link layers 
listen to the respective channel receive those streams via IR DMA, no 
ACKs or responses are generated, and there is no error detection and 
retransmission.

But different to isochronous streams, asynchronous stream packets are 
sent using asynchronous bus arbitration (usually fair arbitration, 
theoretically also priority arbitration). No isochronous bandwidth needs 
to be allocated at the IRM. (But a channel should be allocated to avoid 
collision with isochronous talker.) For each channel, there is no 
restriction WRT number of packets per talker nor WRT number of talkers 
per channel. Asynchronous streams are sent via AT DMA instead of IT DMA.

> I really have 4 logical streams, each being 16 MB/s in width.  Thus,  
> isochronous seems to be a good solution.

Yes, since you have a bandwidth goal, isochronous streams are the 
natural solution.

> In order to use asynchronous packets, I really need to have broadcast
> mode working properly.  Is this a good application of the Asynchronous
> streaming support built-into libraw1394?

Iso would of course be better for quality of service. The only 
advantages of async broadcast transactions or async streams would be
  - No need to split your 64 MB/s stream over 4x 16MB/s due to restricted
    packet size. (Packet sizes are still limited but you don't have to
    spread them over multiple channels.)
  - On the sender side, might be a workaround WRT possible bugs in the
    IT code.
  - On the receiver side, async broadcast transactions (but not async
    streams) might be a workaround WRT possible bugs in the IR code.

Asynchronous broadcast transactions would come with possible 
disadvantages for your application:
  - A fixed address space that is agreed upon by all receivers is
    required. (This is no issue if you have full control over all
    asynchronous applications on the bus, including sbp2 or eth1394.)
  - The receiver has to copy each packet from the AR buffer. (I don't
    know though if we have a zero-copy mode implemented for iso streams.
    But at least AFAIU the driver maintains a ring buffer for iso
    reception and you can process---usually copy from---packets within
    the kernel's buffer by the libraw1394 userspace client.)

> Another related question - as far as I can tell by looking at the  
> kernel code, it does not appear that there is any way of changing  the
> speed code of asynchronous broadcasts.  The only function that  I could
> find (with my limited understanding) seemed to have a  logical
> statement that excludes broadcasts.  Indeed, when I do an  asynchronous
> broadcast (Node id = 63) I find that with verbose  logging turned on
> the kernel reports speed code = 0 for that packet.
> 
> Is this meaning that it actually is sending at 100 mbit/sec?
[...]

Definitely yes, but this can be fixed with a little extra speed 
calculation for asynchronous broadcast transactions in 
hpsb_send_packet(), and perhaps at additional places (i.e. where we 
build and subsequently correct the speed map).

I don't know exactly how asynchronous streams are handled. AFAICS the 
speed code is set by hpsb_send_packet() too, therefore it could be 
optimized like for async broadcast transactions.
-- 
Stefan Richter
-=====-=-==- -=== ===-=
http://arcgraph.de/sr/



