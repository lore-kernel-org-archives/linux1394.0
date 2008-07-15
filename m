Message-ID: <487C696C.5030909@joow.be>
Date: Tue, 15 Jul 2008 11:10:04 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	<4879E537.5070807@s5r6.in-berlin.de>	<1215966984.17963.55.camel@pisces.mit.edu>	<487A50C9.8060907@s5r6.in-berlin.de>	<1215984773.7646.3.camel@pisces.mit.edu>
	<487B20A4.10509@joow.be> <487B919D.2010008@s5r6.in-berlin.de>
In-Reply-To: <487B919D.2010008@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> On a slightly different topic:
>>
>> Is the OHCI hardware byte-swap feature used in the new modules?
>> If not: why not?
> 
> Do you mean HCControl.noByteSwapData (OHCI 1.1 table 5-12)?
Yes.

> 
> "Motherboard implementations" (whatever that is) are not required to 
> implement it.  And if it is implemented, it can only be globally enabled 
> or disabled during driver initialization.  It cannot for example be 
> selectively set for a specific isochronous or asynchronous DMA context 
> alone.

I don't see this as a problem. A potential implementation would check 
whether it is available and use it, or not use it when not available.

The only thing I propose is that we keep the option open. It has the 
potential of saving quite some cycles (esp. in embedded systems). In my 
application it would eliminate one traversal over the buffer, where 
byte-swapping is sometimes the only operation that has to be performed 
on the data.

My experience shows that the main bottleneck is not the byte-swapping 
operation itself, but the fact that we have to access the memory 
(fetch-store). In fact, one can do quite some operations on the data 
before the operations themselves become a bottleneck.

It would therefore be nice if the stack would allow double buffer 
reception where the payload is put in a native-endian continuous buffer.

I would be able to pass this buffer on the the client application 
without touching it at all, and that would be a significant performance 
gain.

I'm not asking to implement it, I'm simply asking to not make it 
impossible to do so in a later stage (I might just do it myself).

Greets,

Pieter



