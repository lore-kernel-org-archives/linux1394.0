From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH resend] sbp2: fix another deadlock after disconnection
Message-ID: <20060131051448.GY9667@conscoop.ottawa.on.ca>
References: <tkrat.7d7dae6bac7a5fa5@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.7d7dae6bac7a5fa5@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 21:17:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jan 29, 2006 at 06:09:11PM +0100, Stefan Richter wrote:
> sbp2: fix another deadlock after disconnection

Applied, thanks.

Jody

> 
> If there were commands enqueued but not completed before an SBP-2 unit
> was unplugged (or an attempt to reconnect failed), knodemgrd or any
> process which tried to remove the device would sleep uninterruptibly
> in blk_execute_rq().  Therefore make sure that all commands are
> completed when sbp2 retreats.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> (first posted on December 18)
> 
> Index: linux-2.6.16-rc1/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.16-rc1.orig/drivers/ieee1394/sbp2.c	2006-01-27 18:54:35.000000000 +0100
> +++ linux-2.6.16-rc1/drivers/ieee1394/sbp2.c	2006-01-27 18:55:40.000000000 +0100
> @@ -643,9 +643,15 @@ static int sbp2_remove(struct device *de
>  	if (!scsi_id)
>  		return 0;
>  
> -	/* Trigger shutdown functions in scsi's highlevel. */
> -	if (scsi_id->scsi_host)
> +	if (scsi_id->scsi_host) {
> +		/* Get rid of enqueued commands if there is no chance to
> +		 * send them. */
> +		if (!sbp2util_node_is_available(scsi_id))
> +			sbp2scsi_complete_all_commands(scsi_id, DID_NO_CONNECT);
> +		/* scsi_remove_device() will trigger shutdown functions of SCSI
> +		 * highlevel drivers which would deadlock if blocked. */
>  		scsi_unblock_requests(scsi_id->scsi_host);
> +	}
>  	sdev = scsi_id->sdev;
>  	if (sdev) {
>  		scsi_id->sdev = NULL;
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



