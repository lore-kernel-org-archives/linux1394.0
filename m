Date: Wed, 24 Sep 2008 01:44:32 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] v3: add support for ISO resource management
In-Reply-To: <48D7F28A.1000600@s5r6.in-berlin.de>
Message-ID: <tkrat.646c3172b698c390@s5r6.in-berlin.de>
References: <20080909205955.GB3954@redhat.com>
	<48D7F28A.1000600@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

I wrote:
> Jay Fenlason wrote on 2008-09-09:
>> +#define FW_CDEV_IOC_ALLOCATE_RESOURCE	_IOW('#', 0x0e, struct fw_cdev_resource_request)
>> +#define FW_CDEV_IOC_FREE_RESOURCE	_IOW('#', 0x0f, struct fw_cdev_resource_handle)
>> +#define FW_CDEV_IOC_QUERY_RESOURCE	_IOW('#', 0x10, struct fw_cdev_resource_handle)
[...]
> IMO the _QUERY_RESOURCE ioctl is superfluous.  We also don't have a 
> similar query ioctl for address range allocations, config ROM 
> descriptors, or isochronous contexts, nor would we need any one of 
> those.  Userspace can be assumed to implement its own bookkeeping as far 
> as it needs to.

Jay told me that he generally likes to be able to query a state which he
can change.  He didn't convince me though because the Allocate and Free
ioctls make the state known to the client as well.

[...]
>> +static int
>> +ioctl_allocate_resource(struct client *client, void *buffer)
[...]
>> +	spin_lock_irqsave(&client->lock, flags);
>> +	/* Find a free handle number */
>> +	if (list_empty(&client->iso_resource_list)
>> +	    || list_first_entry(&client->iso_resource_list,
>> +				struct client_iso_resource,
>> +				iso_resource_list)->handle > 0) {
>> +		c->handle = 0;
>> +		list_add(&c->iso_resource_list, &client->iso_resource_list);
>> +	} else {
>> +		struct client_iso_resource *c_tmp, *c_tmp2;
>> +
>> +		c_tmp2 = NULL;
>> +		list_for_each_entry(c_tmp, &client->iso_resource_list,
>> +				    iso_resource_list) {
>> +			if (c_tmp2 && c_tmp->handle != c_tmp2->handle+1)
>> +					break;
>> +			c_tmp2 = c_tmp;
>> +		}
>> +		BUG_ON(c_tmp2 == NULL);
>> +		c->handle = c_tmp2->handle+1;
>> +		list_add(&c->iso_resource_list, &c_tmp2->iso_resource_list);
>> +	}
> 
> As mentioned, the whole if/else section can AFAICS be simplified to
> 
> 	list_add_tail(&resource->link /* or whatever */,
> 		      &client->iso_resource_list);
> 	c->handle = client->resource_handle++;

Jay said that there may be long-running isochronous data acquisition
programs that use this ioctl more than four million times.  He also said
that they may call the alloc and free ioctls more than four million
times in patterns which make it impossible to simplify the handle
allocator (e.g. simply pick a handle that is bigger than the biggest
held one).

For that kind of purposes, the idr API could provide the ID and replace
the linked list.  Using the idr API comes with its own little overhead
though, e.g. adds a failure path to be handled to
ioctl_allocate_resource, so I suppose I'll let Jay have his way.
-- 
Stefan Richter
-=====-==--- =--= ==---
http://arcgraph.de/sr/




