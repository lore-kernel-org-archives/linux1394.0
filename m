Message-ID: <3E1C6993.80105@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: iso xmission and timing questions
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus> <3E1B7E93.1070006@keyww.com> <20030107210905.A20028@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 10:11:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
> 
>>This is the part I'm still struggling with I guess. What if I want to 
>>write 256 bytes. I fire up ...start(). My handler won't ever get 
>>executed until I start calling loop_iterate(), right?
> 
> 
> Correct.
> 
> 
>>So while it starts "draining" the DMA buffer, there's really nothing
>>to drain yet.
> 
> 
> Well, my first explanation was a bit simplified :). What actually
> happens is that a few packes are queued up before DMA starts. This is
> controlled by the third argument to iso_xmit_start()
> (prebuffer_packets). The first call to loop_iterate() will queue this
> many packets before actually starting the transmitter... 
> 
> If you pass -1 for prebuffer_packets, the default is to queue up the
> entire buffer (buf_packets) before starting transmission. If you pass
> 0 for prebuffer_packets, transmission will start immediately after you
> queue the first packet.

Aha, I want 0 for the stuff I'm doing then definitely. More on why in a bit.


>>Then I do a loop_iterate(). I get a callback. I set the *len to 256,
>>copy my bytes into *data, set some other flags. And then I'm done,
>>right? Or will I potentially get other handler activations? What am
>>I supposed to do in them? Why/when would it decide to do more
>>handler activations?
> 
> 
> You will continue getting handler activations as packets are
> transmitted, which frees up buffer space... To stop transmission, you
> can call iso_stop(), which will stop DMA immediately. (however you
> must be careful to ensure that the buffer is actually flushed, hence
> my suggestion of writing zero-byte packets)... If this proves to be a
> common problem, I could add another API, say "iso_stop_sync()" , that
> flushes the buffer before returning...

So, if I can keep up, it'll always do two calls then. If I tell it there 
are 4096 buffers say. I set it to 0. I call loop_iterate(), I do the 
above. That will be queued and xmit'ed immediately. We've freed the one 
I used up, it'll activate again. Or does that mean I will get exactly 
one activation _next_ time? Maybe this depends on how long I wait vs. 
how fast the DMA controller sucks the packet out and frees the context 
for that packet?

> 
> 
>>I recognize that the rate is throttled. But isn't this then like
>>blocked write() calls?
> 
> 
> Yes, your understanding is correct. I see what you are getting at. You
> are wondering why I don't just offer a blocking API that writes an
> arbitrary amount of data...

Actually, no, not quite. I'll save for later.

> 
> Well, I *could* do this. (in fact the old isochronous API worked this
> way). But I'm not sure it would be a good idea...

I might also point out that the QNX firewire driver did iso-xmission 
this way (though iso-recieve was call back/polled as it is in Linux). 
Now you've got me curious what the Windoze APIs are like. :)

> 
> I do not want to mislead isochronous application developers into
> believing that the isochronous API is just another form of read() and
> write(). Isochrony is a fundamentally different mode of operation, so
> I really want to put developers in the right frame of mind. A blocking
> write() API would sweep important issues like packetization,
> concurrency, and buffer underflow under the carpet. I'd rather force
> developers to deal with these things explicitly...
> 
> The majority of 1394 applications I am aware of work best in a
> "streaming" manner. e.g. it doesn't make sense to write DV or MPEG-2
> data with a blocking API, since you have to track the cycle counter
> for packetization, and also you really want transmission to be
> concurrent with the source you are reading data from.
> 
> If you are just trying to send a fixed amount of bulk data, then yes,
> a blocking write() API would be simpler. I am just not sure that
> enough applications would benefit from this to justify implementing
> it... (it may turn out that the uncompressed digital camera protocol
> requires something like this, so I'd probably implement it in that
> case).

The promised more. The various 1394 docs talk about two xmission modes, 
async and isoc. For me, I have been trying to create this mental analogy 
to other xmission protocols. The one that keeps coming to mind is TCP vs 
UDP. Async like TCP is an insured delivery but at an unknown rate. Isoc 
like UDP is not insured delivery. UDP isn't even insured rate, but Isoc 
is. Either way though, I tend to think of them as "fire and forget" 
xmission modes. Furthermore, I want to be as "real time" as possible 
with the isoc mode. Thus my comments before about just having a write() 
api. I think I would use it in a "non-blocking" like manner. I'd just 
say write(isocFD, *packet, sizeof(packet) and if it couldn't write it, 
I'd get a E_TOO_MUCH back (or something like that). I'm not saying this 
is the way it should be. But rather just trying to share what my mind 
seems to have worked up, and what is probably causing me so much trouble 
with groking how to use what is probably more correct.

My frustration with it may actually come from being too familiar with a 
certain in house device that I'm trying to simulate in software. Said 
device is an embedded device which uses a 1394 link layer chip. 
Basically the device creates data at a continuous but non-regular rate. 
It has its own arbitrary cycle rate, we'll say once very 300 usecs for 
example. The device keeps a fifo of accumulated data, any time the fifo 
size passes 256, it will clock those 256 bytes on the next available 
isoc cycle. Isoc cycles that the fifo isn't full yet... the hardware guy 
says we just don't do anything with the bus. So in essence, we are 
xmiting on the isoc bus, but in an async fashion. I guess the sticking 
point is how do I imitate that period where we "just don't send 
anything". Do I send 0 len packets? What happens with zero length 
packets? Does the recieving side see them, or are they filtered out at 
some point?

> 
> I definitely see the need for a version of iso_stop() that flushes the
> buffer, so I would do that anyway...
> 
> 
>>... Which will be forever, since its an infinite supply of data. So
>>I shouldn't have to worry about how to "wrap it up".
> 
> 
> Right, OK that simplifies things :)


-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




