From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: better check of transfer direction (protects from panic or oops)
Message-ID: <20051209171922.GW19441@conscoop.ottawa.on.ca>
References: <200512082144.jB8Li6Ul022982@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200512082144.jB8Li6Ul022982@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  9 09:22:30 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>, Andrew de Quincey <adq@lidskialf.net>

On Thu, Dec 08, 2005 at 10:42:02PM +0100, Stefan Richter wrote:
> sbp2: better check of transfer direction (protects from panic or oops)
> 
> Move transfer direction check in sbp2_create_command_orb() up a bit to catch
> more error cases.  Now we log an error note and proceed happily instead of a
> kernel panic or oops.  Debugging and original variant of the patch by Andrew
> de Quincey.

Do you still want this if Jens' patch is applied to the SCSI subsystem?
Extra checks are nice, but extra code is not :)  It's up to you...

Cheers,
Jody


> Problem became apparent when iPods were to be ejected:
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=113399994920181
> http://marc.theaimsgroup.com/?l=linux1394-user&m=112152701817435
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Cc: Ben Collins <bcollins@debian.org>
> Cc: Andrew de Quincey <adq@lidskialf.net>
> 
> ---
>  drivers/ieee1394/sbp2.c |   24 ++++++++++++++----------
>  1 files changed, 14 insertions(+), 10 deletions(-)
> 
> --- linux/drivers/ieee1394.orig/sbp2.c	2005-11-24 23:10:21.000000000 +0100
> +++ linux/drivers/ieee1394/sbp2.c	2005-12-08 22:06:49.000000000 +0100
> @@ -1785,6 +1785,20 @@ static int sbp2_create_command_orb(struc
>  	}
>  
>  	/*
> +	 * Sanity check, in case we got a bogus direction from upper layers
> +	 * or if sbp2scsi_direction_table is inadequate.
> +	 */
> +	if (orb_direction != ORB_DIRECTION_NO_DATA_TRANSFER &&
> +	    scsi_request_bufflen == 0) {
> +		SBP2_ERR("Transfer direction is \"%s\" but request buffer "
> +			 "length is 0. This is a bug! Enforcing transfer "
> +			 "direction DMA_NONE",
> +			 orb_direction == ORB_DIRECTION_WRITE_TO_MEDIA ?
> +			 "out" : "in");
> +		orb_direction = ORB_DIRECTION_NO_DATA_TRANSFER;
> +	}
> +
> +	/*
>  	 * Set-up our pagetable stuff... unfortunately, this has become
>  	 * messier than I'd like. Need to clean this up a bit.   ;-)
>  	 */
> @@ -1900,16 +1914,6 @@ static int sbp2_create_command_orb(struc
>  			command_orb->misc |= ORB_SET_DATA_SIZE(scsi_request_bufflen);
>  			command_orb->misc |= ORB_SET_DIRECTION(orb_direction);
>  
> -			/*
> -			 * Sanity, in case our direction table is not
> -			 * up-to-date
> -			 */
> -			if (!scsi_request_bufflen) {
> -				command_orb->data_descriptor_hi = 0x0;
> -				command_orb->data_descriptor_lo = 0x0;
> -				command_orb->misc |= ORB_SET_DIRECTION(1);
> -			}
> -
>  		} else {
>  			/*
>  			 * Need to turn this into page tables, since the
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



