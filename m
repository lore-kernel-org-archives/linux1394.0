From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ohci1394: log physical posted write errors
Message-ID: <20060131052118.GF9667@conscoop.ottawa.on.ca>
References: <tkrat.ee29dc9f3f3d66e9@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.ee29dc9f3f3d66e9@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 21:24:05 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Larsen <plarsen@famlarsen.homelinux.com>

On Sun, Jan 29, 2006 at 06:19:43PM +0100, Stefan Richter wrote:
> ohci1394: log physical posted write errors
> Give a warning if incoming write requests to the physical range fail.

Applied, thanks.
Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: linux-2.6.16-rc1/drivers/ieee1394/ohci1394.c
> ===================================================================
> --- linux-2.6.16-rc1.orig/drivers/ieee1394/ohci1394.c	2006-01-17 08:44:47.000000000 +0100
> +++ linux-2.6.16-rc1/drivers/ieee1394/ohci1394.c	2006-01-29 17:37:01.000000000 +0100
> @@ -572,6 +572,7 @@ static void ohci_initialize(struct ti_oh
>  		  OHCI1394_reqTxComplete |
>  		  OHCI1394_isochRx |
>  		  OHCI1394_isochTx |
> +		  OHCI1394_postedWriteErr |
>  		  OHCI1394_cycleInconsistent);
>  
>  	/* Enable link */
> @@ -2374,7 +2375,10 @@ static irqreturn_t ohci_irq_handler(int 
>  
>  		event &= ~OHCI1394_unrecoverableError;
>  	}
> -
> +	if (event & OHCI1394_postedWriteErr) {
> +		PRINT(KERN_ERR, "physical posted write error");
> +		/* no recovery strategy yet, had to involve protocol drivers */
> +	}
>  	if (event & OHCI1394_cycleInconsistent) {
>  		/* We subscribe to the cycleInconsistent event only to
>  		 * clear the corresponding event bit... otherwise,
> @@ -2382,7 +2386,6 @@ static irqreturn_t ohci_irq_handler(int 
>  		DBGMSG("OHCI1394_cycleInconsistent");
>  		event &= ~OHCI1394_cycleInconsistent;
>  	}
> -
>  	if (event & OHCI1394_busReset) {
>  		/* The busReset event bit can't be cleared during the
>  		 * selfID phase, so we disable busReset interrupts, to
> @@ -2426,7 +2429,6 @@ static irqreturn_t ohci_irq_handler(int 
>  		}
>  		event &= ~OHCI1394_busReset;
>  	}
> -
>  	if (event & OHCI1394_reqTxComplete) {
>  		struct dma_trm_ctx *d = &ohci->at_req_context;
>  		DBGMSG("Got reqTxComplete interrupt "
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



