From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] add locking to sbp2scsi_reset (merge from 2.6.13)
Message-ID: <20050709225046.GR29099@phunnypharm.org>
References: <200507092213.j69MDZ5Y018532@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507092213.j69MDZ5Y018532@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 15:51:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Applied.

On Sun, Jul 10, 2005 at 12:13:34AM +0200, Stefan Richter wrote:
> Taken from a patch by Jeff Garzik, committed to Linus' tree on June 17:
> allow sleeping in ->eh_device_reset_handler()
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: trunk/sbp2.c
> ===================================================================
> --- trunk/sbp2.c	(revision 1303)
> +++ trunk/sbp2.c	(working copy)
> @@ -2741,7 +2741,7 @@
>  /*
>   * Called by scsi stack when something has really gone wrong.
>   */
> -static int sbp2scsi_reset(struct scsi_cmnd *SCpnt)
> +static int __sbp2scsi_reset(struct scsi_cmnd *SCpnt)
>  {
>  	struct scsi_id_instance_data *scsi_id =
>  		(struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
> @@ -2756,6 +2756,18 @@
>  	return(SUCCESS);
>  }
>  
> +static int sbp2scsi_reset(struct scsi_cmnd *SCpnt)
> +{
> +	unsigned long flags;
> +	int rc;
> +
> +	spin_lock_irqsave(SCpnt->device->host->host_lock, flags);
> +	rc = __sbp2scsi_reset(SCpnt);
> +	spin_unlock_irqrestore(SCpnt->device->host->host_lock, flags);
> +
> +	return rc;
> +}
> +
>  static const char *sbp2scsi_info (struct Scsi_Host *host)
>  {
>          return "SCSI emulation for IEEE-1394 SBP-2 Devices";
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



