Message-ID: <4B75886D.4020600@ladisch.de>
Date: Fri, 12 Feb 2010 17:57:17 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: retransmit isochronous transmit packets
	on cycle loss
References: <4B6FBD7B.2020603@ladisch.de> <4B756391.4070006@s5r6.in-berlin.de>
In-Reply-To: <4B756391.4070006@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> Clemens Ladisch wrote on 2010-02-08:
>> In isochronous transmit DMA descriptors, link the skip address pointer
>> back to the descriptor itself.  When a cycle is lost, the controller
>> will send the packet in the next cycle, instead of terminating the
>> entire DMA program.
>> 
>> There are two reasons for this:
>> 
>> * This behaviour is compatible with the old IEEE1394 stack.  Old
>>   applications would not expect the DMA program to stop in this case.
>> 
>> * Since the OHCI driver does not report any uncompleted packets, the
>>   context would stop silently; clients would not have any chance to
>>   detect and handle this error without a watchdog timer.
> 
> Clemens and Pieter, am I guessing right that this change is appropriate
> to be submitted for the stable 2.6.32.y kernel series too?

I'm not sure if there are any users currectly affected by this.
I don't know how often lost cycles occur in practice without a bus
reset, and when a bus reset happens, FFADO stops the stream anyway.
So this issue does not appear to be very critical.


Regards,
Clemens



