Date: Wed, 14 Apr 2010 22:54:01 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: wait for PHY register accesses to complete
In-Reply-To: <4BC57646.1070000@ladisch.de>
Message-ID: <tkrat.c092905826e2cb4c@s5r6.in-berlin.de>
References: <tkrat.04471e923fc70368@s5r6.in-berlin.de>
	<4BC57014.10309@ladisch.de> <4BC57646.1070000@ladisch.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On 14 Apr, Clemens Ladisch wrote:
>> Stefan Richter wrote:
>>> Like in the older ohci1394 driver, a timeout of 100 milliseconds is
>>> chosen.
>>> ...
>>> +	for (i = 0; i < 10; i++) {
>>> +		val = reg_read(ohci, OHCI1394_PhyControl);
>>> +		if (val & OHCI1394_PhyControl_ReadDone)
>>> +			return OHCI1394_PhyControl_ReadData(val);
>>> +
>>> +		msleep(1);
>>>  	}
>> 
>> For very small values of "100".

:-)

If the entire changelog is read in my favor, then one could say that I
am talking about write_phy_reg but not read_phy_reg.  However, that's
not quite inconsistent since ohci1394 loops up to a hundred times on
both occasions.  It's mindless cut'n'paste from a throwaway patch of
mine from January when I fought with ALi M5271.

>>> Instead of a loop, the waiting could probably also be implemented
>>> interrupt driven, but why bother.  It would require up and running
>>> interrupt handling before the link was fully configured and enabled.
>> 
>> Something like this would be able to combine polling and interrupts:
>> 
>> 	DEFINE_WAIT(wait);
>> 	unsigned long timeout = jiffies + msecs_to_jiffies(100);
>> 
>> 	for (;;) {
>> 		prepare_to_wait(&card->phy_read_wq, &wait,
>> 				TASK_UNINTERRUPTIBLE);
>> 
>> 		val = reg_read(ohci, OHCI1394_PhyControl);
>> 		if (val & OHCI1394_PhyControl_ReadDone)
>> 			break;
>> 		if (time_is_before_jiffies(timeout))
>> 			break;
>> 
>> 		schedule_timeout(1);
>> 	}
>> 	finish_wait(&card->phy_read_wq, &wait);
>> 
>> 	if (val & OHCI1394_PhyControl_ReadDone)
>> 		return OHCI1394_PhyControl_ReadData(val);
>> 	else
>> 		return -EBUSY;

There is wait_event_timeout() for things like this.  Still, it would be
over-engineered.  After controller setup (where we don't have interrupts
without some rework), we access the PHY registers only to initiate bus
resets.

>> I'm not sure if this would be worth the effort.
> 
> On further throught, it probably would be, because some client is
> waiting for the result.
> 
> As for the PHY write, it should be possible to post the new value to
> the PHY fast enough so that it should not be necessary to sleep in most
> cases.
> 
> I'm going to do some measurements ...

Most cases are less of my concern; I also want to cover corner cases if
I can do so with little code overhead.

Alas, the fact that the link finished writing something to the PHY
doesn't say whether the PHY acted on it yet.
-- 
Stefan Richter
-=====-==-=- -=-- -===-
http://arcgraph.de/sr/




