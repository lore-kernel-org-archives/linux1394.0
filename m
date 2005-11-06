Message-ID: <436E4DF0.9060009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: check if fwhost is shutting down
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  6 10:42:10 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
>  static inline int sbp2util_node_is_available(struct scsi_id_instance_data *scsi_id)
>  {
> -	return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo;
> +	return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo &&
> +	       scsi_id->ne->host && !scsi_id->ne->host->is_shutdown;
>  }

I had this already in an earlier variant of the sbp2-unload/unplug patch 
but somehow thought it wasn't necessary. Perhaps I tricked myself during 
testing.

Also, what do you think: It is currently possible to unload a low-level 
driver while SBP-2 devices are connected and perhaps mounted. Should 
sbp2 somehow take a reference on the scsi_id->ne->host->device to make 
it impossible to unload the low-level driver as long as the scsi_id is 
in use?

Of course such a refcounting would not prevent a hot removal of a 
CardBus adapter, so the above patch is still necessary even with 
refcounting.
-- 
Stefan Richter
-=====-=-=-= =-== --==-
http://arcgraph.de/sr/



