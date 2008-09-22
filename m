Message-ID: <48D7F28A.1000600@s5r6.in-berlin.de>
Date: Mon, 22 Sep 2008 21:31:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] v3: add support for ISO resource management
References: <20080909205955.GB3954@redhat.com>
In-Reply-To: <20080909205955.GB3954@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote on 2008-09-09:
> Here's a third version of the resource management patch.

Thanks again for the work.

Nobody else commented yet, so I conclude that everybody likes your 
patch, or those who don't are even busier than I.

> This is against the Fedora Rawhide kernel 2.6.27-0.314.rc5.git9.fc10.i686
> 
> Checkpatch.pl only complains about the ioctls in firewire-cdev.h being
> over 80 columns, and I don't want to fix them without fixing all the
> others too.

The 80 columns rule is for readability.  If a longer line is more 
readable than a wrapped one, leave it longer.  I think these ioctl 
#define lines are better left that long.

> This is closer in design to the first version than the second.
> Requests are async, with an event that says whether the (de)allocation
> was successful.  After a bus reset, the program will receive a
> RESOURCE_AVAILABLE or RESOURCE_UNAVAILABLE event as soon as the kernel
> knows whether that resource was reallocated or not.
> 
> As usual, let me know if you'd like to see the patches to modify
> the userspace libraries to use these ioctl.
> 
> I have two other patches to send out (not included here, although
> their ioctl numbers are allocated).  One adds a SEND_BROADCAST_REQUEST
> ioctl, the other allows multiple iso contexts and mmap()s in the same
> client, and adds a DELETE_ISO_CONTEXT ioctl.
> 
>  drivers/firewire/fw-cdev.c        |  285 ++++++++++++-
>  drivers/firewire/fw-device.c      |    8 
>  drivers/firewire/fw-device.h      |    6 
>  drivers/firewire/fw-iso.c         |  777 ++++++++++++++++++++++++++++++++++++++
>  drivers/firewire/fw-transaction.h |   33 +
>  include/linux/firewire-cdev.h     |   92 ++++
>  6 files changed, 1175 insertions(+), 26 deletions(-)
> 
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>

"git am" and "quilt import" would capture all of the above as changelog, 
but the only part of that which belongs into the changelog is your 
sign-off.  To make it easy for maintainers to import your patch, and 
thus increase the chances that your patches are handled sooner than 
later, you should move all meta-info which does not belong to the 
changelog beneath a delimiter line which consists of "---".

More importantly, try to write good changelog.  Two or six years later, 
people want to take home from the changelog
   - what the change is supposed to do,
   - what the fundamental considerations for its design were,
   - if necessary, details of the implementation, but usually these
     are already documented or self-documented in the code.

> --- linux-2.6.26.rawhide/include/linux/firewire-cdev.h	2008-07-13 17:51:29.000000000 -0400
> +++ linux-resource-3/include/linux/firewire-cdev.h	2008-09-09 15:45:51.000000000 -0400
> @@ -29,6 +29,8 @@
>  #define FW_CDEV_EVENT_RESPONSE		0x01
>  #define FW_CDEV_EVENT_REQUEST		0x02
>  #define FW_CDEV_EVENT_ISO_INTERRUPT	0x03
> +#define FW_CDEV_EVENT_RESOURCE_AVAILABLE	0x04
> +#define FW_CDEV_EVENT_RESOURCE_UNAVAILABLE	0x05

I would prefer "iso_resource" over "resource" everywhere in the ABI and 
the implementation, and "isochronous resource" in comments.

Furthermore, instead of _available and _unavailable events, aren't these 
rather _success and _fail events or something like that?

>  
>  /**
>   * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
> @@ -147,15 +149,47 @@ struct fw_cdev_event_iso_interrupt {
>  };
>  
>  /**
> + * struct fw_cdev_event_resource status - Sent when the status of a resource
> + * changes.

This needs to be a single line.  See 
linux/Documentation/kernel-doc-nano-HOWTO.txt.

(And I prefer _iso_resource_status over _resource_status.)

> + * @closure:	See &fw_cdev_event_common;
> + *		the same as the bus reset closure set by a previous
> + *		%FW_CDEV_GET_INFO ioctl

Copy and wast typo.  Should be:
		See &fw_cdev_event_common;
		set by %FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl.

> + * @type:	See &fw_cdev_event_common; either
> + *		%FW_CDEV_EVENT_RESOURCE_AVAILABLE
> + *		or %FW_CDEV_EVENT_RESOURCE_UNAVAILABLE
> + * @handle:	The handle of the resource that is now available or not.
> + * @channels:	A bitmask showing which channel (of the ones in the original
> + *		%FW_CDEV_ALLOCATE_RESOURCE request) is now available or not.
> + * @bandwidth:	The bandwidth that is now available or not.
> + *
> + * This event is sent when the device has either successfully allocated
> + * a resource after a bus reset event or a %FW_CDEV_ALLOCATE_RESOURCE ioctl,
> + * or when the device has failed to allocate a resource.
> + *
> + * This event is also sent in response to a %FW_CDEV_QUERY_RESOURCE ioctl.
> + */
> +struct fw_cdev_event_resource_status {
> +	__u64 closure;
> +	__u32 type;
> +	__u32 handle;
> +	__u64 channels;
> +	__u32 bandwidth;
> +};

Hmm.  Aren't the last two fields the contents of the IRM's 
Channels_Available and Bandwidth_Available registers, and should we 
therefore call them channels_available and bandwidth_available?

BTW, we need to better document which parts of the ABI are CPU-endian 
(almost everything) and which are big-endian (some payload buffers).

> +
> +/**
>   * union fw_cdev_event - Convenience union of fw_cdev_event_ types
>   * @common:        Valid for all types
>   * @bus_reset:     Valid if @common.type == %FW_CDEV_EVENT_BUS_RESET
>   * @response:      Valid if @common.type == %FW_CDEV_EVENT_RESPONSE
>   * @request:       Valid if @common.type == %FW_CDEV_EVENT_REQUEST
>   * @iso_interrupt: Valid if @common.type == %FW_CDEV_EVENT_ISO_INTERRUPT
> + * @resource_status Valid if @common.type == %FW_CDEV_EVENT_RESOURCE_AVAILABLE
> + *		   or %FW_CDEV_EVENT_RESOURCE_UNAVAILABLE
>   *
> - * Convenience union for userspace use.  Events could be read(2) into a char
> - * buffer and then cast to this union for further processing.
> + * Convenience union for userspace use.  Events could be read(2) into an
> + * appropriately aligned char buffer and then cast to this union for further
> + * processing.  Note that for a request or response event, the data[] may make
> + * the size of the full event larger than sizeof(union fw_cdev_event).

These last four lines could go into a separate patch.

>   */
>  union fw_cdev_event {
>  	struct fw_cdev_event_common common;
> @@ -163,6 +197,7 @@ union fw_cdev_event {
>  	struct fw_cdev_event_response response;
>  	struct fw_cdev_event_request request;
>  	struct fw_cdev_event_iso_interrupt iso_interrupt;
> +	struct fw_cdev_event_resource_status resource_status;
>  };
>  
>  #define FW_CDEV_IOC_GET_INFO		_IOWR('#', 0x00, struct fw_cdev_get_info)
> @@ -180,11 +215,16 @@ union fw_cdev_event {
>  #define FW_CDEV_IOC_STOP_ISO		_IOW('#', 0x0b, struct fw_cdev_stop_iso)
>  #define FW_CDEV_IOC_GET_CYCLE_TIMER	_IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
>  
> +#define FW_CDEV_IOC_ALLOCATE_RESOURCE	_IOW('#', 0x0e, struct fw_cdev_resource_request)
> +#define FW_CDEV_IOC_FREE_RESOURCE	_IOW('#', 0x0f, struct fw_cdev_resource_handle)
> +#define FW_CDEV_IOC_QUERY_RESOURCE	_IOW('#', 0x10, struct fw_cdev_resource_handle)

I prefer _ALLOCATE_ISO_RESOURCE and _FREE_ISO_RESOURCE.  I admit that 
some existing ioctls have somewhat too generic names too, but we are not 
required to continue this tradition.

IMO the _QUERY_RESOURCE ioctl is superfluous.  We also don't have a 
similar query ioctl for address range allocations, config ROM 
descriptors, or isochronous contexts, nor would we need any one of 
those.  Userspace can be assumed to implement its own bookkeeping as far 
as it needs to.

> +
>  /* FW_CDEV_VERSION History
>   *
>   * 1	Feb 18, 2007:  Initial version.
> + * 2	Sep 19, 2008:  ALLOCATE_RESOURCE, FREE_RESOURCE and QUERY_RESOURCE added
>   */
> -#define FW_CDEV_VERSION		1
> +#define FW_CDEV_VERSION		2

The version increment is not strictly necessary, as I mentioned in the 
comment to your broadcast request patch.

>  
>  /**
>   * struct fw_cdev_get_info - General purpose information ioctl
> @@ -474,4 +514,50 @@ struct fw_cdev_get_cycle_timer {
>  	__u32 cycle_timer;
>  };
>  
> +#define FW_RESOURCE_REALLOCATE_AFTER_BUS_RESET	0x01
> +
> +/**
> + * struct fw_cdev_resource_request - attempt to allocate a resource
> + * @closure:	Closure to pass back in resource status events about this
> + *		resource.
> + * @channels:	Bitmask of channels that may be allocated for this resource,
> + *		where 1<<(63-channel_number) is set for each applicable channel.
> + *		Only one of the requested channels will be allocated.
> + *		If only bandwidth is being allocated, this should be 0.

		"0 if no channel is to be allocated."

> + * @bandwidth:	Bandwidth to allocate for this resource.  If only a channel is
> + *		being allocated, this should be 0.

		"Bandwidth allocation units.  0 if no bandwidth is to be
		allocated."

> + * @flags:	0 or %FW_RESOURCE_REALLOCATE_AFTER_BUS_RESET
> + *		If 0, the resource will be automatically freed by a bus reset.
> + *		Other flags may also be defined in the future.

I think the last sentence is superfluous.

> + *
> + * The %FW_CDEV_ALLOCATE_RESOURCE ioctl requests that an ISO resource (some
> + * amount of bandwidth and/or an ISO channel) be allocated on the device's
> + * Isyncronous Resource Manager.  The resource will be automatically freed when
       Isochronous
> + * the device is closed.
> + */
> +struct fw_cdev_resource_request {
> +	__u64 closure;
> +	__u64 channels;
> +	__u32 bandwidth;
> +	__u32 flags;
> +};
> +
> +/**
> + * struct fw_cdev_resource_handle - pass a resource handle to
> + * %FW_CDEV_FREE_RESOURCE or %FW_CDEV_QUERY_RESOURCE

Should be a single line again.

> + * @handle:	The resource which is being freed or queried.
> + *
> + * The %FW_CDEV_FREE_RESOURCE ioctl frees a resource allocated by
> + * %FW_CDEV_ALLOCATE_RESOURCE.
> + *
> + * The %FW_CDEV_QUERY_RESOURCE ioctl provides information about a resource
> + * allocated by %FW_CDEV_ALLOCATE_RESOURCE.  If the resource handle passed
> + * to %FW_CDEV_QUERY_RESOURCE is ~0, information about all currently allocated
> + * resources will be generated.
> + */
> +
> +struct fw_cdev_resource_handle {
> +	__u32 handle;
> +};
> +
>  #endif /* _LINUX_FIREWIRE_CDEV_H */
> --- linux-2.6.26.rawhide/drivers/firewire/fw-device.h	2008-09-09 11:58:16.000000000 -0400
> +++ linux-resource-3/drivers/firewire/fw-device.h	2008-09-09 15:50:43.000000000 -0400
> @@ -62,6 +62,12 @@ struct fw_device {
>  	bool cmc;
>  	struct fw_card *card;
>  	struct device device;
> +	/*
> +	 * Take this lock while manipulating the client_list.
> +	 * This is a separate lock so that functions like for_each_client()
> +	 * in fw-cdev.c can call functions that take the card lock.
> +	 */

IMO an unnecessary comment, because you already gave a self-commenting 
name to the lock.

> +	spinlock_t client_list_lock;

There may be ways to get by without this extra lock.  But overall it may 
actually simplify things a little bit:  fill_bus_reset_event() can take 
the card->lock itself instead of having to rely on its callers to do it.

So I agree to this locking change, but I would prefer it to be done in a 
separate patch.  If you are busy, I could split it out myself.  Though 
I'm busy too.

There is however one drawback of adding this lock:  We now need to take 
care of ordering constraints between device->card->lock and 
device->client_list_lock.  Because fill_bus_reset_event now takes 
card->lock while possibly inside a device->client_list_lock locked 
section, we now must take care that a card->lock locked section never 
tries to take device->client_list_lock.  But that should be doable 
because the cdev client code is higher-level than the card->lock taking 
core code.

Ah, BTW, it looks a lot like this new lock can be a mutex instead of a 
spinlock.  Gives breathing room to do GFP_KERNEL allocations and other 
sleepy things.

>  	struct list_head client_list;
>  	u32 *config_rom;
>  	size_t config_rom_length;
> --- linux-2.6.26.rawhide/drivers/firewire/fw-transaction.h	2008-09-09 12:02:13.000000000 -0400
> +++ linux-resource-3/drivers/firewire/fw-transaction.h	2008-09-09 15:26:46.000000000 -0400
> @@ -81,6 +81,39 @@
>  #define CSR_SPEED_MAP			0x2000
>  #define CSR_SPEED_MAP_END		0x3000
>  
> +/*
> + * An iso_resource is something that must be allocated on the IRM (Isynchronus
> + * Resource Manager) before the corresponding ISO channel(s) and bandwidth may
> + * be used.
> + */
> +struct fw_iso_resource {
> +	struct fw_device *device;
> +	/*
> +	* channels is a bitmask of acceptable channels, represented as
> +	* 1<<(63-N) where N is the channel number
> +	*/
> +	u64 channels;
> +	u32 bandwidth;
> +};
> +
> +extern int fw_allocate_resource(struct fw_iso_resource *r,
> +				void (*callback)(struct fw_iso_resource *,
> +						 int));
> +extern int fw_free_resource(struct fw_iso_resource *r,
> +			    void (*callback)(struct fw_iso_resource *, int));
> +
> +/*
> + * Call this during bus reset if this device is the IRM.
> + * This sets up the broadcast channel.
> + */
> +extern void fw_iso_irm_update(struct fw_device *device);

This should be a separate patch.  It is independent of the cdev ABI 
extension, even though it makes use of some parts of the implementation.

> +
> +/*
> + * Maybe this should be in firewire-constants.h
> + * It's a global constant defined in the firewire specifications.
> + */
> +#define MAXIMUM_BANDWIDTH               4915

Is userspace interested in this constant?

> +
>  #define BROADCAST_CHANNEL_INITIAL	(1 << 31 | 31)
>  #define BROADCAST_CHANNEL_VALID		(1 << 30)
>  
> --- linux-2.6.26.rawhide/drivers/firewire/fw-cdev.c	2008-09-09 11:58:16.000000000 -0400
> +++ linux-resource-3/drivers/firewire/fw-cdev.c	2008-09-09 15:35:02.000000000 -0400
> @@ -45,9 +45,23 @@ struct client_resource {
>  	u32 handle;
>  };
>  
> +struct client_iso_resource {
> +	/*
> +	 * This list is sorted by handle number so that the lowest free
> +	 * number is easy to find.  Since there is only one place where
> +	 * resources are placed on this list, the sorting is easy.
> +	 */

Which lowest number?  And why does it have to be easy to find?

Ah, you mean a number to fill into ->handle.  Well, I think the handle 
should be unique (per client, for the whole lifetime of the client). 
Hence it would be better (and simpler anyway) to use 
client->resource_handle++ for that.

> +	struct list_head iso_resource_list;

Kristian would call such a member "link".  I know that you don't like 
that several structs have "link" members, but I on the other hand prefer 
consistence.

> +	struct client *client;
> +	void (*on_bus_reset)(struct client_iso_resource *);
> +	u64 closure;
> +	u32 handle;
> +	struct fw_iso_resource res;
> +};
> +
>  /*
>   * dequeue_event() just kfree()'s the event, so the event has to be
> - * the first field in the struct.
> + * the first field in any struct that is passed to queue_event().
>   */
>  
>  struct event {
> @@ -73,6 +87,11 @@ struct iso_interrupt {
>  	struct fw_cdev_event_iso_interrupt interrupt;
>  };
>  
> +struct resource_status {
> +	struct event event;
> +	struct fw_cdev_event_resource_status status;
> +};
> +
>  struct client {
>  	u32 version;
>  	struct fw_device *device;
> @@ -89,6 +108,8 @@ struct client {
>  	unsigned long vm_start;
>  
>  	struct list_head link;
> +	struct list_head iso_resource_list;
> +	struct completion deallocation_done;
>  };

struct client.resource_list should probably be renamed now.  But in a 
different patch.

struct completion seems to be the wrong construct.  See comment on 
fw_device_op_release below.

>  
>  static inline void __user *
> @@ -127,20 +148,22 @@ static int fw_device_op_open(struct inod
>  	client->device = device;
>  	INIT_LIST_HEAD(&client->event_list);
>  	INIT_LIST_HEAD(&client->resource_list);
> +	INIT_LIST_HEAD(&client->iso_resource_list);
>  	spin_lock_init(&client->lock);
>  	init_waitqueue_head(&client->wait);
> +	init_completion(&client->deallocation_done);
>  
>  	file->private_data = client;
>  
> -	spin_lock_irqsave(&device->card->lock, flags);
> +	spin_lock_irqsave(&device->client_list_lock, flags);
>  	list_add_tail(&client->link, &device->client_list);
> -	spin_unlock_irqrestore(&device->card->lock, flags);
> +	spin_unlock_irqrestore(&device->client_list_lock, flags);
>  
>  	return 0;
>  }
>  
> -static void queue_event(struct client *client, struct event *event,
> -			void *data0, size_t size0, void *data1, size_t size1)
> +static void queue_event(struct client *client, struct event *event, void *data0,
> +			size_t size0, void *data1, size_t size1)
>  {
>  	unsigned long flags;
>  
> @@ -156,6 +179,22 @@ static void queue_event(struct client *c
>  	wake_up_interruptible(&client->wait);
>  }
>  
> +/*
> + * This must be called with client->lock held.
> + * The caller must call wake_up_interruptible() after client->lock is freed.

"...after client->lock is unlocked."

> + */
> +static void queue_event_locked(struct client *client, struct event *event,
> +			       void *data0, size_t size0, void *data1,
> +			       size_t size1)
> +{
> +	event->v[0].data = data0;
> +	event->v[0].size = size0;
> +	event->v[1].data = data1;
> +	event->v[1].size = size1;
> +
> +	list_add_tail(&event->link, &client->event_list);
> +}

It is customary to call such functions __foo() and foo(),  where __foo() 
is the one that needs the caller take a lock, and foo() the one which 
takes the lock itself.  Also, foo() would ideally be a wrapper of 
__foo() to avoid code duplication.

However, if we can agree that the query ioctl is not needed, then this 
function will go away too.

> +
>  static int
>  dequeue_event(struct client *client, char __user *buffer, size_t count)
>  {
> @@ -210,8 +249,10 @@ static void
>  fill_bus_reset_event(struct fw_cdev_event_bus_reset *event,
>  		     struct client *client)
>  {
> +	unsigned long flags;
>  	struct fw_card *card = client->device->card;
>  
> +	spin_lock_irqsave(&card->lock, flags);
>  	event->closure	     = client->bus_reset_closure;
>  	event->type          = FW_CDEV_EVENT_BUS_RESET;
>  	event->generation    = client->device->generation;
> @@ -220,44 +261,49 @@ fill_bus_reset_event(struct fw_cdev_even
>  	event->bm_node_id    = 0; /* FIXME: We don't track the BM. */
>  	event->irm_node_id   = card->irm_node->node_id;
>  	event->root_node_id  = card->root_node->node_id;
> +	spin_unlock_irqrestore(&card->lock, flags);
>  }

Bug:  You need to remove the comment above fill_bus_reset_event().

>  
>  static void
>  for_each_client(struct fw_device *device,
>  		void (*callback)(struct client *client))
>  {
> -	struct fw_card *card = device->card;
>  	struct client *c;
>  	unsigned long flags;
>  
> -	spin_lock_irqsave(&card->lock, flags);
> -
> +	spin_lock_irqsave(&device->client_list_lock, flags);
>  	list_for_each_entry(c, &device->client_list, link)
>  		callback(c);
> -
> -	spin_unlock_irqrestore(&card->lock, flags);
> +	spin_unlock_irqrestore(&device->client_list_lock, flags);
>  }
>  
>  static void
> -queue_bus_reset_event(struct client *client)
> +client_device_bus_reset(struct client *client)
>  {
>  	struct bus_reset *bus_reset;
> +	struct fw_card *card;
> +	int generation;
> +	struct client_iso_resource *r, *next_r;
>  
>  	bus_reset = kzalloc(sizeof(*bus_reset), GFP_ATOMIC);
>  	if (bus_reset == NULL) {
>  		fw_notify("Out of memory when allocating bus reset event\n");
>  		return;
>  	}
> -
> +	generation = client->device->generation;
> +	card = client->device->card;
>  	fill_bus_reset_event(&bus_reset->reset, client);
>  
>  	queue_event(client, &bus_reset->event,
>  		    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0);
> +	list_for_each_entry_safe(r, next_r, &client->iso_resource_list,
> +				 iso_resource_list)
> +		r->on_bus_reset(r);
>  }

card and generation are unused in this function.

I suggest a blank line between the functionally unrelated queue_event 
and list_for_each_entry_safe.

I think the function can still be named queue_bus_reset_event().

>  
>  void fw_device_cdev_update(struct fw_device *device)
>  {
> -	for_each_client(device, queue_bus_reset_event);
> +	for_each_client(device, client_device_bus_reset);
>  }
>  
>  static void wake_up_client(struct client *client)
> @@ -300,12 +346,7 @@ static int ioctl_get_info(struct client 
>  	client->bus_reset_closure = get_info->bus_reset_closure;
>  	if (get_info->bus_reset != 0) {
>  		void __user *uptr = u64_to_uptr(get_info->bus_reset);
> -		unsigned long flags;
> -
> -		spin_lock_irqsave(&card->lock, flags);
>  		fill_bus_reset_event(&bus_reset, client);
> -		spin_unlock_irqrestore(&card->lock, flags);
> -
>  		if (copy_to_user(uptr, &bus_reset, sizeof(bus_reset)))
>  			return -EFAULT;
>  	}
> @@ -871,6 +912,194 @@ static int ioctl_get_cycle_timer(struct 
>  	return 0;
>  }
>  
> +static void
> +resource_allocate_callback(struct fw_iso_resource *r, int status)
> +{
> +	struct client_iso_resource *c;
> +	struct resource_status *e;
> +
> +	c = container_of(r, struct client_iso_resource, res);
> +	e = kmalloc(sizeof(*e), GFP_KERNEL);
> +	if (e) {
> +		e->status.closure = c->closure;
> +		if (status < 0)
> +			e->status.type = FW_CDEV_EVENT_RESOURCE_UNAVAILABLE;
> +		else
> +			e->status.type = FW_CDEV_EVENT_RESOURCE_AVAILABLE;
> +		e->status.handle = c->handle;
> +		e->status.channels = c->res.channels;
> +		e->status.bandwidth = c->res.bandwidth;
> +		queue_event(c->client, &e->event, &e->status, sizeof(e->status),
> +			    NULL, 0);
> +	} else
> +		fw_error("Failed to allocate resource state change event");

The canonical bracing style is:

	if (foo) {
		line_1;
		line_2;
	} else {
		single_line;
	}

It would be better if an allocation failure, as unlikely as it is, could 
be passed through to the client.  Can't the struct be pre-allocated in 
the ioctl handler?  I.e. make it part of the struct client_iso_resource.

> +	if (status < 0) {
> +		unsigned long flags;
> +
> +		spin_lock_irqsave(&c->client->lock, flags);
> +		list_del(&c->iso_resource_list);
> +		spin_unlock_irqrestore(&c->client->lock, flags);
> +		kfree(c);
> +	}
> +}
> +
> +static void
> +resource_free_callback(struct fw_iso_resource *r, int status)
> +{
> +	struct client_iso_resource *c;
> +	struct resource_status *e;
> +	struct client *client;
> +
> +	c = container_of(r, struct client_iso_resource, res);
> +	client = c->client;
> +	e = kmalloc(sizeof(*e), GFP_KERNEL);
> +	if (e) {
> +		e->status.closure = c->closure;
> +		e->status.type = FW_CDEV_EVENT_RESOURCE_UNAVAILABLE;
> +		e->status.handle = c->handle;
> +		e->status.channels = c->res.channels;
> +		e->status.bandwidth = c->res.bandwidth;
> +		queue_event(client, &e->event, &e->status, sizeof(e->status),
> +			    NULL, 0);
> +	} else
> +		fw_error("Failed to allocate resource state change event");
> +	kfree(c);
> +	complete(&client->deallocation_done);
> +}
> +
> +static void
> +free_iso_resource(struct client_iso_resource *c)
> +{
> +	int status;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&c->client->lock, flags);
> +	list_del(&c->iso_resource_list);
> +	spin_unlock_irqrestore(&c->client->lock, flags);
> +	status = fw_free_resource(&c->res, resource_free_callback);
> +	if (status < 0)
> +		resource_free_callback(&c->res, -1);
> +}
> +
> +static void
> +reallocate_iso_resource(struct client_iso_resource *c)
> +{
> +	fw_allocate_resource(&c->res, resource_allocate_callback);
> +}
> +
> +static int
> +ioctl_allocate_resource(struct client *client, void *buffer)
> +{
> +	int status = -EIO;
> +	struct fw_cdev_resource_request *resource = buffer;
> +	struct client_iso_resource *c;
> +	unsigned long flags;
> +	unsigned long long *pull;
> +
> +	pull = buffer;
> +	c = kzalloc(sizeof(*client), GFP_KERNEL);
> +	if (c == NULL)
> +		return -ENOMEM;
> +	c->client = client;
> +	if (resource->flags & FW_RESOURCE_REALLOCATE_AFTER_BUS_RESET)
> +		c->on_bus_reset = reallocate_iso_resource;
> +	else
> +		c->on_bus_reset = free_iso_resource;
> +	c->closure = resource->closure;
> +
> +	c->res.device = client->device;
> +	c->res.channels = resource->channels;
> +	c->res.bandwidth = resource->bandwidth;
> +	spin_lock_irqsave(&client->lock, flags);
> +	/* Find a free handle number */
> +	if (list_empty(&client->iso_resource_list)
> +	    || list_first_entry(&client->iso_resource_list,
> +				struct client_iso_resource,
> +				iso_resource_list)->handle > 0) {
> +		c->handle = 0;
> +		list_add(&c->iso_resource_list, &client->iso_resource_list);
> +	} else {
> +		struct client_iso_resource *c_tmp, *c_tmp2;
> +
> +		c_tmp2 = NULL;
> +		list_for_each_entry(c_tmp, &client->iso_resource_list,
> +				    iso_resource_list) {
> +			if (c_tmp2 && c_tmp->handle != c_tmp2->handle+1)
> +					break;
> +			c_tmp2 = c_tmp;
> +		}
> +		BUG_ON(c_tmp2 == NULL);
> +		c->handle = c_tmp2->handle+1;
> +		list_add(&c->iso_resource_list, &c_tmp2->iso_resource_list);
> +	}

As mentioned, the whole if/else section can AFAICS be simplified to

	list_add_tail(&resource->link /* or whatever */,
		      &client->iso_resource_list);
	c->handle = client->resource_handle++;

> +	spin_unlock_irqrestore(&client->lock, flags);
> +	status = fw_allocate_resource(&c->res, resource_allocate_callback);
> +	return status;
> +}

The author left blank lines before most returns, and so far we followed 
his spleen.  :-)

The local variable "status" is unusually named (usually error or err or 
ret) and superfluous too.

> +
> +static int
> +ioctl_free_resource(struct client *client, void *buffer)
> +{
> +	int status = -EINVAL;
> +	struct fw_cdev_resource_handle *resource = buffer;
> +	struct client_iso_resource *c;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&client->lock, flags);
> +	list_for_each_entry(c, &client->iso_resource_list, iso_resource_list) {
> +		if (c->handle == resource->handle) {
> +			list_del(&c->iso_resource_list);
> +			spin_unlock_irqrestore(&client->lock, flags);
> +			status = fw_free_resource(&c->res,
> +						  resource_free_callback);
> +			return status;
> +		}
> +	}
> +	spin_unlock_irqrestore(&client->lock, flags);
> +	return status;
> +}

Ditto:  status


> +
> +static int
> +ioctl_resource_query(struct client *client, void *buffer)
> +{
> +	int status = -EINVAL;
> +	struct fw_cdev_resource_handle *resource = buffer;
> +	struct client_iso_resource *c;
> +	struct resource_status *e;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&client->lock, flags);
> +	list_for_each_entry(c, &client->iso_resource_list, iso_resource_list) {
> +		if (resource->handle != ~0) {
> +			if (c->handle < resource->handle)
> +				continue;
> +			if (c->handle > resource->handle)
> +				break;
> +		}
> +		e = kmalloc(sizeof(*e), GFP_ATOMIC);
> +		if (e) {
> +			e->status.closure = c->closure;
> +			e->status.type = FW_CDEV_EVENT_RESOURCE_AVAILABLE;
> +			e->status.handle = c->handle;
> +			e->status.channels = c->res.channels;
> +			e->status.bandwidth = c->res.bandwidth;
> +			queue_event_locked(client, &e->event, &e->status,
> +					   sizeof(e->status), NULL, 0);
> +			status = 0;
> +		} else if (status)
> +			status = -ENOMEM;
> +	}
> +	spin_unlock_irqrestore(&client->lock, flags);
> +	if (status == 0)
> +		wake_up_interruptible(&client->wait);
> +	return status;
> +}
> +
> +static int ioctl_unused(struct client *client, void *buffer)
> +{
> +	return -EINVAL;
> +}

Huh? This ioctl_unused() does not...

> +
>  static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
>  	ioctl_get_info,
>  	ioctl_send_request,
> @@ -885,6 +1114,11 @@ static int (* const ioctl_handlers[])(st
>  	ioctl_start_iso,
>  	ioctl_stop_iso,
>  	ioctl_get_cycle_timer,
> +	ioctl_unused, /* Avoid stomping on the broadcast-request entry */
> +	ioctl_allocate_resource,
> +	ioctl_free_resource,
> +	ioctl_resource_query,
> +	ioctl_unused, /* Avoid stomping on the multiple-iso entry */
>  };

...belong into a release version of this patch.

>  
>  static int
> @@ -990,16 +1224,23 @@ static int fw_device_op_release(struct i
>  	struct client *client = file->private_data;
>  	struct event *e, *next_e;
>  	struct client_resource *r, *next_r;
> +	struct client_iso_resource *rr, *next_rr;
> +	struct fw_device *device = client->device;
>  	unsigned long flags;
>  
>  	if (client->buffer.pages)
> -		fw_iso_buffer_destroy(&client->buffer, client->device->card);
> +		fw_iso_buffer_destroy(&client->buffer, device->card);
>  
>  	if (client->iso_context)
>  		fw_iso_context_destroy(client->iso_context);
>  
>  	list_for_each_entry_safe(r, next_r, &client->resource_list, link)
>  		r->release(client, r);
> +	list_for_each_entry_safe(rr, next_rr, &client->iso_resource_list,
> +				 iso_resource_list) {
> +		free_iso_resource(rr);
> +		wait_for_completion(&client->deallocation_done);
> +	}

I'm afraid this won't work as you intended.  wait_for_completion will 
only wait for the first iso resource release.  It won't wait anymore for 
any subsequent releases.

>  
>  	/*
>  	 * FIXME: We should wait for the async tasklets to stop
> @@ -1009,11 +1250,11 @@ static int fw_device_op_release(struct i
>  	list_for_each_entry_safe(e, next_e, &client->event_list, link)
>  		kfree(e);
>  
> -	spin_lock_irqsave(&client->device->card->lock, flags);
> +	spin_lock_irqsave(&device->client_list_lock, flags);
>  	list_del(&client->link);
> -	spin_unlock_irqrestore(&client->device->card->lock, flags);
> +	spin_unlock_irqrestore(&device->client_list_lock, flags);
>  
> -	fw_device_put(client->device);
> +	fw_device_put(device);
>  	kfree(client);
>  
>  	return 0;
> --- linux-2.6.26.rawhide/drivers/firewire/fw-device.c	2008-09-09 12:02:13.000000000 -0400
> +++ linux-resource-3/drivers/firewire/fw-device.c	2008-09-09 15:26:46.000000000 -0400
> @@ -792,7 +792,12 @@ static void fw_device_update(struct work
>  {
>  	struct fw_device *device =
>  		container_of(work, struct fw_device, work.work);
> -
> +	struct fw_node *irm_node;
> +
> +	irm_node = fw_node_get(device->card->irm_node);
> +	if (irm_node->node_id == device->node_id)
> +		fw_iso_irm_update(device);
> +	fw_node_put(irm_node);
>  	fw_device_cdev_update(device);
>  	device_for_each_child(&device->device, NULL, update_unit);
>  }

This is
   a) in the wrong patch, as mentioned,
   b) called in the wrong place.  It is bus manager work.

> @@ -925,6 +930,7 @@ void fw_node_event(struct fw_card *card,
>  		device->node = fw_node_get(node);
>  		device->node_id = node->node_id;
>  		device->generation = card->generation;
> +		spin_lock_init(&device->client_list_lock);
>  		INIT_LIST_HEAD(&device->client_list);
>  
>  		/*
> --- linux-2.6.26.rawhide/drivers/firewire/fw-iso.c	2008-09-09 11:58:16.000000000 -0400
> +++ linux-resource-3/drivers/firewire/fw-iso.c	2008-09-09 15:26:46.000000000 -0400
> @@ -28,6 +28,26 @@
>  #include "fw-topology.h"
>  #include "fw-device.h"
>  
> +#define THIRTY_TWO_CHANNELS (~0)

A rather silly macro.  But it doesn't belong into this patch anyway.

The rest of the patch leaves the impression that there are 
simplifications possible.  But if so, it could be done at a later time.

[...]
> +static void
> +device_update_callback(struct fw_card *card, int rcode, void *payload,
> +		       size_t length, void *data)
> +{
> +	struct resource_request *a = data;
> +	__be32 lout;
> +
> +	if (rcode == RCODE_BUSY && a->retries--)
> +		goto tryagain;
> +	if (rcode != RCODE_COMPLETE || length != 4) {
> +		fw_error("device update call failed (%x %x)\n",
> +			 rcode, length);
> +		a->got_data = 0;
> +		complete(&a->done);
> +		return;
> +	}
> +	memcpy(&lout, payload, 4);
> +	if (lout == a->lock_data[0] || (be32_to_cpu(lout) & 0x01) == 0) {
> +		a->got_data = 1;
> +		complete(&a->done);
> +		return;
> +	}
> +	a->lock_data[0] = lout;
> +	a->lock_data[1] = lout & cpu_to_be32(~1);
> +	a->retries = DEFAULT_RETRIES;
> + tryagain:
> +	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
> +			a->node_id, a->generation, a->max_speed,
> +			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> +			&a->lock_data[0], 8, device_update_callback, a);
> +}

Strange retry loop implementation.

[rest of the patch not quoted, i.e. fw-iso.c base code to communicate 
with the IRM]
-- 
Stefan Richter
-=====-==--- =--= =-==-
http://arcgraph.de/sr/



