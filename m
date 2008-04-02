Message-ID: <47F34158.8060201@joow.be>
Date: Wed, 02 Apr 2008 10:18:32 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso transmit cycle skip patch
References: <200804012248.m31Mmoef021991@turbo.physics.adelaide.edu.au>
In-Reply-To: <200804012248.m31Mmoef021991@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, wagi@monom.org

Jonathan Woithe wrote:
>>> Is anyone of you transmitting other isochronous protocols over raw1394 
>>> for which this deferred transmission after FIFO underflow would not be 
>>> desirable?  (Note, this change does not affect video1394 or dv1394, nor 
>>> reception over raw1394.)
>> From my experience with the IEC 61883 protocol it isn't a good idea to 
>> drop data. Of course, I can only speak for the BeBoB based products.
>> They don't have any way to handle a dropped packet. 
>>
>> If a packet is missing you hear silence. I agree with Pieter, this patch just
>> changes the behavior in case of an transmit 'error'. So there shouldn't be
>> any regressions at least for all BeBoB based products. I suspect the same
>> applies to MOTU devices.
> 
> I must admit that I haven't quite managed to follow what the impact of this
> patch would be.  As I understand it, it addresses behaviour during an error
> condition.  Since it's an error condition things probably fall apart for the
> MOTU anyway, so any change in behaviour won't be a regression.
> 
> With regard to the MOTU devices, they are very picky with regard to their
> incoming streaming packets.  If the packet timestamps drift too much from
> what is expected the device gives up and you loose sync.  Precisely what
> would happen if an expected packet simply failed to arrive I don't know.  It
> may carry on just fine or it may spit the dummy because the timestamp it
> eventually gets isn't what it expected.  I'll see if I can run a few quick
> tests tonight to discover the impact of missing iso packets.

Note that the effect is not that the packet is dropped, but that it's 
delayed by one cycle. I.e. no payload data is lost. The idea behind this 
is that the upper layer can later on drop one (or more) of any dummy 
packets it generates.

Greets,

Pieter



