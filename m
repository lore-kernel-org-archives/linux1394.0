Message-ID: <4461B23E.90208@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de>
In-Reply-To: <44611189.6060709@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 10 02:31:03 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:

> Pieter Palmers wrote:
>
>> ohci1394.c:
>
> ...
>
>>  - reorder the processing of interrupt events by the frequency at 
>> which they (can) occur,
>
>
> Be carefully with that. IMO error detection should stay first.

I have mixed feelings about this. The irq handler is one of the most CPU 
consuming parts of the ieee1394 stack, and I think it should be as 
optimal as possible. On the other hand it should of course also be 
functional in all cases.

What about adding unlikely() to the error condition checks? Might result 
in almost the same performance.
A branch prediction miss on an error condition is not a problem anyway.

or something like:
if (unlikely(event & ~(errFlag1 | errFlag2 | ...))) {
    if(event & ~(errFlag1)) {
       ...
    }
    if(event & ~(errFlag2)) {
       ...
    }
    ...
}
if(event & ~(isoTxFlag)){
...
and so on.

This keeps the error checking first but at a cost of only one 'if' with 
assisted branch prediction. I think this isn't a big performance 
penalty. I don't know if the if-no-events-left-then-return code should 
stay inbetween ISO and async interrupts.

Pieter




