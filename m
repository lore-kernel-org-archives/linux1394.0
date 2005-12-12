From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ieee1394: run high-level updates before high-level probes
Message-ID: <20051213040526.GR19441@conscoop.ottawa.on.ca>
References: <200512102035.jBAKZL0o014785@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200512102035.jBAKZL0o014785@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 20:08:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dave Cinege <dcinege-mlists@psychosis.com>

On Sat, Dec 10, 2005 at 09:35:05PM +0100, Stefan Richter wrote:
> ieee1394: run high-level updates before high-level probes
> 
> After a bus reset, let nodemgr call high-level update hooks first for nodes
> which do not need to be probed.  The main benefit is for a bus with more
> than one SBP-2 device:  SBP-2 reconnects will be performed before SBP-2
> logins, thus have a much higher chance to succeed, and their SCSI devices
> will not be blocked much longer than necessary.  This was demonstrated for
> Linux 2.4 by Dave Cinege a while ago.
> 
> A better approach would be to perform time-consuming probes in parallel by a
> subthread.  I actually plan to implement this for sbp2 but it may take a
> while to get that done and tested.  Until then, this tweak is a huge
> improvement for users with multiple SBP-2 devices.

Applied, thanks.

Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> ---
> Ignore this patch if you want to wait for the better implementation.
> 
>  drivers/ieee1394/nodemgr.c |   20 +++++++++++++++++---
>  1 files changed, 17 insertions(+), 3 deletions(-)
> 
> --- linux/drivers/ieee1394-14/nodemgr.c	2005-12-10 13:17:18.000000000 +0100
> +++ linux/drivers/ieee1394/nodemgr.c	2005-12-10 21:21:22.000000000 +0100
> @@ -1407,14 +1407,28 @@ static void nodemgr_node_probe(struct ho
>  	struct hpsb_host *host = hi->host;
>  	struct class *class = &nodemgr_ne_class;
>  	struct class_device *cdev;
> +	struct node_entry *ne;
>  
>  	/* Do some processing of the nodes we've probed. This pulls them
>  	 * into the sysfs layer if needed, and can result in processing of
>  	 * unit-directories, or just updating the node and it's
> -	 * unit-directories. */
> +	 * unit-directories.
> +	 *
> +	 * Run updates before probes. Usually, updates are time-critical
> +	 * while probes are time-consuming. (Well, those probes need some
> +	 * improvement...) */
> +
>  	down_read(&class->subsys.rwsem);
> -	list_for_each_entry(cdev, &class->children, node)
> -		nodemgr_probe_ne(hi, container_of(cdev, struct node_entry, class_dev), generation);
> +	list_for_each_entry(cdev, &class->children, node) {
> +		ne = container_of(cdev, struct node_entry, class_dev);
> +		if (!ne->needs_probe)
> +			nodemgr_probe_ne(hi, ne, generation);
> +	}
> +	list_for_each_entry(cdev, &class->children, node) {
> +		ne = container_of(cdev, struct node_entry, class_dev);
> +		if (ne->needs_probe)
> +			nodemgr_probe_ne(hi, ne, generation);
> +	}
>          up_read(&class->subsys.rwsem);
>  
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



