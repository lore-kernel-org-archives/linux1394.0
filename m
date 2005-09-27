From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH linux1394-svn] sbp2 SVN vs Linus differences: hotunplug update
Message-ID: <20050927171955.GE8095@conscoop.ottawa.on.ca>
References: <20050922233248.GD1114@conscoop.ottawa.on.ca> <200509230027.j8N0R3LN013750@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200509230027.j8N0R3LN013750@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 27 10:22:28 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

On Fri, Sep 23, 2005 at 02:26:39AM +0200, Stefan Richter wrote:

> The following patch updates the hot-unplug and module removal fixes that were
> already committed to linux1394's repo to the version that was submitted
> to mainline. In particular, it changes how the scsi_device pointer is
> obtained, and it slightly optimizes and cleans up the abort and reset EH
> callbacks.

Looks good to me.  Should I apply this to SVN?

Cheers,
Jody


> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> --- trunk/sbp2.c.orig	2005-08-15 22:27:57.000000000 +0200
> +++ trunk/sbp2.c	2005-09-23 02:07:11.000000000 +0200
> @@ -600,6 +600,14 @@ static void sbp2util_mark_command_comple
>  	spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock, flags);
>  }
>  
> +/*
> + * Is scsi_id valid? Is the 1394 node still present?
> + */
> +static inline int sbp2util_node_is_available(struct scsi_id_instance_data *scsi_id)
> +{
> +	return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo;
> +}
> +
>  
>  
>  /*********************************************
> @@ -635,18 +643,22 @@ static int sbp2_remove(struct device *de
>  {
>  	struct unit_directory *ud;
>  	struct scsi_id_instance_data *scsi_id;
> +	struct scsi_device *sdev;
>  
>  	SBP2_DEBUG("sbp2_remove");
>  
>  	ud = container_of(dev, struct unit_directory, device);
>  	scsi_id = ud->device.driver_data;
> +	if (!scsi_id)
> +		return 0;
>  
>  	/* Trigger shutdown functions in scsi's highlevel. */
> -	if (scsi_id) {
> -		if (scsi_id->scsi_host)
> -			scsi_unblock_requests(scsi_id->scsi_host);
> -		if (scsi_id->sdev)
> -			scsi_remove_device(scsi_id->sdev);
> +	if (scsi_id->scsi_host)
> +		scsi_unblock_requests(scsi_id->scsi_host);
> +	sdev = scsi_id->sdev;
> +	if (sdev) {
> +		scsi_id->sdev = NULL;
> +		scsi_remove_device(sdev);
>  	}
>  
>  	sbp2_logout_device(scsi_id);
> @@ -802,7 +814,7 @@ static void sbp2_host_reset(struct hpsb_
>  static int sbp2_start_device(struct scsi_id_instance_data *scsi_id)
>  {
>  	struct sbp2scsi_host_info *hi = scsi_id->hi;
> -	struct scsi_device *sdev;
> +	int error;
>  
>  	SBP2_DEBUG("sbp2_start_device");
>  
> @@ -951,13 +963,11 @@ alloc_fail:
>  	sbp2_max_speed_and_size(scsi_id);
>  
>  	/* Add this device to the scsi layer now */
> -	sdev = scsi_add_device(scsi_id->scsi_host, 0, scsi_id->ud->id, 0);
> -	if (IS_ERR(sdev)) {
> +	error = scsi_add_device(scsi_id->scsi_host, 0, scsi_id->ud->id, 0);
> +	if (error) {
>  		SBP2_ERR("scsi_add_device failed");
> -		return PTR_ERR(sdev);
> +		return error;
>  	}
> -	scsi_id->sdev = sdev;
> -	scsi_device_put(sdev);
>  
>  	return 0;
>  }
> @@ -2323,12 +2333,7 @@ static int sbp2scsi_queuecommand(struct 
>  
>  	SBP2_DEBUG("sbp2scsi_queuecommand");
>  
> -	/*
> -	 * There is no device in this slot, node was detached,
> -	 * or 1394 host adapter is being removed.
> -	 */
> -	if (!scsi_id || !scsi_id->ne || scsi_id->ne->in_limbo ||
> -	    !scsi_id->ne->host || scsi_id->ne->host->is_shutdown)
> +	if (!sbp2util_node_is_available(scsi_id))
>  		goto done;
>  
>  	hi = scsi_id->hi;
> @@ -2526,7 +2531,14 @@ static void sbp2scsi_complete_command(st
>  }
>  
>  
> -static int sbp2scsi_slave_configure (struct scsi_device *sdev)
> +static int sbp2scsi_slave_alloc(struct scsi_device *sdev)
> +{
> +	((struct scsi_id_instance_data *)sdev->host->hostdata[0])->sdev = sdev;
> +	return 0;
> +}
> +
> +
> +static int sbp2scsi_slave_configure(struct scsi_device *sdev)
>  {
>  	blk_queue_dma_alignment(sdev->request_queue, (512 - 1));
>  	sdev->use_10_for_rw = 1;
> @@ -2535,6 +2547,13 @@ static int sbp2scsi_slave_configure (str
>  }
>  
>  
> +static void sbp2scsi_slave_destroy(struct scsi_device *sdev)
> +{
> +	((struct scsi_id_instance_data *)sdev->host->hostdata[0])->sdev = NULL;
> +	return;
> +}
> +
> +
>  /*
>   * Called by scsi stack when something has really gone wrong.  Usually
>   * called when a command has timed-out for some reason.
> @@ -2549,7 +2568,7 @@ static int sbp2scsi_abort(struct scsi_cm
>  	SBP2_ERR("aborting sbp2 command");
>  	scsi_print_command(SCpnt);
>  
> -	if (scsi_id) {
> +	if (sbp2util_node_is_available(scsi_id)) {
>  
>  		/*
>  		 * Right now, just return any matching command structures
> @@ -2586,31 +2605,24 @@ static int sbp2scsi_abort(struct scsi_cm
>  /*
>   * Called by scsi stack when something has really gone wrong.
>   */
> -static int __sbp2scsi_reset(struct scsi_cmnd *SCpnt)
> +static int sbp2scsi_reset(struct scsi_cmnd *SCpnt)
>  {
>  	struct scsi_id_instance_data *scsi_id =
>  		(struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
> +	unsigned long flags;
>  
>  	SBP2_ERR("reset requested");
>  
> -	if (scsi_id) {
> +	spin_lock_irqsave(SCpnt->device->host->host_lock, flags);
> +
> +	if (sbp2util_node_is_available(scsi_id)) {
>  		SBP2_ERR("Generating sbp2 fetch agent reset");
>  		sbp2_agent_reset(scsi_id, 0);
>  	}
>  
> -	return(SUCCESS);
> -}
> -
> -static int sbp2scsi_reset(struct scsi_cmnd *SCpnt)
> -{
> -	unsigned long flags;
> -	int rc;
> -
> -	spin_lock_irqsave(SCpnt->device->host->host_lock, flags);
> -	rc = __sbp2scsi_reset(SCpnt);
>  	spin_unlock_irqrestore(SCpnt->device->host->host_lock, flags);
>  
> -	return rc;
> +	return SUCCESS;
>  }
>  
>  static const char *sbp2scsi_info (struct Scsi_Host *host)
> @@ -2658,7 +2670,9 @@ static struct scsi_host_template scsi_dr
>  	.eh_device_reset_handler =	sbp2scsi_reset,
>  	.eh_bus_reset_handler =		sbp2scsi_reset,
>  	.eh_host_reset_handler =	sbp2scsi_reset,
> +	.slave_alloc =			sbp2scsi_slave_alloc,
>  	.slave_configure =		sbp2scsi_slave_configure,
> +	.slave_destroy =		sbp2scsi_slave_destroy,
>  	.this_id =			-1,
>  	.sg_tablesize =			SG_ALL,
>  	.use_clustering =		ENABLE_CLUSTERING,
> 
> 

-- 



