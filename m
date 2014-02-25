Message-ID: <530BF5AC.4040208@hurleysoftware.com>
Date: Mon, 24 Feb 2014 20:45:16 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: Fix reset/LPS timing for Agere/LSI cards
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<20140225021435.516c3d2f@stein>
	<530BF003.3060309@hurleysoftware.com>
In-Reply-To: <530BF003.3060309@hurleysoftware.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 02/24/2014 08:21 PM, Peter Hurley wrote:
> Hi Stefan,
>
> On 02/24/2014 08:14 PM, Stefan Richter wrote:
>> On Feb 24 Peter Hurley wrote:
>> [...]
>>> @@ -2180,7 +2180,7 @@ static int software_reset(struct fw_ohci *ohci)
>>>    	int i;
>>>
>>>    	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_softReset);
>>> -	for (i = 0; i < 500; i++) {
>>> +	for (i = 0; i < 500000; i++) {
>>>    		val = reg_read(ohci, OHCI1394_HCControlSet);
>>>    		if (!~val)
>>>    			return -ENODEV; /* Card was ejected. */
>>> @@ -2188,7 +2188,7 @@ static int software_reset(struct fw_ohci *ohci)
>>>    		if (!(val & OHCI1394_HCControl_softReset))
>>>    			return 0;
>>>
>>> -		msleep(1);
>>> +		udelay(1);
>>>    	}
>>>
>>>    	return -EBUSY;
>>> @@ -2287,8 +2287,11 @@ static int ohci_enable(struct fw_card *card,
>>>    	struct fw_ohci *ohci = fw_ohci(card);
>>>    	u32 lps, version, irqs;
>>>    	int i, ret;
>>> +	unsigned long flags;
>>>
>>> +	local_irq_save(flags);
>>>    	if (software_reset(ohci)) {
>>> +		local_irq_restore(flags);
>>>    		ohci_err(ohci, "failed to reset ohci card\n");
>>>    		return -EBUSY;
>>>    	}
>> [...]
>>> +	udelay(5);	/* 2.75us < LPS de-asserted < 25us */
>>>    	reg_write(ohci, OHCI1394_HCControlSet,
>>>    		  OHCI1394_HCControl_LPS |
>>>    		  OHCI1394_HCControl_postedWriteEnable);
>>>    	flush_writes(ohci);
>>> +	local_irq_restore(flags);
>>
>> We are not supposed to keep IRQ handling off for up to half a second
>> (vulgo: for ages).
>
> I know.
>
> Every controller I tested finished the loop in 0 iterations,
> but admittedly that's a very small sample.
>
> Are there really controllers that take even 10ms to complete a reset?

I'll respin this with a 2-stage wait loop;
the first stage will run interrupts-disabled for 50 x 1 us.
the second stage will run interrupts-enabled for 500 x 1 ms (but with
usleep_range() instead of msleep() so the total time is ~500ms).

Regards,
Peter Hurley




