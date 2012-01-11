Message-ID: <4F0D7780.506@ladisch.de>
Date: Wed, 11 Jan 2012 12:50:24 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Problem using raw1394_iso_recv_init() - the irq_interval parameter
References: <201201082254.27447.neundorf@kde.org>
	<4F0C2DBA.2080906@ladisch.de> <20120110155330.57918618@stein>
	<20120110160648.47f77cec@stein>
In-Reply-To: <20120110160648.47f77cec@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net, linux1394-user@lists.sourceforge.net, dan@dennedy.org

Stefan Richter wrote:
> On Jan 10 Stefan Richter wrote:
>> Clemens refers to an implementation limit deep down in the firewire-ohci
>> controller driver.  There is a per-context temporary buffer used to
>> generate the "isochronous packets received" events.  This buffer holds
>> isochronous packet header data and timestamps (usually 4 + 4 bytes per
>> packet) and is one page size big (usually 4 kBytes).
>>
>> If this buffer is exhausted in a single isochronous interrupt event,
>> firewire-ohci silently discards information of the remaining packets,
>> right?
>>
>> To document it would be one way, to improve the implementation for a more
>> flexible API another more user friendly way...
>
> PS:
> Besides this fixed-size buffer, there is also a dynamically allocated
> variable-size buffer used in each isochronous interrupt event which the
> kernel keeps until the user process read() the event.
>
> Can we change the implementation (a) to never discard information about
> received/ sent iso packets,

We could use more than one page-sized buffer for this information, but
this would require more allocations in interrupt context, and the
callback would then have to read this information from multiple buffers.
It would be easier and more consistent to flush the packet information
when the buffer is about to overflow.

> (b) to generate multiple fw_cdev_event_iso_interrupt per interrupt
> packet

This is then implied by (a).

I've been planning to add a function (ioctl) to allow clients to flush
this information; this would allow sound drivers to get more precise
position information.


Regards,
Clemens

