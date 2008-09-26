Message-ID: <48DD6809.408@s5r6.in-berlin.de>
Date: Sat, 27 Sep 2008 00:54:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Patch] fix two resource allocation bugs in fw-cdev.c
References: <20080926203545.GD3935@redhat.com>
In-Reply-To: <20080926203545.GD3935@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Bug #1: the resource_handle used to number resources will eventually
> wrap, potentially resulting in two resources having the same handle.

OK.

> This will lead to a system crash when the wrong resource is freed.

I don't think so.  But if it would, the crashing code needed to be fixed 
too.

> A better fix for this bug would be to use the idr functions rather
> than keeping a linked list of resources.  I will include that in a
> future patch.
> 
> Bug #2: the release_client_resource() function does not check the type
> of the resource it is being asked to free.  Because the handle numbers
> can come directly from userspace, a malicious or buggy program may
> free resources that it shouldn't, possibly causing a program crash.

Causing itself to crash, yes.

> Signed-off-by: Jay Fenlason <fenlason@redhat.com>
> 
> --
> 
>  fw-cdev.c |   32 +++++++++++++++++++++++++-------
>  1 file changed, 25 insertions(+), 7 deletions(-)
> 
> diff -rup linux-2.6.26.noarch/drivers/firewire/fw-cdev.c linux-2.6.26.firewire/drivers/firewire/fw-cdev.c
> --- linux-2.6.26.noarch/drivers/firewire/fw-cdev.c	2008-09-22 14:56:02.000000000 -0400
> +++ linux-2.6.26.firewire/drivers/firewire/fw-cdev.c	2008-09-25 16:13:00.000000000 -0400
> @@ -77,7 +77,6 @@ struct client {
>  	u32 version;
>  	struct fw_device *device;
>  	spinlock_t lock;
> -	u32 resource_handle;
>  	struct list_head resource_list;
>  	struct list_head event_list;
>  	wait_queue_head_t wait;
> @@ -321,13 +320,32 @@ add_client_resource(struct client *clien
>  	unsigned long flags;
>  
>  	spin_lock_irqsave(&client->lock, flags);
> -	list_add_tail(&resource->link, &client->resource_list);
> -	resource->handle = client->resource_handle++;
> +	if (list_empty(&client->resource_list)
> +	    || list_first_entry(&client->resource_list,
> +				struct client_resource,
> +				link)->handle > 0) {
> +		resource->handle = 0;
> +		list_add(&resource->link, &client->resource_list);
> +	} else {
> +		struct client_resource *c_tmp, *c_tmp2;
> +
> +		c_tmp2 = NULL;
> +		list_for_each_entry(c_tmp, &client->resource_list,
> +				    link) {
> +			if (c_tmp2 && c_tmp->handle != c_tmp2->handle+1)
> +				break;
> +			c_tmp2 = c_tmp;
> +		}
> +		BUG_ON(c_tmp2 == NULL);
> +		resource->handle = c_tmp2->handle+1;
> +		list_add(&resource->link, &c_tmp2->link);
> +	}
>  	spin_unlock_irqrestore(&client->lock, flags);
>  }
>  

OK.  ("c_tmp" and "c_tmp2" could be called "next" and "prev" instead, 
and the BUG_ON is unnecessary.)

>  static int
>  release_client_resource(struct client *client, u32 handle,
> +			void (*func)(struct client *client, struct client_resource *r),
>  			struct client_resource **resource)
>  {
>  	struct client_resource *r;
> @@ -335,7 +353,7 @@ release_client_resource(struct client *c
>  
>  	spin_lock_irqsave(&client->lock, flags);
>  	list_for_each_entry(r, &client->resource_list, link) {
> -		if (r->handle == handle) {
> +		if (r->handle == handle && r->release == func) {
>  			list_del(&r->link);
>  			break;
>  		}
> @@ -555,7 +573,7 @@ static int ioctl_deallocate(struct clien
>  {
>  	struct fw_cdev_deallocate *request = buffer;
>  
> -	return release_client_resource(client, request->handle, NULL);
> +	return release_client_resource(client, request->handle, release_address_handler, NULL);
>  }
[...]

Although I suggested that check myself, I now think we don't need it. 
Also, it would get in the way if we want to use FW_CDEV_IOC_DEALLOCATE 
as a general-purpose deallocation ioctl.
-- 
Stefan Richter
-=====-==--- =--= ==-=-
http://arcgraph.de/sr/



