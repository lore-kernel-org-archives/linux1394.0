From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] remove locking from sbp2scsi_complete_command (merge from 2.6.13)
Message-ID: <20050709211848.GP29099@phunnypharm.org>
References: <200507092111.j69LBW5Y014611@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507092111.j69LBW5Y014611@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 14:19:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Applied. Thanks for all the patches thus far.

On Sat, Jul 09, 2005 at 11:11:32PM +0200, Stefan Richter wrote:
> Taken from a patch by James Bottomley from May, submitted to Linus' tree
> by Jeff Garzik on June 17:
> "The SCSI ->done() hook should not be called from inside a spinlock."
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: trunk/sbp2.c
> ===================================================================
> --- trunk/sbp2.c	(revision 1301)
> +++ trunk/sbp2.c	(working copy)
> @@ -2580,8 +2580,6 @@
>  				      u32 scsi_status, struct scsi_cmnd *SCpnt,
>  				      void (*done)(struct scsi_cmnd *))
>  {
> -	unsigned long flags;
> -
>  	SBP2_DEBUG("sbp2scsi_complete_command");
>  
>  	/*
> @@ -2680,11 +2678,7 @@
>  	/*
>  	 * Tell scsi stack that we're done with this command
>  	 */
> -	spin_lock_irqsave(scsi_id->scsi_host->host_lock,flags);
>  	done (SCpnt);
> -	spin_unlock_irqrestore(scsi_id->scsi_host->host_lock,flags);
> -
> -	return;
>  }
>  
>  
> 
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



