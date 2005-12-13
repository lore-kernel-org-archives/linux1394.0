From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH]
Message-ID: <20051213160555.GY19441@conscoop.ottawa.on.ca>
References: <tkrat.1a19bf1c3279a5c3@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.1a19bf1c3279a5c3@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 13 08:07:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Sun, Dec 11, 2005 at 10:33:20PM +0100, Stefan Richter wrote:
> sbp2: remove duplicate code from sbp2_start_device()
> Use sbp2_remove_device() to free FIFO and ORB DMAs in a failure case.

Applied.

Thanks,
Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/ieee1394/sbp2.c |   57 +++++-------------------------------------------
>  1 files changed, 7 insertions(+), 50 deletions(-)
> 
> diff -uprN -X linux/Documentation/dontdiff linux/drivers/ieee1394-17/sbp2.c linux/drivers/ieee1394/sbp2.c
> --- linux/drivers/ieee1394-17/sbp2.c	2005-12-11 19:11:01.000000000 +0100
> +++ linux/drivers/ieee1394/sbp2.c	2005-12-11 21:44:35.000000000 +0100
> @@ -860,56 +860,8 @@ static int sbp2_start_device(struct scsi
>  		pci_alloc_consistent(hi->host->pdev,
>  				     sizeof(struct sbp2_login_orb),
>  				     &scsi_id->login_orb_dma);
> -	if (!scsi_id->login_orb) {
> -alloc_fail:
> -		if (scsi_id->query_logins_response) {
> -			pci_free_consistent(hi->host->pdev,
> -					    sizeof(struct sbp2_query_logins_response),
> -					    scsi_id->query_logins_response,
> -					    scsi_id->query_logins_response_dma);
> -			SBP2_DMA_FREE("query logins response DMA");
> -		}
> -
> -		if (scsi_id->query_logins_orb) {
> -			pci_free_consistent(hi->host->pdev,
> -					    sizeof(struct sbp2_query_logins_orb),
> -					    scsi_id->query_logins_orb,
> -					    scsi_id->query_logins_orb_dma);
> -			SBP2_DMA_FREE("query logins ORB DMA");
> -		}
> -
> -		if (scsi_id->logout_orb) {
> -			pci_free_consistent(hi->host->pdev,
> -					    sizeof(struct sbp2_logout_orb),
> -					    scsi_id->logout_orb,
> -					    scsi_id->logout_orb_dma);
> -			SBP2_DMA_FREE("logout ORB DMA");
> -		}
> -
> -		if (scsi_id->reconnect_orb) {
> -			pci_free_consistent(hi->host->pdev,
> -					    sizeof(struct sbp2_reconnect_orb),
> -					    scsi_id->reconnect_orb,
> -					    scsi_id->reconnect_orb_dma);
> -			SBP2_DMA_FREE("reconnect ORB DMA");
> -		}
> -
> -		if (scsi_id->login_response) {
> -			pci_free_consistent(hi->host->pdev,
> -					    sizeof(struct sbp2_login_response),
> -					    scsi_id->login_response,
> -					    scsi_id->login_response_dma);
> -			SBP2_DMA_FREE("login FIFO DMA");
> -		}
> -
> -		list_del(&scsi_id->scsi_list);
> -
> -		kfree(scsi_id);
> -
> -		SBP2_ERR("Could not allocate memory for scsi_id");
> -
> -		return -ENOMEM;
> -	}
> +	if (!scsi_id->login_orb)
> +		goto alloc_fail;
>  	SBP2_DMA_ALLOC("consistent DMA region for login ORB");
>  
>  	SBP2_DEBUG("New SBP-2 device inserted, SCSI ID = %x", scsi_id->ud->id);
> @@ -970,6 +922,11 @@ alloc_fail:
>  	}
>  
>  	return 0;
> +
> +alloc_fail:
> +	SBP2_ERR("Could not allocate memory for scsi_id");
> +	sbp2_remove_device(scsi_id);
> +	return -ENOMEM;
>  }
>  
>  /*
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



