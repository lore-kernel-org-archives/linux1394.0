Message-ID: <4BC57014.10309@ladisch.de>
Date: Wed, 14 Apr 2010 09:34:44 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: wait for PHY register accesses to complete
References: <tkrat.04471e923fc70368@s5r6.in-berlin.de>
In-Reply-To: <tkrat.04471e923fc70368@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Like in the older ohci1394 driver, a timeout of 100 milliseconds is
> chosen.
> ...
> +	for (i = 0; i < 10; i++) {
> +		val = reg_read(ohci, OHCI1394_PhyControl);
> +		if (val & OHCI1394_PhyControl_ReadDone)
> +			return OHCI1394_PhyControl_ReadData(val);
> +
> +		msleep(1);
>  	}

For very small values of "100".

> Instead of a loop, the waiting could probably also be implemented
> interrupt driven, but why bother.  It would require up and running
> interrupt handling before the link was fully configured and enabled.

Something like this would be able to combine polling and interrupts:

	DEFINE_WAIT(wait);
	unsigned long timeout = jiffies + msecs_to_jiffies(100);

	for (;;) {
		prepare_to_wait(&card->phy_read_wq, &wait,
				TASK_UNINTERRUPTIBLE);

		val = reg_read(ohci, OHCI1394_PhyControl);
		if (val & OHCI1394_PhyControl_ReadDone)
			break;
		if (time_is_before_jiffies(timeout))
			break;

		schedule_timeout(1);
	}
	finish_wait(&card->phy_read_wq, &wait);

	if (val & OHCI1394_PhyControl_ReadDone)
		return OHCI1394_PhyControl_ReadData(val);
	else
		return -EBUSY;

I'm not sure if this would be worth the effort.


Regards,
Clemens



