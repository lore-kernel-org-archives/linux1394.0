From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: did not clean up after scsi_add_device() failed
Message-ID: <20051213040607.GS19441@conscoop.ottawa.on.ca>
References: <200512111826.jBBIQKkq013475@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200512111826.jBBIQKkq013475@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 20:08:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Sun, Dec 11, 2005 at 07:25:53PM +0100, Stefan Richter wrote:
> sbp2: did not clean up after scsi_add_device() failed
> 
> If scsi_add_device() at the end of sbp2_start_device() fails, e.g. due to
> transport errors during SCSI inquiry, sbp2 needs to log out of the device
> and release all associated resources.

Applied, thanks.

Jody

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> --- linux/drivers/ieee1394-16/sbp2.c	2005-12-11 02:38:06.000000000 +0100
> +++ linux/drivers/ieee1394/sbp2.c	2005-12-11 19:11:01.000000000 +0100
> @@ -964,6 +964,8 @@ alloc_fail:
>  	error = scsi_add_device(scsi_id->scsi_host, 0, scsi_id->ud->id, 0);
>  	if (error) {
>  		SBP2_ERR("scsi_add_device failed");
> +		sbp2_logout_device(scsi_id);
> +		sbp2_remove_device(scsi_id);
>  		return error;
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
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



