Message-ID: <3EB19D25.8010408@gmx.de>
From: Matthias Wenzel <maZZoo@gmx.de>
MIME-Version: 1.0
Subject: Re: isochronous bandwith
References: <NDBBLGIKBJENLAMOLFHGGEGKBPAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGEGKBPAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 15:19:11 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Mark Knecht wrote:
> Hi,
>    One thing to watch would be max packet sizes. At S400 the 1394a spec
> limits you to 4096 byte packets 8000 times per second. That would work out
> to 262,144,00 bits/Second.

I intend to go beyond spec.

>    I think Mattias suggests he's willing to stray outside of the standard
> 1394 spec. If he did, and assuming his hardware will allow him to transfer
> larger packets, he could get pretty close transferring something like 6K
> packets.
> 
>    He's obviously never get all the way there since he must leave room for
> Cycle Start packets and a couple of gaps to allow the Cycle start to occur.
> Technically he probably does need to leave some room for Async packets, but
> not necessarily 20%. That's informative in the spec, not normative. (I
> believe)

You pretty much got my idea. I want to disable all async transfers, and 
get as much out of one single isoc channel as I can. Theoretically I 
would end up somewhere near
6250 (bytes/frame) - number_of_cy_start_packets.
This takes into account my assumtion that the cy_start_packets are 
generated from the chip and are not under SW-control.

Now the spec limits me to 4096 bytes/frame. magic number. I hope that 
number isn't coupled too close to the mem-page-size within the driver. 
Anyone knows the details about the DMA-to-FIFO mechanism and whether I 
could blow it up to 6250 ?


>    Other people I've talked to have played with this off and on over the
> years and run into hardware issues like FIFO depths and PCI misoperation,
> but in a limited configuration it can be made to operate sometimes.

Now I wonder whether those limitations directly come from the chipset, 
and each individual behaves different. FIFO depth shouldn't trouble too 
much when the DMA keeps working _while_ transferring one frame. Who knows.

Matthias





