Message-ID: <4461D122.3070001@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de> <4461B23E.90208@joow.be>
In-Reply-To: <4461B23E.90208@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 10 04:43:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Stefan Richter wrote:
>> Pieter Palmers wrote:
>>> ohci1394.c:
>> ...
>>>  - reorder the processing of interrupt events by the frequency at 
>>> which they (can) occur,
>>
>> Be carefully with that. IMO error detection should stay first.
> 
> I have mixed feelings about this. The irq handler is one of the most CPU 
> consuming parts of the ieee1394 stack, and I think it should be as 
> optimal as possible. On the other hand it should of course also be 
> functional in all cases.

Yes, the IRQ handler has to be optimized for low CPU usage, and 
especially the top half should be left as quick as possible.

Keep in mind though that
  - flags of special importance like error condition flags or the bus
    reset flag may generally occur together with transmit or receive
    event flags,
  - if you change program behavior in a clever way and successfully
    test it on chip A, B, C, and D, Murphy teaches us how it will work
    on chip E.

> What about adding unlikely() to the error condition checks? Might result 
> in almost the same performance.
> A branch prediction miss on an error condition is not a problem anyway.
> 
> or something like:
> if (unlikely(event & ~(errFlag1 | errFlag2 | ...))) {
>    if(event & ~(errFlag1)) {
>       ...
>    }
>    if(event & ~(errFlag2)) {
>       ...
>    }
>    ...
> }
> if(event & ~(isoTxFlag)){
> ...
> and so on.
> 
> This keeps the error checking first but at a cost of only one 'if' with 
> assisted branch prediction. I think this isn't a big performance 
> penalty.

Yes; everything which logically has to be checked first but rarely 
happens could go into such a single if (unlikely(...)) block.

> I don't know if the if-no-events-left-then-return code should 
> stay inbetween ISO and async interrupts.

Questions of this kind should be answered by performance measurements 
with different types of workload (i.e. mostly iso as well as mostly 
async). As long as there are no measured results that prove otherwise, 
let readability and simplicity be the rule.

Also, smaller machine code is friendlier to CPU caches.

I forgot to add one thing to my previous reply:

>>> +	/* 
>>> +	 * ?? Asynchronous interrupt, very high-frequent when working with
>>> +	 * sbp2 devices. ??
>>> +	 */

It's true that sbp2 causes many async transmit/receive events; however 
as long as physical DMA is enabled (which is the default), these events 
are basically only caused by sbp2's "ring doorbell" requests to announce 
new commands and by the target's status write requests to signal command 
completion. Transfers of data and even of the commands themselves do not 
generate interrupts at all if physical DMA is enabled.

But eth1394 does not use physical DMA, does it? (I am too lazy to look 
for myself right now. :-)

Many asynchronous transmit and receive events also occur during the 
short period when nodemgr scans the bus. But there is no need to 
specially optimize this case in ohci1394.
-- 
Stefan Richter
-=====-=-==- -=-= -=-=-
http://arcgraph.de/sr/



