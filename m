From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: proper treatment of DID_OK
Message-ID: <20060213035122.GB3072@conscoop.ottawa.on.ca>
References: <tkrat.0d239f67fad2638f@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.0d239f67fad2638f@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 12 19:53:05 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Feb 11, 2006 at 10:15:42PM +0100, Stefan Richter wrote:
> sbp2: proper treatment of DID_OK

Applied.

Thanks,
Jody

> 
> Sbp2 relied on DID_OK to be defined as 0. Always shift DID_OK into the right
> position anyway, and explicitly return DID_OK together with CHECK_CONDITION.
> Also comment on some #if 0 code. The patch does not change current behaviour.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/ieee1394/sbp2.c |    8 +++++---
>  1 files changed, 5 insertions(+), 3 deletions(-)
> 
> Index: linux-2.6.16-rc2/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.16-rc2.orig/drivers/ieee1394/sbp2.c	2006-02-08 23:49:23.000000000 +0100
> +++ linux-2.6.16-rc2/drivers/ieee1394/sbp2.c	2006-02-11 22:03:54.000000000 +0100
> @@ -2423,7 +2423,7 @@ static void sbp2scsi_complete_command(st
>  	 */
>  	switch (scsi_status) {
>  	case SBP2_SCSI_STATUS_GOOD:
> -		SCpnt->result = DID_OK;
> +		SCpnt->result = DID_OK << 16;
>  		break;
>  
>  	case SBP2_SCSI_STATUS_BUSY:
> @@ -2433,7 +2433,7 @@ static void sbp2scsi_complete_command(st
>  
>  	case SBP2_SCSI_STATUS_CHECK_CONDITION:
>  		SBP2_DEBUG("SBP2_SCSI_STATUS_CHECK_CONDITION");
> -		SCpnt->result = CHECK_CONDITION << 1;
> +		SCpnt->result = CHECK_CONDITION << 1 | DID_OK << 16;
>  
>  		/*
>  		 * Debug stuff
> @@ -2467,7 +2467,7 @@ static void sbp2scsi_complete_command(st
>  	/*
>  	 * Take care of any sbp2 response data mucking here (RBC stuff, etc.)
>  	 */
> -	if (SCpnt->result == DID_OK) {
> +	if (SCpnt->result == DID_OK << 16) {
>  		sbp2_check_sbp2_response(scsi_id, SCpnt);
>  	}
>  
> @@ -2485,6 +2485,8 @@ static void sbp2scsi_complete_command(st
>  	 * If a unit attention occurs, return busy status so it gets
>  	 * retried... it could have happened because of a 1394 bus reset
>  	 * or hot-plug...
> +	 * XXX  DID_BUS_BUSY is actually a bad idea because it will defy
> +	 * the scsi layer's retry logic.
>  	 */
>  #if 0
>  	if ((scsi_status == SBP2_SCSI_STATUS_CHECK_CONDITION) &&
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



