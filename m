Message-ID: <48F8BE6A.9010805@joow.be>
Date: Fri, 17 Oct 2008 18:33:46 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78: Port	FFADO
	to	the new firewire stack]
References: <20081017084916.GK13328@ltw.loris.tv> <48F854B7.9090809@joow.be>	
	<48F87FD1.8020907@s5r6.in-berlin.de> <48F8A597.1090105@joow.be>
	<1224259809.1465.9.camel@dcm.evryx.com>
In-Reply-To: <1224259809.1465.9.camel@dcm.evryx.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Fri, 2008-10-17 at 16:47 +0200, Pieter Palmers wrote:
> 
>> What we require is that the hardware and the stack notifies us once a 
>> specific amount of payload has been received, not when a specific amount 
>> of packets have been received. Currently we can only specify the number 
>> of packets between wakeups, and that is not good enough since the amount 
>> of payload can vary between packets.
>>
> 
> Juju's API allows you to specify the number of bytes between interrupts.
> It sounds like you should probably be coding against Juju directly
> instead of using libraw1394.  This will enable you to do a lot of the
> things you need, and more efficiently too.
That was what I was expecting indeed.

Can I instruct juju to generate an interrupt on a specific packet? This 
would be good to facilitate sync.

> 
>> The most interesting receive model would be one where we can specify the 
>> amount of payload that triggers an interrupt/wakeup. Suppose we have a 
>> frame rate of 48000frames/sec. This means that on average there are 6 
>> frames per packet. However the spec uses 8 frames per packet and now and 
>> then inserts (1 out of 4) empty packets to match the rate. If the audio 
>> system uses a buffer size of e.g. 64 frames, we want to be woken as soon 
>> as there are 64 frames of payload in the buffer. This can be anywhere 
>> between 8 and 11 packets. It should then be possible to process exactly 
>> 64 frames of payload (which will be an integer number of packets), and 
>> leave the remaining packets for the next wakeup.
>>
> 
> It sounds all your packets are either 0 bytes or N bytes.  Do you ever
> have packets that are smaller than N but larger than 0?  In other words,
> are the packet sizes variable in length?
In reality I haven't seen a device that sends variable length packets, 
but according to the spec that is a valid mode. Instead of 'blocking 
mode' (= sending fixed-length packets + zero-packets) there is also 
'non-blocking mode' where the packets are variable length (with max 
length = length in blocking mode)

> 
> Also, for the 0 length packets, is it actually sent as an ISO packet of
> length zero, or does it just appear as a skipped cycle with no ISO
> packet?
It is sent with a valid ISO packet that contains two quadlets of 
payload. These quadlets are the IEC61883 header.

> 
>> What I would like to implement for FFADO is the simple 2-buffer DMA
>> model:
>>
>> The audio system uses 64 frames per 'period'. We allocate 2 periods 
>> worth of buffering on the receive side, and two on the transmit side. 
>> The transmit buffers are prefilled with zeros. We initiate streaming, 
>> both receive and transmit. The transmit buffer gets emptied by the OHCI 
>> card, the receive buffer gets filled. Once 64 frames of payload have 
>> been received, the stack wakes us. We process the frames and write the 
>> result to the transmit buffer. The write also updates the DMA program of 
>> the controller to add the new packets. We wait for the next 64 frames.
>>
> 
> Yes, I think that can work with Juju.
That would be great.

Greets,

Pieter



