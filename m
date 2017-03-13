Subject: Re: Firewire on ARM
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
	<0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
	<3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
	<1489253045.1593.2.camel@gmail.com>
	<823f6dc5-292d-3b70-ced6-c0a36195e4e7@ladisch.de>
	<4050380a-73f9-a447-dfa7-2216ff400838@gmail.com>
	<68c3836a-0ce3-6e0b-7728-03414284d278@ladisch.de>
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Message-ID: <b52d3f91-3a80-abb6-5f1d-62cd5901dc26@gmail.com>
Date: Mon, 13 Mar 2017 19:13:58 +0100
MIME-Version: 1.0
In-Reply-To: <68c3836a-0ce3-6e0b-7728-03414284d278@ladisch.de>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, linux1394-devel@lists.sourceforge.net

>> what do you think, is a new MSI generated for step 4:
>>
>> 1. MSI for OHCI1394_RQPkt, only this bit is set in the event register
>> 2. event = reg_read(ohci, OHCI1394_IntEventClear);
>> 3. event for OHCI1394_selfIDComplete is set in the event register
>> 4. reg_write(ohci, OHCI1394_IntEventClear,
>>          event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
>
> Here, the event register is not zero, so the state does not change.
>
>> 5. event for OHCI1394_RQPkt is handled
>> 6. irq_handler returns
>
> And that is wrong.  The driver needs to read events in a loop until
> there are no events left, otherwise it cannot be sure that the
> controller's internal interrupt state has gone inactive.

That's exactly my opinion, but I'd like to have someone to agree with me. :)

Unfortunately, it's not a simple change in irq_handler because on event 
(OHCI1394_busReset) is not handled here but in bus_reset_work(). BTW, 
why is the driver interested in this event? I don't see that we do 
anything useful with it. bus_reset_work() is scheduled by event 
OHCI1394_selfIDComplete.




