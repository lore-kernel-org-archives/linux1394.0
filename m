Message-ID: <3E1B7E93.1070006@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: iso xmission and timing questions
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan  7 17:28:08 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
>>What's not clear to me is how I actually drive the data. Do I just
>>call loop_iterate() 1 or more times?
> 
> 
> Yes, exactly. Once you call iso_xmit_start(), the transmitter will
> start draining the DMA buffer. Then you have to repeatedly call
> loop_iterate()... Internally loop_iterate() checks the buffer, and if
> there is any space to queue new packets, it will call your handler one
> or more times. (if there is no buffer space, then loop_iterate()
> will sleep until some space becomes available)

This is the part I'm still struggling with I guess. What if I want to 
write 256 bytes. I fire up ...start(). My handler won't ever get 
executed until I start calling loop_iterate(), right? So while it starts 
"draining" the DMA buffer, there's really nothing to drain yet. Then I 
do a loop_iterate(). I get a callback. I set the *len to 256, copy my 
bytes into *data, set some other flags. And then I'm done, right? Or 
will I potentially get other handler activations? What am I supposed to 
do in them? Why/when would it decide to do more handler activations?

> 
> Note that writing isochronous packets is not like writing to a file or
> socket, where you can just feed it as much data as you want at any
> time. 

I recognize that the rate is throttled. But isn't this then like blocked 
write() calls?

> The isochronous transmitter uses a fixed-size buffer, so there
> must be some way to throttle back the rate of transmission to exactly
> 8000 packets per second. loop_iterate() enforces this limit. (you
> might think of it as a policy of "don't call us, we'll call you" -
> loop_iterate() is the one responsible for deciding how many packets
> can be sent each time it is called)
> 
> 
>>Why do I have to do the poll() in there then?
> 
> 
> The only reason you might need to use poll() is if it would be
> undesirable for loop_iterate() to sleep. When poll() returns an event
> on the raw1394 file descriptor, it guarantees that the very next call
> to loop_iterate() will not sleep.

Ahh, OK, thank you. This definitely clarifies it for me. Thus in my 
first case, I'll need to do the poll() thing (basically, what 
multisend/satsend does), but in my other case, I won't because that is a 
single dedicated thread whose only roll in life is to periodically xmit 
a fixed amount of data.

> 
> (e.g. if you have other sources of I/O, or more than one raw1394
> handle, then you need to use poll() to avoid sleeping while the other
> file descriptors go unattended...)
> 
> 
>>Could I do this differently, but somehow tie it into an irq_interval
>>of 2?
> 
> 
> Do not rely on the irq_interval having any influence on the grouping
> of packets. It is merely a hint to the ieee1394 subsystem about how
> much latency you can tolerate. A call to loop_iterate() will *often*
> result in a number of calls to your handler that equals irq_interval,
> but it could just as easily be much more or much less.

OK, I'll go back to treating this as a "tuning" parameter, and probably 
mostly ignore it :)

>>The other problem is similiar, but it involves no buffering. I want
>>to xmit a fixed size of data on a fixed period. Can I just set the
>>irqhandler appropriately and then forever loop on loop_iterate()?
>>This one's just one channel.
> 
> 
> Yes, that will work... Just have the handler keep track of how much
> data has been sent, and keep calling loop_iterate() until all of it
> has been transmitted. 

Which will be forever, since its an infinite supply of data. So I 
shouldn't have to worry about how to "wrap it up".

> 
> You will have to be a little careful about the last few packets -
> don't call xmit_stop() immediately after queueing the last byte of
> data - this will result in the last few packets being cut
> off. Instead, once you reach the end of the data, continue sending a
> few packets (of zero length) to make sure the last data-bearing
> packets are flushed out of the buffer. (where "a few" packets means at
> least the number of packets in the buffer, i.e. buf_packets)


-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




