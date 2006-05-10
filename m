Message-ID: <44621282.3020202@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de> <4461B23E.90208@joow.be> <4461D122.3070001@s5r6.in-berlin.de>
In-Reply-To: <4461D122.3070001@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 10 09:20:03 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:

> Pieter Palmers wrote:
>
>> Stefan Richter wrote:
>>
>>> Pieter Palmers wrote:
>>>
>>>> ohci1394.c:
>>>
>>> ...
>>>
>>>>  - reorder the processing of interrupt events by the frequency at 
>>>> which they (can) occur,
>>>
>>>
>>> Be carefully with that. IMO error detection should stay first.
>>
>>
>> I have mixed feelings about this. The irq handler is one of the most 
>> CPU consuming parts of the ieee1394 stack, and I think it should be 
>> as optimal as possible. On the other hand it should of course also be 
>> functional in all cases.
>
>
> Yes, the IRQ handler has to be optimized for low CPU usage, and 
> especially the top half should be left as quick as possible.
>
> Keep in mind though that
>  - flags of special importance like error condition flags or the bus
>    reset flag may generally occur together with transmit or receive
>    event flags,

The thing is that I don't recall seeing any "cross-flag" influence in 
the interrupt handler, i.e. it looks as if it is independant of the 
processing order.

My reasoning is that all the interrupt handler does is schedule tasklets 
in several queues, it doesn't seem to be executing any direct 
communication with the hardware. And AFAIK you can't predict the exact 
schedule timing of tasklets in different lists, so basically reordering 
the event processing shouldn't be a problem: the irq handler dispatches 
the events to their respective tasklet lists and when this is done, the 
tasklets are executed.

Note that my formulation is deliberately carefull, because I must admit 
that I didn't check this very deeply. Moreover I don't have the source 
code available here to check my statements.

>  - if you change program behavior in a clever way and successfully
>    test it on chip A, B, C, and D, Murphy teaches us how it will work
>    on chip E.

The question is if we can change the behaviour in such a way that the 
hardware doesn't see any difference. If my statements above are true, 
there shouldn't be a problem.

>> I don't know if the if-no-events-left-then-return code should stay 
>> inbetween ISO and async interrupts.
>
>
> Questions of this kind should be answered by performance measurements 
> with different types of workload (i.e. mostly iso as well as mostly 
> async). As long as there are no measured results that prove otherwise, 
> let readability and simplicity be the rule.

> Also, smaller machine code is friendlier to CPU caches.

I'm trying to obtain detailed measurements for cpu usage, cache 
performance, branch prediction, and so on. But getting these 
measurements done isn't very easy. My main problem for the moment is 
that I don't seem to be able to obtain consistent & reproducable 
results. If anybody has suggestions... other than 'Use oprofile' or 
'RTFoprofileM'.

> I forgot to add one thing to my previous reply:
>
>>>> +    /* +     * ?? Asynchronous interrupt, very high-frequent when 
>>>> working with
>>>> +     * sbp2 devices. ??
>>>> +     */
>>>
>
> It's true that sbp2 causes many async transmit/receive events; however 
> as long as physical DMA is enabled (which is the default), these 
> events are basically only caused by sbp2's "ring doorbell" requests to 
> announce new commands and by the target's status write requests to 
> signal command completion. Transfers of data and even of the commands 
> themselves do not generate interrupts at all if physical DMA is enabled.

I don't have sbp2 devices, so I can't measure anything for them.

> But eth1394 does not use physical DMA, does it? (I am too lazy to look 
> for myself right now. :-)
>
> Many asynchronous transmit and receive events also occur during the 
> short period when nodemgr scans the bus. But there is no need to 
> specially optimize this case in ohci1394.

So basically there is no really high frequency behaviour for ASYNC 
interrupts, except for eth1394? That would mean that adding the bypass 
saves cpu.

Maybe the question can be simplified to:
if we put the iso flag tests before the other tests and add a bypass test,
1) would that affect hardware communication?
2) would it save cycles

for what it's worth, my opinion: 1) no, 2) yes. But what did you expect ;)

greets,

Pieter




