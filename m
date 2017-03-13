Subject: Re: Firewire on ARM
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
	<0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
	<3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
	<1489253045.1593.2.camel@gmail.com>
	<823f6dc5-292d-3b70-ced6-c0a36195e4e7@ladisch.de>
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Message-ID: <4050380a-73f9-a447-dfa7-2216ff400838@gmail.com>
Date: Mon, 13 Mar 2017 16:52:35 +0100
MIME-Version: 1.0
In-Reply-To: <823f6dc5-292d-3b70-ced6-c0a36195e4e7@ladisch.de>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>> PCIe devices can only make edge triggered interrupts (whether its MSI or legacy INTx handling makes
>> no difference), otherwise endpoints or bridges have to send these messages continuously until
>> acknowledge.
>
> When using INTx interrupts, PCIe devices send special messages "line
> goes to 1" and "line goes to 0".  So the actual interrupts are still
> level triggered.

That's true.

>
>> In irq_handler we read out
>> event = reg_read(ohci, OHCI1394_IntEventClear);
>>
>> Then the events are handled accordingly. The question is what happens if more events happen while
>> the first interrupt is served.
>
> The write to the IntEventClear register clears the interrupts that are
> about to be handled.  This will make the interrupt line going inactive
> (unless some other bit got set after the register was read).  If some
> bit gets set after the write, it results in the line going active
> again.

So if we stick to MSI (not legacy INTx handling), what do you think, is 
a new MSI generated for step 4:

1. MSI for OHCI1394_RQPkt, only this bit is set in the event register
2. event = reg_read(ohci, OHCI1394_IntEventClear);
3. event for OHCI1394_selfIDComplete is set in the event register
4. reg_write(ohci, OHCI1394_IntEventClear,
         event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
5. event for OHCI1394_RQPkt is handled
6. irq_handler returns

I just did not found any information on when an MSI is emitted for MSI 
firewire cards (btw, has somebody a datasheet for the LSI FW-643).

>
>> To get some more insight re-read OHCI1394_IntEventClear just before leaving irq_handler and
>> printk'ed it. Interestingly, the last interrupt coming in (before no more interrupts are served) had
>> an event flewed in after the first read of OHCI1394_IntEventClear.
>
> This might indicate that the (driver for the) ARM's interrupt controller
> does not handle consecutive interrupts correctly.

Well, I don't think so. Using a PCIe ethernet card with MSI works 
perfectly on that particular board.

Regards,

Stephan



