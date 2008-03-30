Message-ID: <47EF6C77.6000602@s5r6.in-berlin.de>
Date: Sun, 30 Mar 2008 12:33:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso transmit cycle skip patch
References: <47E18163.1080200@joow.be> <47E780CF.9040609@s5r6.in-berlin.de>
	<47E79878.7060206@joow.be>
In-Reply-To: <47E79878.7060206@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

(Adding Cc: linux1394-user for additional feedback.  See 
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/11850 for 
Pieter's original posting.)

Pieter Palmers wrote:
> Stefan Richter wrote:
>> Pieter Palmers wrote:
>>> As it seems, some host controllers have issues that can cause them to 
>>> skip cycles now and then when using large packets. I suspect that this 
>>> is due to DMA not succeeding in time. If the transmit fifo can't 
>>> contain more than one packet (big packets), the DMA should provide a 
>>> new packet each cycle (125us). I am under the impression that my 
>>> current PCI express test system can't guarantee this.
>>>
>>> In any case, the attached patch tries to provide a workaround as follows:
>>> The DMA program descriptors are modified such that when an error 
>>> occurs, the DMA engine retries the descriptor the next cycle instead 
>>> of stalling. This way no data is lost. The side effect of this is that 
>>> packets are sent with one cycle delay. This however might not be that 
>>> much of a problem for certain protocols (e.g. AM824). If they use 
>>> padding packets for e.g. rate matching they can drop one of those to 
>>> resync the streams.
>> 
>> What about other protocols?  DV export for example?  How would AV/C tape 
>> decks, TV sets etc. react if they are confronted with such a delay?
> 
> AFAIK all IEC61883 protocols have the notion of data block counter, and 
> can detect whether a packet has been dropped by checking that counter. 
> The SYT timestamps that are used in these protocols should also be 
> unaffected as long as the number of packets skipped is < 15, since the 
> SYT's are absolute timestamps, not related to the actual cycle number.
> 
>> In general, isochronous protocols are based on the assumption that data 
>> is either delivered when it is due, or dropped.  I presume that _some_ 
>> isochronous protocols have a stricter notion of when something is due 
>> than others.
> 
> I don't really know about that... I can't really tell what the 
> assumptions are. As I understand the iso protocols they should implement 
> their quality of service on top of an unreliable transport layer. And as 
> I stated above, as far as I know the IEC ones do.
> 
>> I believe we could make this delayed delivery behaviour quite easily an 
>> option.  At least everything in the kernel could be adjusted to do this 
>> only optionally.
[But libraw1394 and all programs which wanted to use this feature would 
have to be extended.]

So, everyone,

since Pieter's patch accommodates the IEC 61883 family of protocols, 
shall we simply add this as posted by Pieter, i.e. non-optional?

Is anyone of you transmitting other isochronous protocols over raw1394 
for which this deferred transmission after FIFO underflow would not be 
desirable?  (Note, this change does not affect video1394 or dv1394, nor 
reception over raw1394.)

I will take prolonged silence as a "please commit the patch, we all like 
it a lot".  :-)
-- 
Stefan Richter
-=====-==--- --== ====-
http://arcgraph.de/sr/



