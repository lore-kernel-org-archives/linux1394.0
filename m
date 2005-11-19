From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: slimmer interface to scsi_mod
Message-ID: <20051120023947.GO4940@conscoop.ottawa.on.ca>
References: <200511061822.jA6IMQoq018834@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200511061822.jA6IMQoq018834@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 19 18:42:00 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Nov 06, 2005 at 07:21:18PM +0100, Stefan Richter wrote:
> sbp2: slimmer interface to scsi_mod

Applied, thanks.

Jody


> 
> - sbp2scsi_reset does not need to take host_lock
> - sbp2scsi_reset, as our device reset handler, does not need to stand in as
>   bus reset or host reset handler
> - let scsi_mod use scsi_host_template.name instead of .info
>   (sbp2 is not an emulation anway)
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  sbp2.c |   13 -------------
>  1 files changed, 13 deletions(-)
> 
> --- linux-2.6.14-git3/drivers/ieee1394+07/sbp2.c	2005-11-06 17:34:31.000000000 +0100
> +++ linux-2.6.14-git3/drivers/ieee1394/sbp2.c	2005-11-06 18:05:31.000000000 +0100
> @@ -2613,27 +2613,17 @@ static int sbp2scsi_reset(struct scsi_cm
>  {
>  	struct scsi_id_instance_data *scsi_id =
>  		(struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
> -	unsigned long flags;
>  
>  	SBP2_ERR("reset requested");
>  
> -	spin_lock_irqsave(SCpnt->device->host->host_lock, flags);
> -
>  	if (sbp2util_node_is_available(scsi_id)) {
>  		SBP2_ERR("Generating sbp2 fetch agent reset");
>  		sbp2_agent_reset(scsi_id, 0);
>  	}
>  
> -	spin_unlock_irqrestore(SCpnt->device->host->host_lock, flags);
> -
>  	return SUCCESS;
>  }
>  
> -static const char *sbp2scsi_info(struct Scsi_Host *host)
> -{
> -	return "SCSI emulation for IEEE-1394 SBP-2 Devices";
> -}
> -
>  static ssize_t sbp2_sysfs_ieee1394_id_show(struct device *dev,
>  					   struct device_attribute *attr,
>  					   char *buf)
> @@ -2670,12 +2660,9 @@ static struct scsi_host_template scsi_dr
>  	.module =			THIS_MODULE,
>  	.name =				"SBP-2 IEEE-1394",
>  	.proc_name =			SBP2_DEVICE_NAME,
> -	.info =				sbp2scsi_info,
>  	.queuecommand =			sbp2scsi_queuecommand,
>  	.eh_abort_handler =		sbp2scsi_abort,
>  	.eh_device_reset_handler =	sbp2scsi_reset,
> -	.eh_bus_reset_handler =		sbp2scsi_reset,
> -	.eh_host_reset_handler =	sbp2scsi_reset,
>  	.slave_alloc =			sbp2scsi_slave_alloc,
>  	.slave_configure =		sbp2scsi_slave_configure,
>  	.slave_destroy =		sbp2scsi_slave_destroy,
> 
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by:
> Tame your development challenges with Apache's Geronimo App Server. Download
> it for free - -and be entered to win a 42" plasma tv or your very own
> Sony(tm)PSP.  Click here to play: http://sourceforge.net/geronimo.php
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



