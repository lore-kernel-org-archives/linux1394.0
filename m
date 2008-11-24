Message-ID: <492AEED8.9030102@s5r6.in-berlin.de>
Date: Mon, 24 Nov 2008 19:13:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: us an idr rather than a linked list for
	resources
References: <20081124163728.GA5826@redhat.com>
In-Reply-To: <20081124163728.GA5826@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> As mentioned in the comments, there is a theoretical problem with this
> code if someone manages to allocate 2^31 resources on a 32-bit
> machine, or 2^32+1 resources on a 64+-bit machine.  Since the
> linked-list implementation would have become unusably slow long before
> then, this is not a practical problem.

add_client_resource() should fail if the ID becomes too big.

>  static int
>  release_client_resource(struct client *client, u32 handle,
> +			client_resource_releaser release,
>  			struct client_resource **resource)
>  {
>  	struct client_resource *r;
>  	unsigned long flags;
>  
>  	spin_lock_irqsave(&client->lock, flags);
> -	list_for_each_entry(r, &client->resource_list, link) {
> -		if (r->handle == handle) {
> -			list_del(&r->link);
> -			break;
> -		}
> -	}
> +	r = idr_find(&client->resources, handle);
> +	if (r && r->release == release)
> +		idr_remove(&client->resources, handle);
>  	spin_unlock_irqrestore(&client->lock, flags);
>  
> -	if (&r->link == &client->resource_list)
> +	if (r == NULL || r->release != release)
>  		return -EINVAL;
>  
>  	if (resource)

There is a theoretical race here if two threads call a release ioctl.
I will fix this up as

	spin_lock_irqsave(&client->lock, flags);
	r = idr_find(&client->resources, handle);
	if (r && r->release == release)
		idr_remove(&client->resources, handle);
	else
		r = NULL;
	spin_unlock_irqrestore(&client->lock, flags);

	if (!r)
		return -EINVAL;


> @@ -992,8 +1032,20 @@ static int fw_device_op_release(struct i
>  	if (client->iso_context)
>  		fw_iso_context_destroy(client->iso_context);
>  
> -	list_for_each_entry_safe(r, next_r, &client->resource_list, link)
> -		r->release(client, r);
> +	/*
> +	 * We can't use idr_for_each here because the release function
> +	 * may free the handle on us, which isn't allowed during an idr_for_each
> +	 * call.  So fake it with a loop.
> +	 * FIXME: this will hang if 2^32 handles are allocated.
> +	 */
> +	handle = 0;
> +	do {
> +		r = idr_find(&client->resources, handle);
> +		if (r)
> +			r->release(client, r);
> +		handle++;
> +	} while (handle <= client->max_handle);
> +	idr_destroy(&client->resources);
>  
>  	/*
>  	 * FIXME: We should wait for the async tasklets to stop

idr_for_each() may very well call r->release() and thus free memory
associated with pointers which are stored in the IDR tree.  The pointers
are then invalid, but that's no problem in fw_device_op_release().  You
only must not modify the IDR tree itself during the idr_for_each().

I think there is another race here:  fw_device_op_release() may race
with transaction completions.  I.e. you have to hold client->lock while
you release all resources (or at least all transaction resources).
-- 
Stefan Richter
-=====-==--- =-== ==---
http://arcgraph.de/sr/



