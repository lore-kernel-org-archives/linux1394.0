Message-ID: <403EF301.5020209@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: Isochronous Questions
References: <403E89E9.7060801@key.net> <30595.1077865559@www34.gmx.net>
In-Reply-To: <30595.1077865559@www34.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 23:46:02 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thank you Alex for the excellent responses.

Alexander Neundorf wrote:
>  > We do some large chunk of byte data transfers with the isochronous bus. 
>  > We've been noticing that the node topology between send and receive 
>  > nodes can sometimes cause the receive node to not get all of the data. 
>  > My assumption at this point, is that we're getting what we deserve for 
>  > using the isoch xfer, namely it's gauranteed timing, but not gauranteed 
>  > delivery. I want to verify a couple of my assumptions about this though.
>  > 
>  > 1) The droppedPackets argument in an iso receive callback DOES NOT 
>  > account for packets that the bus may have dropped, it only refers to 
>  > packets which were recieved and your application was too slow to 
> respond 
>  > too. Is this correct?
>  
> I'd say you can't rely on the dropped packets argument. I had a closer look
> but
> I forgot the exact result. It isn't a 100% solution.

I'm slow and want to clarify what I think you're saying here... are you 
saying the "dropped packets" argument is not reliable for anything? Or 
just that it is only what I'm saying it is above, and thus can't be 
relied on to tell you whether you got all packets. My assumption is that 
dropped packets does not indicate packets that were dropped on the bus, 
but does indicate packets that were recieved from the bus but that your 
application was to slow to get too.
>  
>  > 2) If one has multiple nodes recieving the data, just because data 
>  > appears lost on one node, the other node may have received it all. We 
>  > note that our firewire bus analyzer will see all of the data, though 
> our 
>  > Linux box (if its in the right topology) will not. That would explain 
>  > it. Is this a fair assumption?
>  
> Yes. So the linux box doesn't get all the packets.
>  
>  > 3) If the sender is sending every cycle, one way to verify the data and 
>  > that packets were not dropped, is once it starts coming, to make sure 
>  > that the cycle counter does not skip. Is this correct?
>  
> Are yu sure it transmits every single cycle ? There are several devices
> which
> have gaps from time to time.

I am, at least as far as I trust our hardware engineers. We build the 
device :)
>  
> Is the linux box a "normal" desktop box ? Which iso receive mode do you use
> ?
> DMA_FILL_BUFFER or DMA_PACKET_PER_BUFFER ? How many buffers ?
> What's the irq interval ?

It is a "normal" box. We're using DMA_DEFAULT. We've played with a 
variety of buffer/interval settings, seem to be fine with 1000/100.

> Usually the iso receiving works very reliable, except with some strange
> hardware like e.g. some notebooks.

I've had no problems with it either, especially in simulations from 
desktop box to desktop box. But those have had at best 3 nodes xmitting 
on one or two channels. We've got 5 nodes with up to 4 channels being 
used concurrently at times. And we'll be getting up to 7 nodes with 6 
channels flying all over the place. So I'm thinking this is a bit beyond 
the normal configuration. :)

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




