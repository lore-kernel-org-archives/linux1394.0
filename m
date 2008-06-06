Message-ID: <48497545.90408@s5r6.in-berlin.de>
Date: Fri, 06 Jun 2008 19:35:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
References: <20080605153131.GA24375@redhat.com>
	<48487D14.3090709@s5r6.in-berlin.de>
	<48488587.4000304@s5r6.in-berlin.de>
In-Reply-To: <48488587.4000304@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, zaitcev@redhat.com

Jay Fenlason wrote:
> diff -pru linux-2.6.25.noarch/drivers/firewire/fw-card.c ../../../firewire/firewire-2008-06-04/fw-card.c
> --- linux-2.6.25.noarch/drivers/firewire/fw-card.c	2008-06-03 16:18:29.000000000 -0400
> +++ ../../../firewire/firewire-2008-06-04/fw-card.c	2008-06-04 16:25:51.000000000 -0400
> @@ -403,6 +403,7 @@ fw_card_initialize(struct fw_card *card,
>  	card->current_tlabel = 0;
>  	card->tlabel_mask = 0;
>  	card->color = 0;
> +	card->broadcast_channel = BROADCAST_CHANNEL_INITIAL;
>  
>  	INIT_LIST_HEAD(&card->transaction_list);
>  	spin_lock_init(&card->lock);

(Hunk doesn't belong into this patch.)

Besides, I saw now that your patch is more than 1000 lines long.  As 
mentioned, sensibly split patches are more joy to review than this.

> diff -pru linux-2.6.25.noarch/drivers/firewire/fw-cdev.c ../../../firewire/firewire-2008-06-04/fw-cdev.c
> --- linux-2.6.25.noarch/drivers/firewire/fw-cdev.c	2008-06-03 16:50:45.000000000 -0400
> +++ ../../../firewire/firewire-2008-06-04/fw-cdev.c	2008-06-04 16:26:59.000000000 -0400
> @@ -38,6 +38,44 @@
>  #include "fw-topology.h"
>  #include "fw-device.h"
>  
> +/*
> +   These must not overlap the FW_IRM_* macros

"IRM" usually means Isochronous Resource Manager.  I would avoid this 
acronym in the client code, unless it actually refers to the IRManager.

> +   These are used for the do_what field in the irm_thingy struct.
> + */

If I didn't know that you called it irm_thingy to check whether anybody 
really reads your code, I would have guessed you named it so because it 
is simply impossible to name it sensibly, which in turn is because you 
did not follow the principle that a function does one thing.  Well, 
let's proceed and see...

> +#define REALLOC_CHANS_HI	20
> +#define REALLOC_CHANS_LO	21
> +#define REALLOC_BANDWIDTH	22
> +#define GET_CHANS_LO		23
> +#define AUTO_FREE_CHANS_HI	24
> +#define AUTO_FREE_CHANS_LO	25
> +#define AUTO_FREE_BW		26
> +#define ALLOC_CHANS_LO		27
> +#define FREE_CHANS_LO		28
> +#define BCAST_ALLOC_CHANNEL	29
> +#define BCAST_LOOP_DEVICES	30
> +#define BCAST_READ_BCAST	31
> +#define BCAST_WRITE_BCAST	32

...whether your functions do one thing or several ones...

About the macro names:  Name components like "_HI" "_LO" are OK, but 
"_CHANS_" could be "_CHANNELS_" et cetera.

> +
> +/*
> +   This must not overlap with a real rcode.  It is passed te irm_lock_worker
> +   to say "Pretend a request just failed, and do a retry".
> + */
> +#define RCODE_DUMMY		~0

Lack of modularization, so that iterations become awkward to code?

> +
> +/* Maybe this should be in firewire-constants.h */
> +
> +#define MAXIMUM_BANDWIDTH               4915

firewire-constants.h is for definitions which are used both by the 
drivers and by cdev clients.

> +
> +/* laziness macros */
> +/*
> + * Because of the hoopyness of big-endian addressing, "high" channels are #0-31
> + * and "low" channels are 32-63.
> + */
> +#define HIGH_CHANNELS	0xFFFFFFFF00000000ULL
> +#define LOW_CHANNELS	0xFFFFFFFFULL
> +#define U32_MAX		0xFFFFFFFFU

A U32_MAX definition does not belong into drivers/.

> +
> +
>  struct client;
>  struct client_resource {
>  	struct list_head link;
> @@ -73,6 +111,34 @@ struct iso_interrupt {
>  	struct fw_cdev_event_iso_interrupt interrupt;
>  };
>  
> +struct resource_status {
> +	struct event event;
> +	struct fw_cdev_event_resource_status status;
> +};
> +
> +/*
> +   Most of the elements of this structure aren't used most of the time.
> +   This is a side-effect of using the same structure and callback for three
> +   different purposes.  But it does make the code smaller, and somewhat easier
> +   to read.  I think.
> + */

Code of which the reader knows the exact intended purpose is easy to read.

> +struct irm_thingy {
> +	/* must come first because queue_event frees the event */
> +	struct event event;
> +	struct fw_transaction transaction;
> +	struct client *client;
> +	u32 do_what;

There shouldn't be "do_what"-like function arguments.

> +	u32 generation;
> +	u32 lock_data[2];
> +	struct client_resource resource;
> +	u64 data;
> +	u32 flags;
> +	u32 got_data;
> +	__be32 tmpval;
> +	u32 retval;
> +	struct completion done;
> +};

Is struct irm_thingy really a client resource type?

> +
>  struct client {
>  	u32 version;
>  	struct fw_device *device;
> @@ -89,6 +155,13 @@ struct client {
>  	unsigned long vm_start;
>  
>  	struct list_head link;
> +	/*
> +	 * Resources allocated by this client on the IRM
> +	 */
> +	u32 foc_bandwidth;	/* free this bandwidth on close */
> +	u32 rabr_bandwidth;	/* (attempt to) reallocate this bandwidth after a bus reset */
> +	u64 foc_channels;	/* Free these channels on close */
> +	u64 rabr_channels;	/* (attempt to) Reallocate these channels after a bus reset */
>  };

"foc" and "rabr" are bad names.

I have a different model in mind:

A "managed isochronous resource" (managed = to be reallocated by the 
kernel, and deallocated by the kernel on close(), maybe there is a 
better term than "managed") is
   - a channel,
   - a number of bandwidth allocation units,
   - or both;
   - a client resource.
A client has a list of client resources.  Resources of similar nature 
are address range mappings and local config ROM descriptors.

I am not sure whether we should implement isochronous resources which 
are to be auto-reallocated but not freed on close().  We would need a 
meta-client which has ownership of these iso resources; and the 
bandwidth allocations of this meta resource would have to be treated 
quite differently from usual managed isochronous resources of real clients.

Much less of a problem would be one-shot allocations and deallocations 
of iso channels and bandwidth which are not reallocated by the kernel.

Back to the "managed isochronous resource":  It can be allocated and 
freed by the client.  But the client cannot modify it after allocation, 
for simplicity of the driver and the API.  It is freed by the kernel on 
close() and if reallocation failed.

Your model of channel resources looks quite similar so far.  Except that 
you don't store them in the list of client resources, you store them in 
a bitmap.

Your model of bandwidth allocation units is different though.  You only 
store a total of bandwidth.

Question to application and library people:

Do you prefer bandwidth allocations packaged into a set of portions that 
the client (or kernel) frees in the same portions as allocated, or do 
you rather want one total amount of bandwidth per client which it adds 
to and subtracts from?


>  
>  static inline void __user *
> @@ -132,9 +205,9 @@ static int fw_device_op_open(struct inod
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

As remarked yesterday, it should be possible to use a mutex here instead 
of a spinlock.

This will greatly expand the possibilities what can be done in the 
for_each_client iteration.  You could synchronously reallocate resources.

Another option would be to put reallocations into extra workqueue jobs. 
Would give you even more flexibility, though at the cost of possibly 
additional lifetime rule issues.

> @@ -226,38 +299,621 @@ static void
>  for_each_client(struct fw_device *device,
>  		void (*callback)(struct client *client))
>  {
> -	struct fw_card *card = device->card;
>  	struct client *c;
>  	unsigned long flags;
>  
> -	spin_lock_irqsave(&card->lock, flags);
> +	spin_lock_irqsave(&device->client_list_lock, flags);
>  
>  	list_for_each_entry(c, &device->client_list, link)
>  		callback(c);
>  
> -	spin_unlock_irqrestore(&card->lock, flags);
> +	spin_unlock_irqrestore(&device->client_list_lock, flags);
> +}
> +
> +static void
> +send_resource_status ( struct client *client, __u32 type, __u32 bandwidth,
> +		      __u64 channels )
> +{
> +	struct resource_status *r;
> +
> +	r = kzalloc ( sizeof(*r), GFP_ATOMIC );
> +	if (r == NULL) {
> +		fw_notify("Out of memory when allocating resource status event\n");
> +		return;
> +	}
> +	r->status.closure = client->bus_reset_closure;
> +	r->status.type = type;
> +	r->status.bandwidth = bandwidth;
> +	r->status.channels = channels;
> +	queue_event(client, &r->event, &r->status, sizeof(r->status), NULL, 0);
>  }
>  
>  static void
> -queue_bus_reset_event(struct client *client)
> +broadcast_worker(struct fw_card *card, int rcode, void *payload,
> +		  size_t length, void *data)
> +{

What is a broadcast_worker?

> +	struct irm_thingy *a = data;
> +	u32 lout;
> +
> +	switch ( a->do_what ) {

Aha, somebody who can do everything.

> +
> +	case BCAST_ALLOC_CHANNEL:
> +		if ( rcode != RCODE_COMPLETE || length != 4 ) {
> +			fw_error ( "IRM broadcast call failed (%d %x %x)\n",
> + a->do_what, rcode, length );

BCAST_ALLOC_CHANNEL is an "IRM broadcast call"?  Probably not.

> +			complete ( &a->done );
> +			return;
> +		}
> +		memcpy(&lout, payload, 4 );
> +		if ( lout == a->lock_data[0] || ( be32_to_cpu(lout) & 0x01 ) == 0 ) {
> +			a->do_what = BCAST_LOOP_DEVICES;
> +			complete(&a->done);
> +			return;
> +		}

I have no idea what happens here.

> +		a->lock_data[0] = lout;
> +		a->lock_data[1] = cpu_to_be32( be32_to_cpu(lout) & ~1);
> +		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
> + card->irm_node->node_id, a->generation, card->irm_node->max_speed,
> + CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI, &a->lock_data[0], 8,
> + broadcast_worker, a);
> +		return;

irm_node->max_speed won't work with S100B...S400B or in the unlikely 
case that the IRM's link speed is less than its PHY speed.

Speak to the fw_device in irm_node->data.

There are caveats in accessing nodes and their data.  You might need to 
take card->lock, then fw_device_get() the fw_device, then drop the lock, 
then _put the fw_device when done with it.

Are you somewhere taking care that iso resource allocations must be 
deferred until sometime after a bus reset?  This is necessary for 
fairness with reallocations.

> +
> +	case BCAST_READ_BCAST:
> +		if ( rcode != RCODE_COMPLETE || length != 4 ) {
> +			fw_error ( "IRM broadcast call failed (%d %x %x)\n",
> + a->do_what, rcode, length );
> +			a->got_data = 0;
> +			complete ( &a->done );
> +			return;
> +		}
> +		memcpy(&lout, payload, 4 );
> +		a->got_data = lout;
> +		complete ( &a->done );
> +		return;
> +
> +	case BCAST_WRITE_BCAST:
> +		if ( rcode != RCODE_COMPLETE || length != 0 )
> +			fw_error ( "IRM broadcast call failed (%d %x %x)\n",
> + a->do_what, rcode, length );
> +		else
> +			a->got_data = 0;
> +		complete ( &a->done );
> +		return;
> +	}
> +}

What is the purpose of BCAST_ALLOC_CHANNEL, BCAST_READ_BCAST, 
BCAST_WRITE_BCAST?

> +
> +static void
> +irm_lock_worker(struct fw_card *card, int rcode, void *payload,
> +		  size_t length, void *data)
> +{

Again a function which does anything.

> +	struct irm_thingy *a = data;
> +	struct client *client = a->client;
> +	u32 lout;
> +	u32 lin;
> +	u32 ld1;
> +	u64 offset;
> +	u64 chans;
> +
> +	if ( (rcode != RCODE_COMPLETE && rcode != RCODE_DUMMY) || length != 4) {
> +		fw_error ( "IRM call failed (%d %x %x)\n", a->do_what,
> + rcode, length );
> +		/* FIXME: retry on BUSY? */
> +		switch ( a->do_what ) {
> +
> +		case REALLOC_CHANS_HI:
> +			if ( rcode == RCODE_GENERATION ) {
> +				/*
> +				 * Bus reset storm.
> +				 * Another attempt to reallocate has already
> +				 * been spawned.
> +				 */
> +				goto unlock_free_and_ret;
> +			}
> +			lin = client->rabr_channels>>32;
> +			client->rabr_channels &= ~HIGH_CHANNELS;
> +			client->foc_channels &= ~HIGH_CHANNELS;

How is access to the channels bitmaps serialized?

> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, 0U, (u64)lin<<32 );
> +			goto free_and_ret;
> +
> +		case REALLOC_CHANS_LO:
> +			if ( rcode == RCODE_GENERATION ) {
> +				/*
> +				 * Bus reset storm.
> +				 * Another attempt to reallocate has already
> +				 * been spawned.
> +				 */
> +				goto unlock_free_and_ret;
> +			}
> +			lin = client->rabr_channels&LOW_CHANNELS;
> +			client->rabr_channels &= ~LOW_CHANNELS;
> +			client->foc_channels &= ~LOW_CHANNELS;
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, 0U, (u64)lin );
> +			goto free_and_ret;
> +
> +		case REALLOC_BANDWIDTH:
> +			if ( rcode == RCODE_GENERATION ) {
> +				/*
> +				 * Bus reset storm.
> +				 * Another attempt to reallocate has already
> +				 * been spawned.
> +				 */
> +				goto unlock_free_and_ret;
> +			}
> +			lin = client->rabr_bandwidth;
> +			client->rabr_bandwidth = 0;
> +			client->foc_bandwidth = 0;

How is access to the bandwidth variables serialized?

> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, lin, 0ULL );
> +			goto free_and_ret;
> +
> +		case FW_IRM_ALLOCATE_CHANNELS:
> +		case FW_IRM_FREE_CHANNELS:
> +		case FW_IRM_ALLOCATE_BANDWIDTH:
> +		case FW_IRM_FREE_BANDWIDTH:
> +		case ALLOC_CHANS_LO:
> +		case FREE_CHANS_LO:
> +			a->retval = -EIO;
> +			a->flags = 0;
> +			a->data = rcode;
> +			goto complete_and_ret;
> +
> +		case AUTO_FREE_CHANS_HI:
> +		case AUTO_FREE_CHANS_LO:
> +		case AUTO_FREE_BW:
> +			goto complete_and_ret;
> +
> +		default:
> +			BUG();
> +		}
> +	}
> +	memcpy(&lout, payload, 4 );
> +	if ( rcode == RCODE_COMPLETE && lout == a->lock_data[0] ) {
> +		switch ( a->do_what ) {

Oh no.  An if () cascade with huge switch () epics inside.

An if () block must not span several pages.

> +
> +		case REALLOC_CHANS_HI:
> +			fw_notify ( "HI done: %x %x \n", a->lock_data[0], a->lock_data[1] );
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_REALLOCATED, 0U,
> + client->rabr_channels&HIGH_CHANNELS );
> +			goto free_and_ret;

As I said yesterday, reallocation success notification is AFAIK unnecessary.

> +
> +		case REALLOC_CHANS_LO:
> +			fw_notify ( "LO done: %x %x \n", a->lock_data[0], a->lock_data[1] );
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_REALLOCATED, 0U,
> + client->rabr_channels&LOW_CHANNELS );
> +			goto free_and_ret;
> +
> +		case REALLOC_BANDWIDTH:
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_REALLOCATED, client->rabr_bandwidth, 0ULL );
> +			goto free_and_ret;
> +
> +		case FW_IRM_ALLOCATE_CHANNELS:

Can't the allocation be a blocking operation with its own 
do-a-single-thing callback?

Besides,
   - fw-card,
   - fw-cdev,
   - fw-device,
   - fw-sbp2
all have one or another blocking transaction functions.  I think it is 
time to factor those out into fw-transaction.c.  Then the transaction 
complete callbacks suddenly vanish from the higher level code.

(Or is irm_lock_worker not a callback but something else?)

> +			chans = a->data&HIGH_CHANNELS;
> +			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
> +				client->rabr_channels |= chans;
> +			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
> +				client->foc_channels |= chans;

Serialization?

> +			if ( ( a->data&LOW_CHANNELS  ) == 0 ) {
> +				a->retval = 0;
> +				a->flags = 0;
> +				goto complete_and_ret;
> +			}
> +			a->do_what = ALLOC_CHANS_LO;
> +			a->tmpval = cpu_to_be32(U32_MAX);
> +			rcode = RCODE_DUMMY;
> +			break;
> +
> +		case FW_IRM_FREE_CHANNELS:
> +			chans = a->data&HIGH_CHANNELS;
> +			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
> +				client->rabr_channels &= ~chans;
> +			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
> +				client->foc_channels &= ~chans;
> +			if ( ( a->data&LOW_CHANNELS  ) == 0 ) {
> +				a->retval = 0;
> +				a->flags = 0;
> +				goto complete_and_ret;
> +			}
> +			a->do_what = FREE_CHANS_LO;
> +			a->tmpval = cpu_to_be32(0U);
> +			rcode = RCODE_DUMMY;
> +			break;
> +
> +		case ALLOC_CHANS_LO:
> +			chans = a->data&LOW_CHANNELS;
> +			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
> +				client->rabr_channels |= chans;
> +			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
> +				client->foc_channels |= chans;
> +			a->retval = 0;
> +			a->flags = 0;
> +			goto complete_and_ret;
> +
> +		case FREE_CHANS_LO:
> +			chans = a->data&LOW_CHANNELS;
> +			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
> +				client->rabr_channels &= ~chans;
> +			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
> +				client->foc_channels &= ~chans;
> +			a->retval = 0;
> +			a->flags = 0;
> +			goto complete_and_ret;
> +
> +		case FW_IRM_ALLOCATE_BANDWIDTH:
> +			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
> +				client->rabr_bandwidth += a->data;
> +			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
> +				client->foc_bandwidth += a->data;
> +			a->retval = 0;
> +			a->flags = 0;
> +			goto complete_and_ret;
> +
> +		case FW_IRM_FREE_BANDWIDTH:
> +			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
> +				client->rabr_bandwidth -= a->data;
> +			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
> +				client->foc_bandwidth -= a->data;
> +			a->retval = 0;
> +			a->flags = 0;
> +			goto complete_and_ret;
> +
> +		case AUTO_FREE_CHANS_HI:
> +		case AUTO_FREE_CHANS_LO:
> +		case AUTO_FREE_BW:
> +			goto complete_and_ret;
> +
> +		default:
> +			BUG();
> +		}
> +	}
> +	lout = be32_to_cpu(lout);
> +	switch ( a->do_what ) {

I lost track where we are now.

> +
> +	case REALLOC_CHANS_HI:
> +		lin = client->rabr_channels>>32;
> +		if ( (lin & lout) != lin ) {
> +			u32 chan_lost;
> +
> +			chan_lost = lin & ~lout;
> +			fw_error ( "irm_lock_worker high channels lost %x %x %x\n", lin, lout, chan_lost );
> +			client->rabr_channels &= ~((u64)chan_lost<<32);
> +			client->foc_channels &= ~((u64)chan_lost<<32);
> +			send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
> + (u64)(chan_lost)<<32 );
> +			lin &= ~chan_lost;
> +			if ( ! lin ) {
> +				goto free_and_ret;
> +			}
> +		}
> +		ld1 = lout&~lin;
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
> +		break;
> +
> +	case REALLOC_CHANS_LO:
> +		lin = client->rabr_channels & LOW_CHANNELS;
> +		if ( (lin & lout) != lin ) {
> +			u32 chan_lost;
> +
> +			chan_lost = lin & ~lout;
> +			fw_error ( "irm_lock_worker: low channels lost %x %x %x\n", lin, lout, chan_lost );
> +			client->rabr_channels &= ~(u64)chan_lost;
> +			client->foc_channels &= ~(u64)chan_lost;
> +			send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
> + (u64)chan_lost );
> +			lin &= ~chan_lost;
> +			if ( ! lin ) {
> +				goto free_and_ret;
> +			}
> +		}
> +		ld1 = lout&~lin;
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +		break;
> +
> +	case REALLOC_BANDWIDTH:
> +		lin = client->rabr_bandwidth;
> +		if ( lin > lout ) {
> +			fw_error ( "irm_lock_worker: not enough bandwidth %x %x\n", lin, lout );
> +			client->rabr_bandwidth = 0;
> +			client->foc_bandwidth = 0;
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, lin, 0ULL );
> +			goto free_and_ret;
> +		}
> +		ld1 = lout - lin;
> +		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
> +		break;
> +
> +	case FW_IRM_ALLOCATE_CHANNELS:
> +		lin = a->data>>32;
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
> +		if ( (lout & lin) == 0 ) {
> +			/* No free channels to allocate */
> +			if ( a->data & LOW_CHANNELS ) {
> +				/* try to allocate the low channels */
> +				a->do_what = ALLOC_CHANS_LO;
> +				a->data &= LOW_CHANNELS;
> +				lout = U32_MAX;
> +				ld1 = ~a->data;
> +				offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +			} else {
> +				a->retval = 0; /* FIXME: or an error? */
> +				a->flags = 0; /* FIXME: or an error? */
> +				a->data = 0U;
> +				goto complete_and_ret;
> +			}
> +		} else
> +			ld1 = lout & ~lin;
> +		if ( rcode != RCODE_DUMMY ) {
> +			/* some channels in range can not be allocated */
> +			a->data &= ((u64)lout<<32) | LOW_CHANNELS;
> +		}
> +		break;
> +
> +	case FW_IRM_FREE_CHANNELS:
> +		lin = a->data>>32;
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
> +		if ( ( lout & lin ) == lin ) {
> +			/* no allocated channels to free */
> +			if ( a->data&LOW_CHANNELS ) {
> +				/* try to free the low channels */
> +				a->do_what = FREE_CHANS_LO;
> +				a->data &= LOW_CHANNELS;
> +				lout = 0;
> +				ld1 = a->data;
> +				offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +			} else {
> +				a->retval = 0; /* FIXME: or an error? */
> +				a->flags = 0; /* FIXME: or an error? */
> +				a->data = 0U;
> +				goto complete_and_ret;
> +			}
> +		} else
> +			ld1 = lout | lin;
> +		if ( rcode != RCODE_DUMMY ) {
> +			/* some channels in range are already free */
> +			a->data &= (~(u64)lout<<32) | LOW_CHANNELS;
> +		}
> +		break;
> +
> +	case ALLOC_CHANS_LO:
> +		lin = a->data&LOW_CHANNELS;
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +		if ( (lout & lin) == 0 ) {
> +			/* no channels to allocate succeeded */
> +			a->retval = 0; /* FIXME: or an error? */
> +			a->flags = 0; /* FIXME: or an error? */
> +			a->data = 0U;
> +			goto complete_and_ret;
> +		}
> +		if ( rcode != RCODE_DUMMY ) {
> +			/* some channels in range were already allocated */
> +			a->data &= HIGH_CHANNELS | lout;
> +		}
> +		ld1 = lout & ~lin;
> +		break;
> +
> +	case FREE_CHANS_LO:
> +		lin = a->data&LOW_CHANNELS;
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +		if ( ( lout & lin ) == lin ) {
> +			/* no channels to free succeded */
> +			a->retval = 0; /* FIXME: or an error? */
> +			a->flags = 0; /* FIXME: or an error? */
> +			a->data = 0U;
> +			goto complete_and_ret;
> +		}
> +		if ( rcode != RCODE_DUMMY ) {
> +			/* some channels in range were already free */
> +			a->data &= HIGH_CHANNELS | ~lout;
> +		}
> +		ld1 = lout | lin;
> +		break;
> +
> +	case FW_IRM_ALLOCATE_BANDWIDTH:
> +		lin = a->data;
> +		if ( lin > lout ) {
> +			a->retval = 0; /* FIXME: or an error? */
> +			a->flags = 0; /* FIXME: or an error? */
> +			a->data = 0U;
> +			goto complete_and_ret;
> +		}
> +		ld1 = lout - a->data;
> +		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
> +		break;
> +
> +	case FW_IRM_FREE_BANDWIDTH:
> +		if ( lout + a->data > MAXIMUM_BANDWIDTH ) {
> +			fw_notify ( "freeing more than max bandwidth\n" );
> +			ld1 = MAXIMUM_BANDWIDTH;
> +		} else
> +			ld1 = lout + a->data;
> +		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
> +		break;
> +
> +	case AUTO_FREE_CHANS_HI:
> +		ld1 = lout | (client->foc_channels>>32);
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
> +		break;
> +
> +	case AUTO_FREE_CHANS_LO:
> +		ld1 = lout | (client->foc_channels&LOW_CHANNELS);
> +		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +		break;
> +
> +	case AUTO_FREE_BW:
> +		ld1 = lout + client->foc_bandwidth;
> +		if ( ld1 > MAXIMUM_BANDWIDTH )
> +			ld1 = MAXIMUM_BANDWIDTH;
> +		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
> +		break;
> +
> +	default:
> +		BUG();
> +	}
> +	a->lock_data[0] = cpu_to_be32(lout);
> +	a->lock_data[1] = cpu_to_be32(ld1);
> +	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
> +			card->irm_node->node_id, a->generation,
> +			card->irm_node->max_speed, offset, &a->lock_data[0], 8,
> +			irm_lock_worker, a);

Ditto:  You need to get the speed from the fw_device, not from the fw_node.

> +	return;
> +
> + unlock_free_and_ret:
> + free_and_ret:
> +	kfree(a);
> +	return;
> +
> + complete_and_ret:
> +	complete ( &a->done );
> +	return;
> +}
> +
> +static void
> +client_device_bus_reset(struct client *client)
>  {
>  	struct bus_reset *bus_reset;
> +	__u32 tmp;

Probably u32.

> +	struct irm_thingy *a;
> +	struct fw_card *card;
> +	int generation;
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
> +	if ( client->foc_bandwidth > client->rabr_bandwidth  )
> +		tmp = client->foc_bandwidth - client->rabr_bandwidth;
> +	else
> +		tmp = 0;
> +	if (   ( client->foc_channels & ~client->rabr_channels )
> +	    || tmp ) {
> +		/*
> +		 * free-on-close channels and bandwidth that aren't reallocated
> +		 * on bus reset were freed by the bus reset.
> +		 */
> +		send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST,
> + tmp, client->foc_channels & ~client->rabr_channels );
> +		client->foc_channels &= client->rabr_channels;
> +		client->foc_bandwidth -= tmp;
> +	}
> +	if ( client->rabr_channels & HIGH_CHANNELS ) {
> +		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +		if (a == NULL) {
> +			fw_notify("Out of memory reallocing high channels\n");
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, client->rabr_bandwidth, client->rabr_channels );
> +			client->foc_channels = 0ULL;
> +			client->rabr_channels = 0ULL;
> +			client->foc_bandwidth = 0U;
> +			client->rabr_bandwidth = 0U;
> +			return;
> +		}
> +		a->client = client;
> +		a->generation = generation;
> +		a->do_what = REALLOC_CHANS_HI;
> +		a->tmpval = cpu_to_be32(U32_MAX);
> +		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );

Hmm, seems like irm_lock_worker is both a callback /and/ something else.

> +	}
> +	if ( client->rabr_channels & LOW_CHANNELS ) {
> +		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +		if (a == NULL) {
> +			fw_notify("Out of memory reallocing low channels\n");
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, client->rabr_bandwidth,
> + client->rabr_channels&LOW_CHANNELS );
> +			client->foc_channels &= ~LOW_CHANNELS;
> +			client->rabr_channels &= ~LOW_CHANNELS;
> +			client->foc_bandwidth = 0U;
> +			client->rabr_bandwidth = 0U;
> +			return;
> +		}
> +		a->client = client;
> +		a->generation = generation;
> +		a->do_what = REALLOC_CHANS_LO;
> +		a->tmpval = cpu_to_be32(U32_MAX);
> +		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
> +	}
> +	if ( client->rabr_bandwidth ) {
> +		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +		if (a == NULL) {
> +			fw_notify("Out of memory reallocing bandwidth\n");
> +			send_resource_status ( client,
> + FW_CDEV_EVENT_RESOURCE_LOST, client->rabr_bandwidth, 0ULL );
> +			client->rabr_channels = 0U;
> +			client->rabr_bandwidth = 0U;
> +			return;
> +		}
> +		a->client = client;
> +		a->generation = generation;
> +		a->do_what = REALLOC_BANDWIDTH;
> +		a->tmpval = cpu_to_be32(MAXIMUM_BANDWIDTH);
> +		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
> +	}
> +}
> +
> +static int device_set_broadcast(struct device *dev, void *data)
> +{

Remove this.  I don't see any use for this in fw-cdev.

> +	struct fw_device *d = fw_device(dev);
> +	struct irm_thingy *a = data;
> +
> +	a->do_what = BCAST_READ_BCAST;
> +	fw_send_request ( d->card, &a->transaction,
> + TCODE_READ_QUADLET_REQUEST, d->node_id, a->generation, d->max_speed,
> + CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL, &a->lock_data[0], 4,
> + broadcast_worker, a );
> +	wait_for_completion ( &a->done );
> +	if ( a->got_data == be32_to_cpu(BROADCAST_CHANNEL_INITIAL) ) {
> +		a->do_what = BCAST_WRITE_BCAST;
> +		a->lock_data[0] = cpu_to_be32(BROADCAST_CHANNEL_INITIAL|BROADCAST_CHANNEL_VALID);
> +		fw_send_request ( d->card, &a->transaction,
> + TCODE_WRITE_QUADLET_REQUEST, d->node_id, a->generation, d->max_speed,
> + CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL, &a->lock_data[0], 4,
> + broadcast_worker, a );
> +		wait_for_completion ( &a->done );
> +		if ( a->got_data == 0 )
> +			fw_notify ( "Device %x broadcast channel updated\n", d->node_id );
> +	}
> +
> +	return 0;
>  }
>  
>  void fw_device_cdev_update(struct fw_device *device)
>  {
> -	for_each_client(device, queue_bus_reset_event);
> + 	if ( device->card->irm_node->node_id == device->node_id ) {
> +		struct irm_thingy *a;
> +
> +		/* We are IRM, and must do some extra work */

The if condition means "the device which is being updated is the IRM", 
not "we are IRM".

> +		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +		if (a != NULL) {
> +			a->client = NULL;
> +			a->generation = device->generation;
> +			a->do_what = BCAST_ALLOC_CHANNEL;
> +			a->lock_data[0] = cpu_to_be32(U32_MAX);
> +			a->lock_data[1] = cpu_to_be32(U32_MAX&~1);
> +			init_completion(&a->done);
> +			fw_send_request(device->card, &a->transaction,
> + TCODE_LOCK_COMPARE_SWAP, device->node_id, a->generation,
> + device->max_speed, CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> + &a->lock_data[0], 8, broadcast_worker, a);
> +			wait_for_completion ( &a->done );
> +			if ( a->do_what == BCAST_LOOP_DEVICES ) {
> +				device_for_each_child(device->card->device, a, device_set_broadcast);
> +			}
> +		} else
> +			fw_notify("Out of memory updating IRM\n");
> +	}

This if block looks like Bus Manager code to me.  This does not belong 
into fw-cdev.

It doesn't have anyting to do with userspace API extension for iso 
resource allocation.

And it is not required for anything anyway, as long as there is no IP 
over 1394 driver.

> +	for_each_client(device, client_device_bus_reset);
>  }
>  
>  static void wake_up_client(struct client *client)
> @@ -855,6 +1511,228 @@ static int ioctl_get_cycle_timer(struct 
>  	return 0;
>  }
>  
> +static void
> +release_irm_transaction(struct client *client, struct client_resource *resource)
> +{
> +	struct response *response =
> +		container_of(resource, struct response, resource);
> +
> +	fw_cancel_transaction(client->device->card, &response->transaction);
> +}

This is an exact copy of release_transaction().

[...]


Looks like I am at 60% of the patch now.  I quit for today.

(I started at the wrong end; I should have looked at and commented on 
the userspace API and nothing else.)

BTW, I will have very little time for FireWire drivers during this 
weekend and next week.
-- 
Stefan Richter
-=====-==--- -==- --==-
http://arcgraph.de/sr/



