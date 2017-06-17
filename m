Subject: Re: [PATCH] firewire: ohci: fix IRQ handling for PCIe cards
References: <20170616080538.11564-1-stephan.gatzka@gmail.com>
	<1cdccb21-864e-a4d2-a627-96af2c6fcb94@ladisch.de>
	<1497643924.985.1.camel@gmail.com>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <21b3c39d-3c82-b7af-0312-783a1183f52b@ladisch.de>
Date: Sat, 17 Jun 2017 10:58:41 +0200
MIME-Version: 1.0
In-Reply-To: <1497643924.985.1.camel@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
> On Fri, 2017-06-16 at 12:27 +0200, Clemens Ladisch wrote:
>> But is it really necessary to wrap the entire interrupt handler in the
>> loop?
>
> Well, not necessarily. At the beginning of irq_handler it should be possible to read and clear
> OHCI1394_IntEventClear until it gets 0. Inside this loop I can OR all event reads to handle them
> later. Do you think that's better?

In general, yes.  But it looks as if OHCI1394_busReset | OHCI1394_postedWriteErr
would make this harder.

>> TI XIO controllers are a PCI 1394 controller duct-taped to a PCI/PCIe
>> bridge; they do not use MSI and, in theory, are not affected by this
>> patch.
>
> I tend to agree, but I've seen exactly the same problem of events not leading to interrupts. Maybe
> the legacy INTx handling does not reflect normal PCI interrupts exactly.

The legacy INTx handling _must_ be level-triggered, exactly like normal PCI.

Anyway, jusr because we do not know the exact reason does not mean that removing bugs
would not an improvement ...

>>> +	while (event != 0) {
>>> +		/*
>>> +		 * busReset and postedWriteErr must not be cleared yet
>>> +		 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
>>> +		 */
>>> +		reg_write(ohci, OHCI1394_IntEventClear,
>>> +				event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
>>> ...
>>> +		event = reg_read(ohci, OHCI1394_IntEventClear);
>>> +	}
>>
>> Did you test the handling of OHCI1394_busReset (module parameter debug=8)?
>
> No, I didn't. But yeah, from reading the code this introduces a problem that's not easy to
> circumvent. OHCI1394_busReset is reset (very intentionally) in bus_reset_work(), leading to exactly
> the same race condition I described. To avoid the race, OHCI1394_busReset must be reset in
> irq_handler. In addition the DMA context have to be flushed before (in irq_handler). I'd like to
> avoid this large modification.
>
> The other options are to take out the irq logging or tie the irq logging probably to
> selfid_complete. Both not very nice. I tend to discard the irq logging in favor to solve a real
> problem with PCIe firewire cards. Suggestions?

You could simply mask that interrupt until it has been handled.


Regards,
Clemens



