Subject: Re: Firewire on ARM
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
	<0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
	<3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
	<1489253045.1593.2.camel@gmail.com>
	<823f6dc5-292d-3b70-ced6-c0a36195e4e7@ladisch.de>
	<4050380a-73f9-a447-dfa7-2216ff400838@gmail.com>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <68c3836a-0ce3-6e0b-7728-03414284d278@ladisch.de>
Date: Mon, 13 Mar 2017 18:31:32 +0100
MIME-Version: 1.0
In-Reply-To: <4050380a-73f9-a447-dfa7-2216ff400838@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
>>> In irq_handler we read out
>>> event = reg_read(ohci, OHCI1394_IntEventClear);
>>>
>>> Then the events are handled accordingly. The question is what happens if more events happen while
>>> the first interrupt is served.
>>
>> The write to the IntEventClear register clears the interrupts that are
>> about to be handled.  This will make the interrupt line going inactive
>> (unless some other bit got set after the register was read).  If some
>> bit gets set after the write, it results in the line going active
>> again.
>
> So if we stick to MSI (not legacy INTx handling)

Then we get a MSI message whenever the interrupt line changes state
from inactive to active.

> what do you think, is a new MSI generated for step 4:
>
> 1. MSI for OHCI1394_RQPkt, only this bit is set in the event register
> 2. event = reg_read(ohci, OHCI1394_IntEventClear);
> 3. event for OHCI1394_selfIDComplete is set in the event register
> 4. reg_write(ohci, OHCI1394_IntEventClear,
>          event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));

Here, the event register is not zero, so the state does not change.

> 5. event for OHCI1394_RQPkt is handled
> 6. irq_handler returns

And that is wrong.  The driver needs to read events in a loop until
there are no events left, otherwise it cannot be sure that the
controller's internal interrupt state has gone inactive.

(The original OHCI specification is too old to say anything about MSI,
but the MSI status being the same as the INTx status (regardless of
how many actual interrupt event sources there are) is the only
behaviour that makes sense.)

> has somebody a datasheet for the LSI FW-643

www.lsi.com is not helpful ...


Regards,
Clemens



