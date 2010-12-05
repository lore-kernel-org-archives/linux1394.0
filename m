Date: Sun, 5 Dec 2010 13:56:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/6] firewire: ohci: properly clear posted write errors
Message-ID: <20101205135634.10014953@stein>
In-Reply-To: <4CF4A6B0.8040203@ladisch.de>
References: <4CF4A639.2020405@ladisch.de>
	<4CF4A6B0.8040203@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 30 Clemens Ladisch wrote:
> To remove the error information from the controller's queue and to allow
> more posted writes, the driver has to read the failed posted write
> address before clearing the postedWriteErr interrupt bit.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/ohci.c |   15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -1772,8 +1772,12 @@ static irqreturn_t irq_handler(int irq,
>  	if (!event || !~event)
>  		return IRQ_NONE;
>  
> -	/* busReset must not be cleared yet, see OHCI 1.1 clause 7.2.3.2 */
> +	/*
> +	 * busReset and postedWriteErr must not be cleared yet
> +	 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
> +	 */
> -	reg_write(ohci, OHCI1394_IntEventClear, event & ~OHCI1394_busReset);
> +	reg_write(ohci, OHCI1394_IntEventClear,
> +		  event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
>  	log_irqs(event);
>  
>  	if (event & OHCI1394_selfIDComplete)
> @@ -1813,8 +1817,13 @@ static irqreturn_t irq_handler(int irq,
>  		fw_error("Register access failure - "
>  			 "please notify linux1394-devel@lists.sf.net\n");
>  
> -	if (unlikely(event & OHCI1394_postedWriteErr))
> +	if (unlikely(event & OHCI1394_postedWriteErr)) {
> +		reg_read(ohci, OHCI1394_PostedWriteAddressHi);
> +		reg_read(ohci, OHCI1394_PostedWriteAddressLo);
> +		reg_write(ohci, OHCI1394_IntEventClear,
> +			  OHCI1394_postedWriteErr);
>  		fw_error("PCI posted write error\n");
> +	}
>  
>  	if (unlikely(event & OHCI1394_cycleTooLong)) {
>  		if (printk_ratelimit())

I think the spec is a bit fuzzy here.  Clause 13.2.8 is worded such
that the reading of PostedWriteAddress is optional and the writing of
IntEventCear.PostedWriteErr alone advances the error reporting queue.

Clause 13.2.8.1 on the other hand is not as firm.  While "In order to
guarantee the accuracy of the Posted Write error registers, software
*must* perform..." (emphasis mine) still might only mean that the
reading of PostedWriteAddress merely is a necessity to obtain proper
address information, a hardware implementer could interpret it the way
that he can rely on software to read the two registers before clearing
the IntEvent bit.

So I guess we better do it like you suggest.
-- 
Stefan Richter
-=====-==-=- ==-- --=-=
http://arcgraph.de/sr/



