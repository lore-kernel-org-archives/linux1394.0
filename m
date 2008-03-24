Message-ID: <47E79878.7060206@joow.be>
Date: Mon, 24 Mar 2008 13:03:04 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso transmit cycle skip patch
References: <47E18163.1080200@joow.be> <47E780CF.9040609@s5r6.in-berlin.de>
In-Reply-To: <47E780CF.9040609@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> I would like to propose the attached patch for review and inclusion. 
>> It addresses the isochronous transmit issue I raised a few weeks ago.
> 
> I am very much interested in comments from people who are using 
> isochronous transmission or at some point dealt with isochronous 
> transmission or at least know something about the requirements of the 
> various isochronous protocols.  As you all know, your kernel driver 
> maintainer is not experienced in this area and has no investments in it.
> 
> So, dear subscribers of linux1394-devel, please comment.  We are 
> approaching the linux 2.6.26-rc1 feature merge window (linux 2.6.25-rc6 
> is out and 2.6.25-rc7 imminent), and it would be nice if we don't have 
> to delay merging Pieter's work until, say, 2.6.27-rc1.
> 
> Pieter, a question about the ohci1394 part of your patch:  Does it in 
> any way influence iso transmit behaviour of video1394 and dv1394?  I 
> suppose it does not, because video134 and dv1394 install their own DMA 
> programs and iso xmit tasklets.
I can't tell since I haven't looked at video1394 or dv1394' internals. 
But as far as I can tell there is not really a way that it could 
influence them. Especially not if they use their own DMA programs and 
tasklets. A second reason is that this patch does not affect "nominal 
behavior". i.e. if there are no errors, there is no change.

> 
>> As it seems, some host controllers have issues that can cause them to 
>> skip cycles now and then when using large packets. I suspect that this 
>> is due to DMA not succeeding in time. If the transmit fifo can't 
>> contain more than one packet (big packets), the DMA should provide a 
>> new packet each cycle (125us). I am under the impression that my 
>> current PCI express test system can't guarantee this.
>>
>> In any case, the attached patch tries to provide a workaround as follows:
>> The DMA program descriptors are modified such that when an error 
>> occurs, the DMA engine retries the descriptor the next cycle instead 
>> of stalling. This way no data is lost. The side effect of this is that 
>> packets are sent with one cycle delay. This however might not be that 
>> much of a problem for certain protocols (e.g. AM824). If they use 
>> padding packets for e.g. rate matching they can drop one of those to 
>> resync the streams.
> 
> What about other protocols?  DV export for example?  How would AV/C tape 
> decks, TV sets etc. react if they are confronted with such a delay?
AFAIK all IEC61883 protocols have the notion of data block counter, and 
can detect whether a packet has been dropped by checking that counter. 
The SYT timestamps that are used in these protocols should also be 
unaffected as long as the number of packets skipped is < 15, since the 
SYT's are absolute timestamps, not related to the actual cycle number.

> 
> In general, isochronous protocols are based on the assumption that data 
> is either delivered when it is due, or dropped.  I presume that _some_ 
> isochronous protocols have a stricter notion of when something is due 
> than others.
I don't really know about that... I can't really tell what the 
assumptions are. As I understand the iso protocols they should implement 
their quality of service on top of an unreliable transport layer. And as 
I stated above, as far as I know the IEC ones do.

> 
> I believe we could make this delayed delivery behaviour quite easily an 
> option.  At least everything in the kernel could be adjusted to do this 
> only optionally.  Ditto the raw1394 userspace ABI:  The driver's 
> raw1394_iso_xmit_init is configured by means of struct 
> raw1394_iso_status which embeds struct raw1394_iso_config.  The dma_mode 
> field of this struct could be used to set a "retransmit after FIFO 
> underflow" flag.  This should certainly be accompanied with a version 
> bump of the ABI, so that raw1394 knows that the dma_mode field, which 
> was previously only used for iso receive, not for transmit, doesn't 
> contain just junk.  (Besides, we could do all sorts of other ABI 
> extensions in a version bump, like adding new ioctls or/and adding new 
> data types for ioctl arguments.)
> 
> The downside of doing it as an ABI extension would be that you would 
> also need a libraw1394 update to make use of the cycle skip feature. 
> However, a libraw1394 update is arguably much less of a problem than a 
> kernel update which you need anyway, and the benefit of making this an 
> ABI extension would be that there are no surprises for existing 
> applications, and no breakage of protocols which have stricter timing 
> requirements.
I don't have a problem with that.

> 
> A remaining problem would be how to expose a switch for this option in 
> the libraw1394 API.  Either add a new function as alternative to 
> libraw1394's raw1394_iso_xmit_init, or change the semantics of one of 
> its parameters, e.g. irq_interval.
> 
>> The amount of skips between two userspace wakeups is counted. This 
>> number is then propagated to userspace through the upper 16 bits of 
>> the 'dropped' parameter. This allows unmodified userspace applications 
>> due to the following:
>> 1) libraw simply passes this dropped parameter to the user application
>> 2) the meaning of the dropped parameter is: if it's nonzero, something 
>> bad has happened. The actual value of the parameter at this moment 
>> does not have a specific meaning.
>>
>> A libraw client can then retrieve the number of skipped cycles and 
>> account for them if needed.
> 
> Ditto:  Can't we try to play it a little safer than just changing the 
> semantics of struct raw1394_iso_status.overflows?
> 
> Of course, since the current meaning of overflows is "*approximate* 
> number of packets dropped" (emphasis mine), changing it to "if more than 
> 65535, then this number is overloaded with some other stuff that only 
> libraw1394 versions with knowledge of this new ABI version really 
> understand, but older libraries --- and clients using older libraries 
> --- should just accept it and move on" isn't particularly dangerous, I 
> presume.
> 
> Anyway, the answer to the raw1394_iso_xmit_init question pretty much 
> influences how to approach the overflows counter question.
I can definitely tell you that the "dropped" parameter doesn't even 
approximate the number of dropped packets. In quite some cases it 
remains 0 even though there are packets that are dropped (cycle counters 
not successive). Any application using it without further checking is 
broken anyway.

> 
>> Comments welcome,
> 
> Yes, please.
> 
>> Pieter Palmers
>> ffado.org
> 
> Pieter, thanks for working on this.
np,


Greets,

Pieter



