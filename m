Message-ID: <5317375D.40601@hurleysoftware.com>
Date: Wed, 05 Mar 2014 09:40:29 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: ensure phy-link interface reset before
	LPS enable
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>	<20140302144403.35bd35bd@stein>
	<20140302163511.342b13da@stein>
In-Reply-To: <20140302163511.342b13da@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

On 03/02/2014 10:35 AM, Stefan Richter wrote:
> When ohci_enable() is entered, which happens in the pci_driver.probe and
> .resume methods of firewire-ohci, LPS surely starts out disabled.  Hence
> when ohci_enable raises LPS, the phy-link interface comes out of reset
> state or, most likely, out of disabled state.
>
> However, to be really really sure, let > 2.75 microseconds pass between
> software_reset() (which among else pulls down LPS if it already wasn't)
> and enabling LPS.
>
> I don't think that we need to go to extra length to prevent that more
> than T_LPS_DISABLE (25...30 us) are passing between reg_write(ohci,
> OHCI1394_HCControlSet, OHCI1394_HCControl_softReset) and LPS enable.
> After all, the phy-link interface is supposed to be coming out of
> disabled state at this point anyway.

Maybe we should assert that before performing the reset?

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>   drivers/firewire/ohci.c |    5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
>
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2302,8 +2302,11 @@ static int ohci_enable(struct fw_card *c
>   	 *
>   	 * But do not wait for 50msec on Agere/LSI cards.  Their phy
>   	 * arbitration state machine may time out during such a long wait.

I think we should remove the above comment until I can reproduce
the failure and discover the underlying problem.

> +	 *
> +	 * Raise LPS >T_LPS_RESET (2.75 us) after software_reset() to
> +	 * ensure cleanly reset state of the phy-link interface.
>   	 */
> -
> +	udelay(3);

I have no idea how accurate udelay() is; maybe this should be udelay(5)
to be certain that at least 2.75us have elapsed?

>   	reg_write(ohci, OHCI1394_HCControlSet,
>   		  OHCI1394_HCControl_LPS |
>   		  OHCI1394_HCControl_postedWriteEnable);

Regards,
Peter Hurley




