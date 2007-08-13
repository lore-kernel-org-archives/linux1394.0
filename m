Subject: Re: [PATCH] firewire: fw-sbp2: use an own workqueue (fix system
	responsiveness)
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <tkrat.8dd1725da3e1a3b8@s5r6.in-berlin.de>
References: <tkrat.128b6cd04d78e9ad@s5r6.in-berlin.de>
	<tkrat.b88a935a93c51396@s5r6.in-berlin.de>
	<tkrat.ac7ba17e2d67f7b0@s5r6.in-berlin.de>
	<tkrat.8dd1725da3e1a3b8@s5r6.in-berlin.de>
Date: Mon, 13 Aug 2007 10:21:32 -0400
Message-Id: <1187014892.15809.1.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2007-08-12 at 13:29 +0200, Stefan Richter wrote:
> Firewire-sbp2 did very uncooperative things in the kernel's shared
> workqueue:  Sleeping until reception of management status from the
> target for up to 2 seconds, and performing SCSI inquiry and all of the
> setup of SCSI command set drivers via scsi_add_device.  If there were
> transient or permanent error conditions, this caused long blockage of
> the kernel's events process, noticeable e.g. by blocked keyboard input.
> 
> We now allocate a workqueue process exclusive to fw-sbp2.  As a side
> effect, this also increases parallelism of fw-sbp2's login and reconnect
> work versus fw-core's device discovery and device update work which is
> performed in the shared workqueue.

Yes, nice work.  Much simpler than I thought it would be (not really
sure what I was thinking).  I like it.

Signed-off-by: Kristian Høgsberg <krh@redhat.com>

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/fw-sbp2.c |   17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
> 
> Index: linux/drivers/firewire/fw-sbp2.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-sbp2.c
> +++ linux/drivers/firewire/fw-sbp2.c
> @@ -39,6 +39,7 @@
>  #include <linux/string.h>
>  #include <linux/stringify.h>
>  #include <linux/timer.h>
> +#include <linux/workqueue.h>
>  
>  #include <scsi/scsi.h>
>  #include <scsi/scsi_cmnd.h>
> @@ -594,6 +595,8 @@ static void sbp2_release_target(struct k
>  	scsi_host_put(shost);
>  }
>  
> +static struct workqueue_struct *sbp2_wq;
> +
>  static void sbp2_reconnect(struct work_struct *work);
>  
>  static void sbp2_login(struct work_struct *work)
> @@ -616,7 +619,8 @@ static void sbp2_login(struct work_struc
>  	if (sbp2_send_management_orb(lu, node_id, generation,
>  				SBP2_LOGIN_REQUEST, lu->lun, &response) < 0) {
>  		if (lu->retries++ < 5) {
> -			schedule_delayed_work(&lu->work, DIV_ROUND_UP(HZ, 5));
> +			queue_delayed_work(sbp2_wq, &lu->work,
> +					   DIV_ROUND_UP(HZ, 5));
>  		} else {
>  			fw_error("failed to login to %s LUN %04x\n",
>  				 unit->device.bus_id, lu->lun);
> @@ -831,7 +835,7 @@ static int sbp2_probe(struct device *dev
>  	 * work.
>  	 */
>  	list_for_each_entry(lu, &tgt->lu_list, link)
> -		if (schedule_delayed_work(&lu->work, 0))
> +		if (queue_delayed_work(sbp2_wq, &lu->work, 0))
>  			kref_get(&tgt->kref);
>  	return 0;
>  
> @@ -875,7 +879,7 @@ static void sbp2_reconnect(struct work_s
>  			lu->retries = 0;
>  			PREPARE_DELAYED_WORK(&lu->work, sbp2_login);
>  		}
> -		schedule_delayed_work(&lu->work, DIV_ROUND_UP(HZ, 5));
> +		queue_delayed_work(sbp2_wq, &lu->work, DIV_ROUND_UP(HZ, 5));
>  		return;
>  	}
>  
> @@ -905,7 +909,7 @@ static void sbp2_update(struct fw_unit *
>  	 */
>  	list_for_each_entry(lu, &tgt->lu_list, link) {
>  		lu->retries = 0;
> -		if (schedule_delayed_work(&lu->work, 0))
> +		if (queue_delayed_work(sbp2_wq, &lu->work, 0))
>  			kref_get(&tgt->kref);
>  	}
>  }
> @@ -1300,12 +1304,17 @@ MODULE_ALIAS("sbp2");
>  
>  static int __init sbp2_init(void)
>  {
> +	sbp2_wq = create_singlethread_workqueue(KBUILD_MODNAME);
> +	if (!sbp2_wq)
> +		return -ENOMEM;
> +
>  	return driver_register(&sbp2_driver.driver);
>  }
>  
>  static void __exit sbp2_cleanup(void)
>  {
>  	driver_unregister(&sbp2_driver.driver);
> +	destroy_workqueue(sbp2_wq);
>  }
>  
>  module_init(sbp2_init);
> 




