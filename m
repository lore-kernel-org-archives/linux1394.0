From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: check for ARM failure
Message-ID: <20060206040152.GO22002@conscoop.ottawa.on.ca>
References: <tkrat.90005dc229302509@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.90005dc229302509@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 20:04:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Feb 05, 2006 at 09:16:50PM +0100, Stefan Richter wrote:
> sbp2: check for ARM failure
> 
> Sbp2 did not check for successful registration of the lower address range
> when CONFIG_IEEE1394_SBP2_PHYS_DMA was set. If hpsb_register_addrspace
> failed, a "login timed-out" would occur which is misleading. Now sbp2 logs
> a sensible error message.

Applied.

Thanks,
Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: linux-2.6.16-rc2/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.16-rc2.orig/drivers/ieee1394/sbp2.c	2006-02-04 20:37:57.000000000 +0100
> +++ linux-2.6.16-rc2/drivers/ieee1394/sbp2.c	2006-02-05 20:56:56.000000000 +0100
> @@ -750,9 +750,13 @@ static struct scsi_id_instance_data *sbp
>  
>  #ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
>  		/* Handle data movement if physical dma is not
> -		 * enabled/supportedon host controller */
> -		hpsb_register_addrspace(&sbp2_highlevel, ud->ne->host, &sbp2_physdma_ops,
> -					0x0ULL, 0xfffffffcULL);
> +		 * enabled or not supported on host controller */
> +		if (!hpsb_register_addrspace(&sbp2_highlevel, ud->ne->host,
> +					     &sbp2_physdma_ops,
> +					     0x0ULL, 0xfffffffcULL)) {
> +			SBP2_ERR("failed to register lower 4GB address range");
> +			goto failed_alloc;
> +		}
>  #endif
>  	}
>  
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



