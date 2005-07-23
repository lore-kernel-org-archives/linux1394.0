From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] sbp2_remove(): let scsi highlevel shut down before SBP-2 logout
Message-ID: <20050723161013.GA20270@phunnypharm.org>
References: <42DAAD7A.50409@s5r6.in-berlin.de> <200507231535.j6NFZOgJ016339@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507231535.j6NFZOgJ016339@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 23 10:53:30 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Applied, thanks.

On Sat, Jul 23, 2005 at 05:35:23PM +0200, Stefan Richter wrote:
> Fixes a bug that can be triggered by
> # echo 1 > /sys/bus/ieee1394/devices/$GUID-$UD/ignore_driver
> and probably by "modprobe -r sbp2" too.
> 
> sbp2_remove() used to remove the scsi device and host after it logged
> out of the SBP-2 unit. But the scsi highlevel may send a few more
> commands from its shutdown functions. (Currently, only sd_mod provides
> a shutdown function.) Of course these commands fail after SBP-2 logout.
> Scsi aborts and resends them several times before giving up.
> 
> The patch reactivates the currently unused sdev member in
> struct scsi_id_instance_data, points it to the scsi device obtained by
> scsi_add_device(), and calls scsi_remove_device() before logout.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: sbp2.c
> ===================================================================
> --- sbp2.c	(revision 1315)
> +++ sbp2.c	(working copy)
> @@ -636,6 +636,10 @@
>  	ud = container_of(dev, struct unit_directory, device);
>  	scsi_id = ud->device.driver_data;
>  
> +	/* Trigger shutdown functions in scsi's highlevel. */
> +	if (scsi_id && scsi_id->sdev)
> +		scsi_remove_device(scsi_id->sdev);
> +
>  	sbp2_logout_device(scsi_id);
>  	sbp2_remove_device(scsi_id);
>  
> @@ -943,6 +947,7 @@
>  		SBP2_ERR("scsi_add_device failed");
>  		return PTR_ERR(sdev);
>  	}
> +	scsi_id->sdev = sdev;
>  	scsi_device_put(sdev);
>  
>  	return 0;
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



