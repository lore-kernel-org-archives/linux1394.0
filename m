Message-ID: <4B75960D.80506@joow.be>
Date: Fri, 12 Feb 2010 18:55:25 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: retransmit isochronous transmit packets
	on cycle loss
References: <4B6FBD7B.2020603@ladisch.de> <4B756391.4070006@s5r6.in-berlin.de>
	<4B75886D.4020600@ladisch.de>
In-Reply-To: <4B75886D.4020600@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Clemens Ladisch wrote on 2010-02-08:
>>> In isochronous transmit DMA descriptors, link the skip address pointer
>>> back to the descriptor itself.  When a cycle is lost, the controller
>>> will send the packet in the next cycle, instead of terminating the
>>> entire DMA program.
>>>
>>> There are two reasons for this:
>>>
>>> * This behaviour is compatible with the old IEEE1394 stack.  Old
>>>   applications would not expect the DMA program to stop in this case.
>>>
>>> * Since the OHCI driver does not report any uncompleted packets, the
>>>   context would stop silently; clients would not have any chance to
>>>   detect and handle this error without a watchdog timer.
>> Clemens and Pieter, am I guessing right that this change is appropriate
>> to be submitted for the stable 2.6.32.y kernel series too?
> 
> I'm not sure if there are any users currectly affected by this.
> I don't know how often lost cycles occur in practice without a bus
> reset, and when a bus reset happens, FFADO stops the stream anyway.
> So this issue does not appear to be very critical.

The reason I added this retry behavior to the old stack is because some 
cards now and then fail to send a packet (e.g. the o2micro card in my 
dell laptop). I couldn't figure out why exactly this happens, my best 
guess is that the card cannot fetch the payload data on time. This 
happens much more frequently when sending large packets, which leads me 
to suspect that there are some contention issues with the DMA that fills 
the transmit FIFO.

In the old stack it was a pretty critical issue as it resulted in a 
freeze of the userspace application.

The omission of a packet doesn't necessarily have to be an issue. E.g. 
in IEC61883 streams the DBC field can be used to detect discontinuities 
in the stream. So as long as the other side doesn't bail when no cycle 
is present in a cycle, there is not really a problem.

I'm not convinced though that retrying is the proper solution, but its 
simple and effective for what it had to do. And I think there are no 
reasons not to do it this way. Userspace can still detect this by 
checking the cycle the descriptor was sent in.

Regards,

Pieter



