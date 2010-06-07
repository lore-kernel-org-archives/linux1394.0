Message-ID: <4C0D7B33.6070700@s5r6.in-berlin.de>
Date: Tue, 08 Jun 2010 01:05:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] GET_REQUEST_INFO ioctl
References: <20100607213205.GA1109@redhat.com>
In-Reply-To: <20100607213205.GA1109@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> This adds support for an ioctl to get additional information about an
> incoming request from a remote device.  This also includes fixes for
> the "responses get sent to the wrong card" bug that I posted about
> earlier.  It still has no locking to prevent a card from being removed
> while an incoming request is active on it.

The response fix and the new ioctl should be committed separately.
(That's a hint to the committer, but also a hint to the author.)

[...]
> --- old/include/linux/firewire-cdev.h	2010-06-07 12:31:34.000000000 -0400
> +++ new/include/linux/firewire-cdev.h	2010-06-07 17:16:51.000000000 -0400
> @@ -255,6 +255,7 @@
>  
>  /* available since kernel version 2.6.34 */
>  #define FW_CDEV_IOC_GET_CYCLE_TIMER2   _IOWR('#', 0x14, struct fw_cdev_get_cycle_timer2)
> +#define FW_CDEV_IOC_GET_REQUEST_INFO   _IOWR('#', 0x15, struct fw_cdev_get_request_info)
>  
>  /*
>   * FW_CDEV_VERSION History
> @@ -698,4 +699,32 @@
>  	__u32 speed;
>  };
>  
> +/**
> + * struct fw_cdev_get_request_info - get info about an incoming request
> + * @handle:	Handle of the request to get info on
> + * @source_card:	card that the request was received on
> + * @source_generation:	generation of the request on the source device
> + * @source_node_id:		node_id of the remote device
> + * @speed:	Speed the request was received at
> + * @destination_node_id:	node_id of the local node
> + *
> + * The %FW_CDEV_IOC_GET_REQUEST_INFO ioctl gets information about an
> + * incoming request that for which the client has received a
> + * %FW_CDEV_EVENT_REQUEST event but has not yet done a
> + * %%FW_CDEV_IOC_SEND_RESPONSE ioctl.  The auxiliary information returned here
> + * may be needed to perform additional communication with the remote device.
> + * (for example, if the incoming request was an FCP request), the client
> + * needs to do a SEND_REQUEST to the FCP_RESPONSE region on the remote
> + * device in order to respond.  It is the application's responsibility to
> + * open the appropriate /dev/fw* entry for the remote device.
> + */
> +struct fw_cdev_get_request_info {
> +	__u32 handle;
> +	__u32 source_card;
> +	__u32 source_generation;
> +	__u32 source_node_id;
> +	__u32 speed;
> +	__u32 destination_node_id;
> +};

Why fw_cdev_get_request_info.speed field?  The client can't do anything
useful with it, can it?

(I should remove fw_address_callback_t's speed argument; none of the
providers of such callbacks use it.)

Why destination_node_id?  It is also seen as
fw_cdev_get_info.bus_reset->local_node_id of the get-info ioctl when the
remote node's device file is looked up.  Or if you already have that
file open, it is in its last bus reset event.

[...]
> --- old/drivers/firewire/core-cdev.c	2010-06-07 14:56:00.000000000 -0400
> +++ new/drivers/firewire/core-cdev.c	2010-06-07 16:59:41.000000000 -0400
> @@ -110,6 +110,11 @@

Please configure the utility that generates the diffs to make use of the
fine -p option.  Makes the diffs much easier to read.

>  	struct fw_request *request;
>  	void *data;
>  	size_t length;
> +	struct fw_card *card;
> +	__u32 generation;
> +	__u32 source_node_id;
> +	__u32 speed;
> +	__u32 destination_node_id;
>  };

u32, not __u32.   Or straight int actually.   On the other hand, that's
all in request.

[...]
> +static int ioctl_get_request_info(struct client *client, union ioctl_arg *arg)
> +{
> +	struct fw_cdev_get_request_info *a = &arg->get_request_info;
> +	struct client_resource *resource;
> +	struct inbound_transaction_resource *r;
> +	int ret = 0;
> +
> +	/*
> +	 * We can't call release_client_resource() here, so duplicate some
> +	 * of its logic
> +	 */
> +	spin_lock_irq(&client->lock);
> +	if (client->in_shutdown)
> +		resource = NULL;
> +	else
> +		resource = idr_find(&client->resource_idr, a->handle);
> +
> +	if (!(resource && resource->release == release_request)) {
> +		ret = -EINVAL;
> +		goto done;
> +	}
> +	r = container_of(resource, struct inbound_transaction_resource,
> +			 resource);
> +	a->source_card = r->card->index;
> +	a->source_generation = r->generation;
> +	a->source_node_id = r->source_node_id;
> +	a->speed = r->speed;
> +	a->destination_node_id = r->destination_node_id;
> + done:
> +	spin_unlock_irq(&client->lock);
> +	return ret;
> +}

OK, looks simple enough.  But I will check how that looks like if an
event rather than an ioctl is used.
-- 
Stefan Richter
-=====-==-=- -==- -=---
http://arcgraph.de/sr/



