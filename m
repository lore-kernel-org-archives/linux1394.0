Message-ID: <3E1DC362.60200@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: iso xmission and timing questions
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus> <3E1B7E93.1070006@keyww.com> <20030107210905.A20028@morpheus> <3E1C6993.80105@keyww.com> <20030108141145.A21202@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 10:47:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
<snip>
> 
>>Isoc cycles that the fifo isn't full yet... the hardware guy says we
>>just don't do anything with the bus. So in essence, we are xmiting
>>on the isoc bus, but in an async fashion. I guess the sticking point
>>is how do I imitate that period where we "just don't send anything".
> 
> 
> I don't think this behavior is compliant with the spec. AFAIK if an
> isochronous transmitter does not have any data to send, it must send a
> zero-length packet. (I think the Linux iso reception code can handle
> this case, however it will think you are dropping packets all the
> time...)
> 
> I was expecting you to say "the 1394 component looks at the buffer and
> sends however many bytes are available each cycle - which could be
> anywhere from 0 to 512 or more"

Zoikes! This made me go do a bit of learning and digging around. :) 
Which is a good thing. In the end, I have to conclude that this _is_ 
compliant behavior. The 1394 component chip referred to uses the 
TSB12LV32(I) chipset. A web search on this chip shows actually a number 
of devices that use this chip. The interface with the chip is pretty 
simple. You have a DataMove port you write data to, and you drive a 
single line (DM_READY) whenever you want to xmit. The link layer when it 
recieves the edge, just slops the data on the next iso cycle. There are 
other registers where the bandwidth has been allocated. Looking at the 
high level diagram found on page 3 of the OHCI spec, I guess this seems 
fine to me. You configure the IT parameters. When you want to write 
data, you DMA it through the FIFO. I'm kind of naive about how the DMA 
process actually works... don't you just point the DMA controller at 
memory and tell it to go, and goes until some stop condition? In this 
case it looks like the stop condition is controlled by the DMAContext 
registers. So an asynchronous submittal to the iso linklayer is just a 
matter of having done some presetup (bandwidth, mode, etc), and then 
just sending the data to the FIFO via DMA. I'm gonna go read in more 
detail the ISO xmit chapter in the OHCI spec, but it seems like this 
sort of process is not outside of the spec. One way of thinking about it 
maybe is, imagine you wanted to do streaming, but you did lots of 
streams. IOW, start one stream, stream it, stop, do another. Now just 
make your streams shorter and shorter in length, and your frequency 
higher and higher, and you end up with async transmit on the isoc channels.

>>What happens with zero length packets? Does the recieving side see
>>them, or are they filtered out at some point?
> 
> 
> The receiver definitely sees zero-length packets. A "zero-length"
> packet still has an isochronous packet header, and is received just
> like a data-bearing packet.

Ken and I were looking at some sample code for iso xmit/recv duty cycles 
in that "other OS", we noticed that rather than write 0 len packets and 
wade through them..., they use tag matching (sec 10.3.3 of the OHCI 
spec). IOW, to effectively "skip a beat", they enable tag matching on 
the reader, and then whenever they want to "skip" on the writer, they 
just set the tag to a filtered mode for that packet.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




