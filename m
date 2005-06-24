From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 slab corruption
Message-ID: <20050624201000.GC10723@phunnypharm.org>
References: <orhdg161i0.fsf@livre.redhat.lsd.ic.unicamp.br> <42BC65BE.1090104@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42BC65BE.1090104@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 24 13:11:35 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Done.

On Fri, Jun 24, 2005 at 09:57:50PM +0200, Stefan Richter wrote:
> Alexandre Oliva wrote on 2005-06-14:
> ...
> >https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=158424
> >
> >The problem is caused by sbp2's use of scsi_host->hostdata[0] to hold
> >a scsi_id, without explicitly requesting space for it.
> 
> Could somebody apply Alexandre's patch to the Subversion repo? Thanks.
> -- 
> Stefan Richter
> -=====-=-=-= -==- ==---
> http://arcgraph.de/sr/

> --- drivers/ieee1394/sbp2.c~	2005-05-29 14:00:06.000000000 -0300
> +++ drivers/ieee1394/sbp2.c	2005-05-29 20:04:07.000000000 -0300
> @@ -745,7 +745,8 @@
>  	list_add_tail(&scsi_id->scsi_list, &hi->scsi_ids);
>  
>  	/* Register our host with the SCSI stack. */
> -	scsi_host = scsi_host_alloc(&scsi_driver_template, 0);
> +	scsi_host = scsi_host_alloc(&scsi_driver_template,
> +				    sizeof (unsigned long));
>  	if (!scsi_host) {
>  		SBP2_ERR("failed to register scsi host");
>  		goto failed_alloc;


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



