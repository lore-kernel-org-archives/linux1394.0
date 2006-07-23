In-Reply-To: <44C3F3EB.3030203@s5r6.in-berlin.de>
References: <FF83FC15-2353-4161-AA6D-4D6C73089902@dasice.com>
	<44C3F3EB.3030203@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v752.2)
Message-Id: <356E5194-FDDF-4CB5-A261-73D6249C4BDB@dasice.com>
From: Dave <linux1394-devel@dasice.com>
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
Date: Sun, 23 Jul 2006 18:40:43 -0400
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan,

Danke sehr!
Your response was quick and highly informative.

> Reception and transmission on multiple channels should work AFAIK.  
> But I
> don't know which pitfalls exist.

I thought of this idea, and I found that it did not work.  When I try
to run my example sending code (based on sendiso.c), it works fine when
I have only one channel transmitting 4096 bytes at S800 (speedcode 3).

However, when I start a second process transmitting on a different  
channel
simultaneously, one of the processes randomly hangs.  I determined  
that the
hang point was inside raw1394_loop_iterate(), at the point where
the library does an fread('/dev/raw1394').

This indicates to me that there is most likely a problem with the  
hardware, and
your thoughts seem to confirm this fact.

The card is a PCI-X card, so it is in 64-bit mode.
Here is a link to the specifications:

http://www.indigita.com/products/pdf/QuikFire%20804%20Data%20Sheet.pdf

Come to think of it, I am wondering exactly what Indigita had to do  
to fit 4 TI interface chips
onto one PCI-X bus interface.  The card has 4 separate PHY chips and  
4 separate TI TSB82AA2 Link Layer
chips.

My guess is that they optimized this card for single channel (soft- 
RAID-type) applications.

Has anyone had any luck or experience with transmitting multiple 4096  
byte-length iso channels
with 1394b cards?

Dave







On Jul 23, 2006, at 6:10 PM, Stefan Richter wrote:

> Dave wrote:
> ...
>> No matter what I try, my code hangs at raw1394_loop_iterate() when I
>> set the packet
>> *len > 4096 in the xmit_handler of libraw1394.
> ...
>> I also tried using multiple ports transmitting simultaneously, but
>> the card seems to only be able
>> to handle one transmit channel at a time.  Is this a driver  
>> limitation?
>>
>> My understanding is that the S800 bus should be able to handle
>> packets as large as 8kB.  Why
>> is this not the case?  Is the limitation in hardware, PAGE_SIZE,
>> kernel drivers or libraw1394 itself?
>
> AFAIK it is a limitation in ohci1394's implementation. A packet
> including headers cannot be bigger than PAGE_SIZE. (I know this is the
> case for asynchronous transmission and reception, I believe it is also
> true for isochronous transmission and reception.)
>
> I don't know if there is any other bug concerning IT and IR at  
> S800. AT
> and AR at S800 work if the packets are small enough. Besides, physical
> asynchronous response is not affected by ohci1394's packet size
> limitation, but this won't help in your application if both nodes  
> run Linux.
>
> Reception and transmission on multiple channels should work AFAIK.  
> But I
> don't know which pitfalls exist.
>
> ...
>> The point of this raw1394 network is to connect a data stream from
>> one linux box to another linux box
>> with approximately 64MB/sec of throughput.  Is this even possible
>> with firewire implementations?
>
> You have to use multiple channels in order to stuff enough packets  
> into
> an isochronous cycle. Let's see if I can still do math at midnight:
>
> 64 MB/s == 8389 B/cycle (1cycle == 125us)
> Without ohci1394's restriction, you would already have to transmit  
> on 2
> channels. With 4096 bytes packet size restriction, you have to  
> transmit
> on 3 channels.
>
> S800 == 8*98.3 Mb/s == 98.3 MB/s == 12884 B/cycle
> minus 20% bandwidth set-aside for async transmissions: 10307 B/cycle
> minus cycle start packet and isochronous prefixes and gaps, but should
> still be enough for 64 MB/s
>
> Or send asynchronously if your application can tolerate that. Then  
> make
> sure that the PHYs work in 1394b Beta arbitration mode instead of
> gap-based 1394a arbitration. Beta should be the default with cable  
> PHYs
> of usual 1394b cards.
>
> Note that you may face additional bandwidth problems if your nodes are
> built upon 32bit PCI.
> -- 
> Stefan Richter
> -=====-=-==- -=== ==---
> http://arcgraph.de/sr/
>
> ---------------------------------------------------------------------- 
> ---
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to  
> share your
> opinions on IT & business topics through brief surveys -- and earn  
> cash
> http://www.techsay.com/default.php? 
> page=join.php&p=sourceforge&CID=DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




