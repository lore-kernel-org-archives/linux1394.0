Message-ID: <4B7817AE.30900@s5r6.in-berlin.de>
Date: Sun, 14 Feb 2010 16:33:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: retransmit isochronous transmit packets
	on cycle loss
References: <4B6FBD7B.2020603@ladisch.de> <4B756391.4070006@s5r6.in-berlin.de>
	<4B75886D.4020600@ladisch.de> <4B75960D.80506@joow.be>
In-Reply-To: <4B75960D.80506@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Clemens Ladisch wrote:
>> Stefan Richter wrote:
>>> Clemens and Pieter, am I guessing right that this change is appropriate
>>> to be submitted for the stable 2.6.32.y kernel series too?
>>
>> I'm not sure if there are any users currectly affected by this.
>> I don't know how often lost cycles occur in practice without a bus
>> reset, and when a bus reset happens, FFADO stops the stream anyway.
>> So this issue does not appear to be very critical.
> 
> The reason I added this retry behavior to the old stack is because some
> cards now and then fail to send a packet (e.g. the o2micro card in my
> dell laptop). I couldn't figure out why exactly this happens, my best
> guess is that the card cannot fetch the payload data on time. This
> happens much more frequently when sending large packets, which leads me
> to suspect that there are some contention issues with the DMA that fills
> the transmit FIFO.
> 
> In the old stack it was a pretty critical issue as it resulted in a
> freeze of the userspace application.
> 
> The omission of a packet doesn't necessarily have to be an issue. E.g.
> in IEC61883 streams the DBC field can be used to detect discontinuities
> in the stream. So as long as the other side doesn't bail when no cycle
> is present in a cycle, there is not really a problem.
> 
> I'm not convinced though that retrying is the proper solution, but its
> simple and effective for what it had to do. And I think there are no
> reasons not to do it this way. Userspace can still detect this by
> checking the cycle the descriptor was sent in.

I added your explanation to the changelog of the patch.  I will submit
it for 2.6.33 tomorrow or so.  If anybody with an affected system
happens to find out that this is a notable issue with the new stack
under 2.6.32(.y), we can still post it to the -stable team since
2.6.32.y is going to be a long-term maintained 2.6 branch.
-- 
Stefan Richter
-=====-==-=- --=- -===-
http://arcgraph.de/sr/



