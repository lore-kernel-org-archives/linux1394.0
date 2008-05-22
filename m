Message-ID: <59ad55d30805221116j42f5ed6fr867072cd4bd0b148@mail.gmail.com>
Date: Thu, 22 May 2008 14:16:06 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
In-Reply-To: <20080513152428.GA6427@redhat.com>
MIME-Version: 1.0
References: <20080513152428.GA6427@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, May 13, 2008 at 11:24 AM, Jay Fenlason <fenlason@redhat.com> wrote:
> This patch adds support for a new ioctl and three new events that
> allow applications to allocate and free ISO channels and bandwidth on
> the IRM.  This is surprisingly difficult to do in userspace without
> this patch, because the bus resent event only contains the node id of
> the IRM, which is difficult to map to the /dev/fw* device that one
> must open in order to send requests to it.

Nice work, detailed comments below.  Some overall comments:

We should put the irm code in a separate file in the stack and design
it so that it presents an interface for allocating resource within the
firewire stack (fw_irm_allocate_resources()).  Then the user space
ioctl interface should use that API to implement the ioctls.  I.e.
like all the other ioctls are done.  It enforces a good separation
between the irm logic and the user space interface mechanism, and we
could potentially use this for kernel fw drivers that need to allocate
resources.

Then split up the patch so that the first patch adds fw_irm.c and the
in-kernel infrastructure, then add a patch that adds the userspace
ioctl interface.  The in-kernel API should probably use a struct
fw_iso_resource object for tracking the allocations, so the API would
look like:

  int fw_allocate_iso_resources(struct fw_device *device, struct
fw_iso_resource *resource, int bandwidth, u64 channels)

and on success the function fills out the fw_iso_resource object with
the allocated channel and bandwith amount and adds it to its list of
resources allocated on that bus.  So the struct would look something
like:

  struct fw_iso_resource {
    int channel;
    int bandwidth;
    struct list_head link;
  };

In fw-cdev.c we then embed that struct and a struct client_resource in
a struct, which represents the client allocation; much like how the
struct address_handler works.  The deallocate resources ioctl then
just needs to call release_client_resource() and the fops->release()
handler will automatically free it on close.

> Please pay no attention to the numerous violations of the code
> formatting standards in this patch.  For now, we need to concentrate
> on the important stuff like "Is this a usable API?" and "How can we
> reduce the code footprint and prevent potential recursive stack
> overflows?"

It looks pretty good overall, but you can run that check patch script
on it to fix up the details.

> I've only tested this on an i386 box, so 64-bit and big-endian testing
> would be really helpful.  I'll clean them up en passent for try #2.
>
> I have a corresponding patch to libdc1394 which implements the
> userspace side of this patch.  With it, I can run two corianders, each
> capturing video from a different camera on the same bus.  I also have
> a test program that allows one to manually allocate and free
> resources.  Please contact me directly if you are interested in either
> of these.  I do not want to send the patch to the libdc1394 mailing
> list until the kernel-side interface is stable.
>
>                        -- JF
>
>
> This patch is
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>
>
>  firewire-cdev.h |  189 +++++++++++
>  fw-cdev.c       |  887 +++++++++++++++++++++++++++++++++++++++++++++++++++++++-
>  fw-device.c     |    1
>  fw-device.h     |    2
>  4 files changed, 1064 insertions(+), 15 deletions(-)
>
> --- linux-2.6.25.i686/include/linux/firewire-cdev.h     2008-04-16 22:49:44.000000000 -0400
> +++ ../../../firewire/firewire-2008-05-06/firewire-cdev.h       2008-05-09 13:46:30.000000000 -0400
> @@ -29,6 +29,9 @@
>  #define FW_CDEV_EVENT_RESPONSE         0x01
>  #define FW_CDEV_EVENT_REQUEST          0x02
>  #define FW_CDEV_EVENT_ISO_INTERRUPT    0x03
> +#define FW_CDEV_EVENT_IRM_RESPONSE     0x04

I'm thinking that it might be better to just make the allocate ioctl
blocking and skip this event... but not 100% sure... and if we keep
it, I think we should just use the resource_status struct for this and
add an FW_CDEV_EVENT_RESOURCE_ALLOCATED event that we send when the
first successful allocation happens.

> +#define FW_CDEV_EVENT_RESOURCE_LOST    0x05

> +#define FW_CDEV_EVENT_RESOURCE_REALLOCATED     0x06

This is sent when the kernel has successfully allocated the resources
again after a bus reset?  I don't think we need that.  As long as the
kernel notifies us when it lost an allocation, that should be
sufficient.  Another way to say this is: what would user space ever do
with this event?

>
>  /**
>  * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
> @@ -147,15 +150,66 @@ struct fw_cdev_event_iso_interrupt {
>  };
>
>  /**
> + * struct fw_cdev_event_irm_response - Sent when the IRM has gotten back to us
> + * after a request was sent to it
> + * @closure:   See &fw_cdev_event_common;
> + *             set by the corresponding %FW_CDEV_IOC_IRM_CALL ioctl
> + * @type:      See &fw_cdev_event_common; always %FW_CDEV_EVENT_IRM_RESPONSE
> + * @error:     If nonzero, the result failed.  It will be either an rcode
> + * @result:    If error is zero, the channel(s) or bandwidth queried, allocated,
> + *             or freed
> + *
> + * This event is sent when the device knows the results of a
> + * %FW_CDEV_IOC_IRM_CALL ioctl.  The result field's contents will vary
> + * depending on what the request field of the corresponding
> + * %FW_CDEV_IOC_IRM_CALL was.
> + */
> +struct fw_cdev_event_irm_response {
> +       __u64 closure;
> +       __u32 type;
> +       __u32 error;
> +       __u64 result;
> +};
> +
> +/**
> + * struct fw_cdev_event_resource status - Sent when resources have attempted
> + * to be reallocated after a bus reset event.
> + * @closure:   See &fw_cdev_event_common;
> + *             the same as the bus reset closure set by a previous
> + *             %FW_CDEV_GET_INFO ioctl

This should be the closure passed in when allocating the resource instead.

> + * @type:      See &fw_cdev_event_common; either %FW_CDEV_EVENT_RESOURCE_LOST
> + *             or FW_CDEV_EVENT_RESOURCE_REALLOCATED
> + * @bandwidth: If nonzero, the amount of bandwidth either reallocated or lost
> + * @channels:  If nonzero, a bitmask of the channels that were either
> + *             reallocated or lost
> + *
> + * This event is sent when the device has either successfully reallocated
> + * resources after a bus reset event, or when the device has stopped trying
> + * to reallocate them.
> + */
> +struct fw_cdev_event_resource_status {
> +       __u64 closure;
> +       __u32 type;
> +       __u32 bandwidth;
> +       __u64 channels;
> +};
> +
> +
> +/**
>  * union fw_cdev_event - Convenience union of fw_cdev_event_ types
>  * @common:        Valid for all types
>  * @bus_reset:     Valid if @common.type == %FW_CDEV_EVENT_BUS_RESET
>  * @response:      Valid if @common.type == %FW_CDEV_EVENT_RESPONSE
>  * @request:       Valid if @common.type == %FW_CDEV_EVENT_REQUEST
>  * @iso_interrupt: Valid if @common.type == %FW_CDEV_EVENT_ISO_INTERRUPT
> - *
> - * Convenience union for userspace use.  Events could be read(2) into a char
> - * buffer and then cast to this union for further processing.
> + * @irm_response:  Valid if @common.type == %FW_CDEV_EVENT_IRM_RESPONSE
> + * @resource_status Valid if @common.type == %FW_CDEV_EVENT_RESOURCE_LOST
> + *                or FW_CDEV_EVENT_RESOURCE_REALLOCATED
> + *
> + * Convenience union for userspace use.  Events could be read(2) into an
> + * appropriately aligned char buffer and then cast to this union for further
> + * processing.  Note that for a request or response event, the data[] may make
> + * the size of the full event larger than sizeof(union fw_cdev_event).
>  */
>  union fw_cdev_event {
>        struct fw_cdev_event_common common;
> @@ -163,6 +217,8 @@ union fw_cdev_event {
>        struct fw_cdev_event_response response;
>        struct fw_cdev_event_request request;
>        struct fw_cdev_event_iso_interrupt iso_interrupt;
> +       struct fw_cdev_event_irm_response irm_response;
> +       struct fw_cdev_event_resource_status resource_status;
>  };
>
>  #define FW_CDEV_IOC_GET_INFO           _IOWR('#', 0x00, struct fw_cdev_get_info)
> @@ -179,12 +235,14 @@ union fw_cdev_event {
>  #define FW_CDEV_IOC_START_ISO          _IOW('#', 0x0a, struct fw_cdev_start_iso)
>  #define FW_CDEV_IOC_STOP_ISO           _IOW('#', 0x0b, struct fw_cdev_stop_iso)
>  #define FW_CDEV_IOC_GET_CYCLE_TIMER    _IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
> +#define FW_CDEV_IOC_IRM_CALL           _IOW('#', 0x0d, struct fw_cdev_irm_request)
>
>  /* FW_CDEV_VERSION History
>  *
>  * 1   Feb 18, 2007:  Initial version.
> + * 2   Apr 22, 2008:  IRM call added
>  */
> -#define FW_CDEV_VERSION                1
> +#define FW_CDEV_VERSION                2
>
>  /**
>  * struct fw_cdev_get_info - General purpose information ioctl
> @@ -474,4 +532,127 @@ struct fw_cdev_get_cycle_timer {
>        __u32 cycle_timer;
>  };
>
> +/* FIXME: add more documentation of errors */
> +/*
> + * These may be returned in the error field of a FW_CDEV_EVENT_IRM_RESPONSE
> + * event.  BAD_CHANNEL means the channel was already allocated/freed, and
> + * INSUFFICIENT_BANDWIDTH means that the IRM had already allocated enough
> + * bandwidth to other devices that it could not fufill the bandwidth allocation
> + * request.
> + */
> +
> +#define BAD_CHANNEL                    0x8000
> +#define INSUFFICIENT_BANDWIDTH         0x8001

These need to be properly namespaced: FW_CDEV_BAD_CHANNEL,
FW_CDEV_INSUFFICIENT_BANDWIDTH. Though, on second thought, I think we
should just reuse the resource status event as described above and
retur ALLOCATION_LOST when it fails... in a sense it is really the
same error case.

> +/*
> + * These bits may be set on the flags variable of channel and bandwidth
> + * allocation requests.
> + *
> + * If FW_IRM_REALLOC_AFTER_RESET is set, the kernel
> + * will attempt to automatically reallocate the resource after a bus reset,
> + * and will send FW_CDEV_EVENT_RESOURCE_{LOST,REALLOCATED} events to show
> + * whether succeeded or failed.
> + * if FW_IRM_KEEP_ALLOCATED is set, the kernel will not attempt to
> + * automatically free the resource when the device node is closed.  You
> + * should set this flag if the resource is going to be used by an external
> + * device (like a camera) that will continue to use the resource even if the
> + * host computer crashes.
> + */
> +#define FW_IRM_REALLOC_AFTER_RESET     0x01

I don't think you would ever not want this.  The less user space has
to deal with bus resets the better.

> +#define FW_IRM_KEEP_ALLOCATED          0x02
> +/* These are the requests you can make with an FW_CDEV_IOC_IRM_CALL ioctl */

These should all be toplevel ioctl numbers. No need to introcude
nested command codes, there's plenty of ioctl numbers.  They can use
the same struct if that's convenient.

> +/*
> + * The data field of the request is ignored.
> + * The result field of the corresponding IRM_RESPONSE event will contain a
> + * bitmask of the channels that the IRM lists as free.
> + */
> +#define FW_IRM_GET_FREE_CHANNELS       0x00

As with the get_free_bandwidth request below, asking for free channels
before allocating is racy and applications generally have no interest
in what channels are available, just whether or not they can allocate
one and which channel they got.

> +/*
> + * The data field of the request contains the number of the channel to
> + * allocate, or 64 to allocate any free channel.
> + * The result field of the corresponding IRM_RESPONSE event will contain
> + * the number of the channel (0-63) that was allocated.
> + */
> +#define FW_IRM_ALLOCATE_CHANNEL                0x01
> +
> +/*
> + * The data field of the request contains the number of the channel to free.
> + * The result field of the corresponding IRM_RESPONSE event will contain
> + * the number of the channel (0-63) that was freed.
> + */
> +#define FW_IRM_FREE_CHANNEL            0x02
> +
> +/*
> + * The data field of the request is ignored.
> + * If the flags field of the request has FW_IRM_REALLOC_AFTER_RESET bit set
> + * the result field of the corresponding IRM_RESPONSE event will contain
> + * a bitmask of the channels that the kernel will attempt to reallocated
> + * after a bus reset event.  Otherwise it will contain a bitmask of the
> + * channels that the kernel will attempt to free when the device is closed.
> + */
> +#define FW_IRM_GET_ALLOCATED_CHANNELS  0x03

I don't think we need this.  The application should be able to keep
track of this itself.

> +
> +/*
> + * Not yet implemented.  When it is, it will allow you to change whether a
> + * particular channels will be automatically reallocated after a bus reset,
> + * and/or freed when the device is closed.
> + * The data field of the request will contain the channel to twiddle.
> + */
> +#define FW_IRM_CHANGE_CHANNEL_STATE    0x04

Again, I don't see a big use case for this: when you allocate, you
should know at that time whether the allocation needs to stick around
or not.  And either way, we can add stuff later, so let's just leave
it out for now.

> +/*
> + * The result field of the corresponding IRM_RESPONSE event will contain the
> + * amount of bandwidth that the IRM lists as free.
> + * The data field of the request is ignored.
> + */
> +#define FW_IRM_GET_FREE_BANDWIDTH      0x05

This shouldn't be necessary.  It's inherently racy to test for enough
bandwidth before allocating - the only way to know whether enuogh is
available is to try to allocate it and see if that fails.

> +/*
> + * The result field of the corresponding IRM_RESPONSE event will contain the
> + * amount of bandwidth that was allocated.
> + * The data field of the request contains the amount of bandwidth to allocate.
> + */
> +#define FW_IRM_ALLOCATE_BANDWIDTH      0x06

I'm thinking that maybe we should fold channel and bandwidth
allocation into one ioctl - FW_CDEV_IOC_ALLOCATE_RESOURCES.  It takes
a bandwidth amount and a 64-bit mask of valid channels and allocates
the bandwidth and one of the valid channels.  This returns a resource
as Stefan suggested and can be free using free_resources.  Either the
requested bandwidth can be zero or the channel mask can be zero if you
want only bw or only a channel.

> +/*
> + * The result field of the corresponding IRM_RESPONSE event will contain the
> + * amount of bandwidth that was freed.
> + * The data field of the request contains the amount of bandwidth to allocate.
> + */
> +#define FW_IRM_FREE_BANDWIDTH          0x07
> +
> +/*
> + * If the flags field of the request has FW_IRM_REALLOC_AFTER_RESET bit set
> + * the result field of the corresponding IRM_RESPONSE event will contain
> + * the amount of bandwidth that the kernel will attempt to reallocated
> + * after a bus reset event.  Otherwise it will contain the amount of bandwidth
> + * that the kernel will attempt to free when the device is closed.
> + * The data field of the request is ignored.
> + */
> +#define FW_IRM_GET_ALLOCATED_BANDWIDTH 0x08

Again, this is something the application should be able to track
itself, if it needs to.

> +/*
> + * Not yet implemented.  When it is, it will allow you to change whether
> + * bandwidth will be automatically reallocated after a bus reset,
> + * and/or freed when the device is closed.
> + * The data field of the request will contain the bandwidth to twiddle.
> + */
> +#define FW_IRM_CHANGE_BANDWIDTH_STATE  0x09

See change_channel_state above.

> +/*
> + * If the IRM is OHCI 1.1 capable, the result field of the corresponding
> + * IRM_RESPONSE event will contain the channel number of the broadcast
> + * channel.  On all of the host controllers I have to hand it returns an error.
> + * The data and flags fields of the request are ignored.
> + */
> +#define FW_IRM_GET_BROADCAST_CHANNEL   0x0a
> +
> +struct fw_cdev_irm_request {
> +       __u64 closure;
> +       __u64 data;
> +       __u32 request;
> +       __u32 flags;
> +};
> +
>  #endif /* _LINUX_FIREWIRE_CDEV_H */
> --- linux-2.6.25.i686/drivers/firewire/fw-cdev.c        2008-05-08 16:23:37.000000000 -0400
> +++ ../../../firewire/firewire-2008-05-06/fw-cdev.c     2008-05-09 14:23:46.000000000 -0400
> @@ -73,6 +73,33 @@ struct iso_interrupt {
>        struct fw_cdev_event_iso_interrupt interrupt;
>  };
>
> +struct resource_status {
> +       struct event event;
> +       struct fw_cdev_event_resource_status status;
> +};
> +
> +struct irm_response {
> +       struct event event;
> +       struct fw_transaction transaction;
> +       struct client *client;
> +       struct client_resource resource;
> +       u32 do_what;
> +       u32 flags;
> +       u64 data;
> +       int generation;
> +       u32 got_data;
> +       u32 lock_data[2];
> +       struct fw_cdev_event_irm_response response;
> +};
> +#define MAXIMUM_BANDWIDTH               4915
> +/*
> + * Because of the hoopyness of big-endian addressing, "high" channels are #0-31
> + * and "low" channels are 32-63.
> + */
> +#define HIGH_CHANNELS  0xFFFFFFFF00000000ULL
> +#define LOW_CHANNELS   0xFFFFFFFFULL
> +#define U32_MAX                0xFFFFFFFFU
> +
>  struct client {
>        u32 version;
>        struct fw_device *device;
> @@ -89,6 +116,13 @@ struct client {
>        unsigned long vm_start;
>
>        struct list_head link;
> +       /*
> +        * Resources allocated by this client on the IRM
> +        */
> +       u32 foc_bandwidth;      /* free this bandwidth on close */
> +       u32 rabr_bandwidth;     /* (attempt to) reallocate this bandwidth after a bus reset */
> +       u64 foc_channels;       /* Free these channels on close */
> +       u64 rabr_channels;      /* (attempt to) Reallocate these channels after a bus reset */
>  };
>
>  static inline void __user *
> @@ -127,9 +161,9 @@ static int fw_device_op_open(struct inod
>
>        file->private_data = client;
>
> -       spin_lock_irqsave(&device->card->lock, flags);
> +       spin_lock_irqsave(&device->client_list_lock, flags);
>        list_add_tail(&client->link, &device->client_list);
> -       spin_unlock_irqrestore(&device->card->lock, flags);
> +       spin_unlock_irqrestore(&device->client_list_lock, flags);

You introduce a new spin lock?  You should split that out in a
separate patch and explain why it's necessary.

>        return 0;
>  }
> @@ -221,22 +255,218 @@ static void
>  for_each_client(struct fw_device *device,
>                void (*callback)(struct client *client))
>  {
> -       struct fw_card *card = device->card;
>        struct client *c;
>        unsigned long flags;
>
> -       spin_lock_irqsave(&card->lock, flags);
> +       spin_lock_irqsave(&device->client_list_lock, flags);
>
>        list_for_each_entry(c, &device->client_list, link)
>                callback(c);
>
> -       spin_unlock_irqrestore(&card->lock, flags);
> +       spin_unlock_irqrestore(&device->client_list_lock, flags);
> +}
> +
> +static void
> +send_resource_status ( struct client *client, __u32 type, __u32 bandwidth, __u64 channels )
> +{
> +       struct resource_status *r;
> +
> +       r = kzalloc ( sizeof(*r), GFP_ATOMIC );
> +       if (r == NULL) {
> +               fw_notify("Out of memory when allocating resource status event\n");
> +               return;
> +       }
> +       r->status.closure = client->bus_reset_closure;
> +       r->status.type = type;
> +       r->status.bandwidth = bandwidth;
> +       r->status.channels = channels;
> +       queue_event(client, &r->event, &r->status, sizeof(r->status), NULL, 0);
> +}
> +
> +struct allocy_thingy {

I'll assume this struct name is one of those "violations of the code
formatting standard" you mentioned earlier.

> +       struct fw_transaction transaction;
> +       struct client *client;
> +       u32 generation;
> +       u32 lock_data[2];
> +};
> +
> +static void
> +irm_realloc_chans_hi(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)

To expand on the above: please use descriptive names and avoid
arbitrary abbreviations (chans).

> +{
> +       struct allocy_thingy *a = data;
> +       u32 ch;
> +       u32 rhi;
> +
> +       if ( rcode == RCODE_GENERATION ) {
> +               /* Bus reset storm.  Another attempt to reallocate has already been spawned */
> +               kfree(a);
> +               return;
> +       }
> +       rhi = a->client->rabr_channels>>32;
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               fw_error ( "chan hi realloc failed (%x %x): Channels %x00000000 freed\n", rcode, length, rhi );
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_LOST, 0U,
> + a->client->rabr_channels&HIGH_CHANNELS );
> +               a->client->rabr_channels &= ~HIGH_CHANNELS;
> +               a->client->foc_channels &= ~HIGH_CHANNELS;
> +               kfree(a);
> +               return;
> +       }
> +       memcpy(&ch, payload, 4 );
> +       if ( ch == a->lock_data[0] ) {
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_REALLOCATED,
> + 0, a->client->rabr_channels&HIGH_CHANNELS );
> +               kfree(a);
> +               return;
> +       }
> +       fw_error("chan hi realloc failed, trying again (%x %x %x)\n", ch, a->lock_data[0], rhi );
> +       ch = be32_to_cpu(ch);
> +       if ( (rhi & ch) != rhi ) {
> +               u32 chan_lost;
> +
> +               chan_lost = rhi & ~ch;
> +               fw_error ( "irm_realloc_chans_hi: Some channels lost %x %x\n", rhi, chan_lost );
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
> + (u64)(chan_lost)<<32 );
> +               a->client->rabr_channels &= ~((u64)chan_lost<<32);
> +               a->client->foc_channels &= ~((u64)chan_lost<<32);
> +               rhi &= ~chan_lost;
> +               if ( ! rhi ) {
> +                       kfree(a);
> +                       return;
> +               }
> +       }
> +       a->lock_data[0] = cpu_to_be32(ch);
> +       a->lock_data[1] = cpu_to_be32(ch&~rhi);
> +       fw_send_request(card, &a->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       a->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> +                       &a->lock_data[0], 8,
> +                       irm_realloc_chans_hi, a);
> +}
> +
> +static void
> +irm_realloc_chans_lo(struct fw_card *card, int rcode,
> +                     void *payload, size_t length, void *data)
> +{
> +       struct allocy_thingy *a = data;
> +       u32 ch;
> +       u32 rlo;
> +
> +       if ( rcode == RCODE_GENERATION ) {
> +               /* Bus reset storm.  Another attempt to reallocate has already been spawned */
> +               kfree(a);
> +               return;
> +       }
> +       rlo = a->client->rabr_channels&LOW_CHANNELS;
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               fw_error ( "chan lo realloc failed %x %x: channels %x not realloced\n", rcode, length, rlo );
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
> + rlo );
> +               a->client->rabr_channels &= ~(u64)rlo;
> +               a->client->foc_channels &= ~(u64)rlo;
> +               kfree(a);
> +               return;
> +       }
> +       memcpy(&ch, payload, 4 );
> +       if ( ch == a->lock_data[0] ) {
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_REALLOCATED,
> + 0, rlo );
> +               kfree(a);
> +               return;
> +       }
> +       ch = be32_to_cpu(ch);
> +       if ( (rlo&ch) != rlo ) {
> +               u32 chan_lost;
> +
> +               chan_lost = rlo & ~ch;
> +               fw_error ( "irm_realloc_chans_lo: some channels lost %x %x\n", rlo, chan_lost );
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
> + (u64)chan_lost );
> +               a->client->rabr_channels &= ~(u64)chan_lost;
> +               a->client->foc_channels &= ~(u64)chan_lost;
> +               rlo &= ~chan_lost;
> +               if ( ! rlo ) {
> +                       kfree(a);
> +                       return;
> +               }
> +       }
> +       a->lock_data[0] = cpu_to_be32(ch);
> +       a->lock_data[1] = cpu_to_be32(ch&~rlo);
> +       fw_send_request(card, &a->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       a->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
> +                       &a->lock_data[0], 8,
> +                       irm_realloc_chans_lo, a);
> +}
> +
> +static void
> +irm_realloc_bandwidth(struct fw_card *card, int rcode,
> +                     void *payload, size_t length, void *data)
> +{
> +       struct allocy_thingy *a = data;
> +       u32 bw;
> +       u32 ld1;
> +
> +       if ( rcode == RCODE_GENERATION ) {
> +               /* Bus reset storm.  Another attempt to reallocate has already been spawned */
> +               kfree(a);
> +               return;
> +       }
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               fw_error ( "bandwith realloc failed %x %x: %u bandwidth lost\n", rcode, length, a->client->rabr_bandwidth );
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_LOST, a->client->rabr_bandwidth,
> + 0ULL );
> +               a->client->rabr_bandwidth = 0;
> +               a->client->foc_bandwidth = 0;
> +               kfree(a);
> +               return;
> +       }
> +       memcpy(&bw, payload, 4 );
> +       if ( bw == a->lock_data[0] ) {
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_REALLOCATED,
> + a->client->rabr_bandwidth, 0ULL );
> +               kfree(a);
> +               return;
> +       }
> +       bw = be32_to_cpu(bw);
> +       if ( a->client->rabr_bandwidth > bw ) {
> +               fw_error ( "irm_realloc_bandwidth: not enough bandwidth %x %x\n", a->client->rabr_bandwidth, bw  );
> +               send_resource_status ( a->client, FW_CDEV_EVENT_RESOURCE_LOST, a->client->rabr_bandwidth,
> + 0ULL );
> +               a->client->rabr_bandwidth = 0;
> +               a->client->foc_bandwidth = 0;
> +               kfree(a);
> +               return;
> +       }
> +       ld1 = bw - a->client->rabr_bandwidth;
> +       a->lock_data[0] = cpu_to_be32(bw);
> +       a->lock_data[1] = cpu_to_be32(ld1);
> +       fw_send_request(card, &a->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       a->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
> +                       &a->lock_data[0], 8,
> +                       irm_realloc_bandwidth, a);
>  }

As you mention yourself, there's a lot of code duplication here and
we'll need to refactor it a bit.  I imagine the callback to handle the
lock respone can shared to some extent.  All the code to handle the
different rcodes and the logic to resend is pretty much the same -
maybe pass in a resource_type enum and switch on that in the middle of
the function to do the resource type specific stuff... I dunno.

>  static void
> -queue_bus_reset_event(struct client *client)
> +handle_device_bus_reset(struct client *client)
>  {
>        struct bus_reset *bus_reset;
> +       __u32 tmp;
> +       struct allocy_thingy *a;
> +       struct fw_card *card;
> +       int generation;
>
>        bus_reset = kzalloc(sizeof(*bus_reset), GFP_ATOMIC);
>        if (bus_reset == NULL) {
> @@ -248,11 +478,104 @@ queue_bus_reset_event(struct client *cli
>
>        queue_event(client, &bus_reset->event,
>                    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0);
> +       if ( client->foc_bandwidth > client->rabr_bandwidth  )
> +               tmp = client->foc_bandwidth - client->rabr_bandwidth;
> +       else
> +               tmp = 0;
> +       if (   ( client->foc_channels & ~client->rabr_channels )
> +           || tmp ) {
> +               /*
> +                * free-on-close channels and bandwidth that aren't reallocated
> +                * on bus reset were freed by the bus reset.
> +                */
> +               send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST, tmp,
> + client->foc_channels & ~client->rabr_channels );
> +               client->foc_channels &= ~client->rabr_channels;
> +               client->foc_bandwidth -= tmp;
> +       }
> +       card = client->device->card;
> +       generation = client->device->generation;
> +       if ( client->rabr_channels & HIGH_CHANNELS ) {
> +               a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +               if (a == NULL) {
> +                       fw_notify("Out of memory reallocing high channels\n");
> +                       send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST,
> + client->rabr_bandwidth, client->rabr_channels );
> +                       client->foc_channels = 0ULL;
> +                       client->rabr_channels = 0ULL;
> +                       client->foc_bandwidth = 0U;
> +                       client->rabr_bandwidth = 0U;
> +                       return;
> +               }
> +               a->client = client;
> +               a->generation = generation;
> +               a->lock_data[0] = cpu_to_be32(U32_MAX);
> +               a->lock_data[1] = cpu_to_be32(~(client->rabr_channels>>32));
> +               fw_send_request(card, &a->transaction,
> +                               TCODE_LOCK_COMPARE_SWAP,
> +                               card->irm_node->node_id,
> +                               a->generation,
> +                               card->irm_node->max_speed,
> +                               CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> +                               &a->lock_data[0], 8,
> +                               irm_realloc_chans_hi, a);
> +       }
> +       if ( client->rabr_channels & LOW_CHANNELS ) {
> +               a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +               if (a == NULL) {
> +                       fw_notify("Out of memory reallocing low channels\n");
> +                       send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST,
> + client->rabr_bandwidth, client->rabr_channels&LOW_CHANNELS );
> +                       client->foc_channels &= ~LOW_CHANNELS;
> +                       client->rabr_channels &= ~LOW_CHANNELS;
> +                       client->foc_bandwidth = 0U;
> +                       client->rabr_bandwidth = 0U;
> +                       return;
> +               }
> +               a->client = client;
> +               a->generation = generation;
> +               a->lock_data[0] = cpu_to_be32(U32_MAX);
> +               a->lock_data[1] = cpu_to_be32(~(client->rabr_channels & LOW_CHANNELS));
> +               fw_send_request(card, &a->transaction,
> +                               TCODE_LOCK_COMPARE_SWAP,
> +                               card->irm_node->node_id,
> +                               generation,
> +                               card->irm_node->max_speed,
> +                               CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
> +                               &a->lock_data[0], 8,
> +                               irm_realloc_chans_lo, a);
> +       }
> +       if ( client->rabr_bandwidth ) {
> +               u32 bw;
> +
> +               a = kzalloc ( sizeof(*a), GFP_ATOMIC );
> +               if (a == NULL) {
> +                       fw_notify("Out of memory reallocing bandwidth\n");
> +                       send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST,
> + client->rabr_bandwidth, 0ULL );
> +                       client->rabr_channels = 0U;
> +                       client->rabr_bandwidth = 0U;
> +                       return;
> +               }
> +               a->client = client;
> +               a->generation = generation;
> +               a->lock_data[0] = cpu_to_be32(MAXIMUM_BANDWIDTH);
> +               bw = MAXIMUM_BANDWIDTH-client->rabr_bandwidth;
> +               a->lock_data[1] = cpu_to_be32(bw);
> +               fw_send_request(card, &a->transaction,
> +                               TCODE_LOCK_COMPARE_SWAP,
> +                               card->irm_node->node_id,
> +                               generation,
> +                               card->irm_node->max_speed,
> +                               CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
> +                               &a->lock_data[0], 8,
> +                               irm_realloc_bandwidth, a);
> +       }
>  }
>
>  void fw_device_cdev_update(struct fw_device *device)
>  {
> -       for_each_client(device, queue_bus_reset_event);
> +       for_each_client(device, handle_device_bus_reset);
>  }
>
>  static void wake_up_client(struct client *client)
> @@ -850,6 +1173,373 @@ static int ioctl_get_cycle_timer(struct
>        return 0;
>  }
>
> +static void
> +release_irm_transaction(struct client *client, struct client_resource *resource)
> +{
> +       struct response *response =
> +               container_of(resource, struct response, resource);
> +
> +       fw_cancel_transaction(client->device->card, &response->transaction);
> +}
> +
> +static void send_irm_reply(struct irm_response *r, u32 err, u64 res ) {
> +       unsigned long flags;
> +       struct client *client = r->client;
> +
> +       spin_lock_irqsave(&client->lock, flags);
> +       list_del(&r->resource.link);
> +       spin_unlock_irqrestore(&client->lock, flags);
> +       r->response.type        = FW_CDEV_EVENT_IRM_RESPONSE;
> +       r->response.error       = err;
> +       r->response.result      = res;
> +       queue_event(client, &r->event, &r->response, sizeof(r->response),
> +                   NULL, 0);
> +}
> +
> +static void
> +step4_irm_c_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)
> +{
> +       struct irm_response *response = data;
> +       u32 ch;
> +       u64 chan_bit;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               send_irm_reply ( response, rcode, 0 );
> +               return;
> +       }
> +       memcpy(&ch, payload, 4 );
> +       if ( response->lock_data[0] != ch ) {
> +               send_irm_reply ( response, BAD_CHANNEL, 0 );
> +               return;
> +       }
> +       chan_bit = 1ULL<<(63-response->data);
> +       if ( response->flags & FW_IRM_REALLOC_AFTER_RESET ) {
> +               if ( response->do_what == FW_IRM_ALLOCATE_CHANNEL )
> +                       response->client->rabr_channels |= chan_bit;
> +               else
> +                       response->client->rabr_channels &= ~chan_bit;
> +       }
> +       if ( ( response->flags & FW_IRM_KEEP_ALLOCATED ) == 0 ) {
> +               if ( response->do_what == FW_IRM_ALLOCATE_CHANNEL )
> +                       response->client->foc_channels |= chan_bit;
> +               else
> +                       response->client->foc_channels &= ~chan_bit;
> +       }
> +       send_irm_reply (response, 0, response->data );
> +}
> +
> +static void
> +step3_irm_c_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)
> +{
> +       struct irm_response *response = data;
> +       u32 lo;
> +       u64 channels;
> +       u64 mychannel;
> +       u64 oldchannels;
> +       unsigned long long addr;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               send_irm_reply ( response, rcode, 0 );
> +               return;
> +       }
> +
> +       memcpy(&lo, payload, 4 );
> +       channels = ((u64)be32_to_cpu(response->got_data)<<32) | be32_to_cpu(lo);
> +       oldchannels = channels;
> +       switch ( response->do_what ) {
> +
> +       case FW_IRM_GET_FREE_CHANNELS:
> +               send_irm_reply ( response, 0, channels );
> +               return;
> +
> +       case FW_IRM_ALLOCATE_CHANNEL:
> +               if ( response->data < 64 ) {
> +                       mychannel = 1ULL<<(63-response->data);
> +                       if ( (channels & mychannel) == 0 ) {
> +                               send_irm_reply ( response, BAD_CHANNEL, 0 );
> +                               return;
> +                       }
> +               } else {
> +                       u32 tmp;
> +
> +                       if ( response->got_data == 0 && lo == 0 ) {
> +                               send_irm_reply ( response, BAD_CHANNEL, 0 );
> +                               return;
> +                       }
> +                       if ( response->got_data ) {
> +                               tmp = 32 - fls(be32_to_cpu(response->got_data));
> +                       } else {
> +                               tmp = 64 - fls(be32_to_cpu(lo));
> +                       }
> +                       response->data = tmp;
> +                       mychannel = 1ULL<<(63-tmp);
> +               }
> +               channels &= ~mychannel;
> +               break;
> +
> +       case FW_IRM_FREE_CHANNEL:
> +               if ( response->data > 63 ) {
> +                       send_irm_reply ( response, BAD_CHANNEL, 0 );
> +                       return;
> +               }
> +               mychannel = 1ULL<<(63-response->data);
> +               if ( (channels & mychannel) != 0 ) {
> +                       send_irm_reply ( response, BAD_CHANNEL, 0 );
> +                       return;
> +               }
> +               channels |= mychannel;
> +               break;
> +
> +       default:
> +               BUG();
> +       }
> +       if ( ( oldchannels & LOW_CHANNELS ) != ( channels & LOW_CHANNELS ) ) {
> +               addr = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
> +               response->lock_data[0] = cpu_to_be32(oldchannels & LOW_CHANNELS);
> +               response->lock_data[1] = cpu_to_be32(channels & LOW_CHANNELS);
> +       } else {
> +               addr = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
> +               response->lock_data[0] = cpu_to_be32(oldchannels>>32);
> +               response->lock_data[1] = cpu_to_be32(channels>>32);
> +       }
> +       fw_send_request(card, &response->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       response->generation,
> +                       card->irm_node->max_speed,
> +                       addr,
> +                       &response->lock_data[0], 8,
> +                       step4_irm_c_transaction, response);
> +}
> +
> +static void
> +step2_irm_c_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)
> +{
> +       struct irm_response *response = data;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               send_irm_reply ( response, rcode, 0 );
> +               return;
> +       }
> +
> +       memcpy(&response->got_data, payload, 4 );
> +       fw_send_request(card, &response->transaction,
> +                       TCODE_READ_QUADLET_REQUEST,
> +                       card->irm_node->node_id,
> +                       response->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
> +                       &response->got_data, 4,
> +                       step3_irm_c_transaction, response);
> +}
> +
> +/* mutual recursion */
> +static void
> +finish_irm_bw_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data);
> +
> +static void irm_bw_alloc ( struct fw_card *card, struct irm_response *response, u32 bw ) {
> +       u32 ld1;
> +
> +       bw = be32_to_cpu(bw);
> +       switch ( response->do_what ) {
> +       case FW_IRM_GET_FREE_BANDWIDTH:
> +               send_irm_reply ( response, 0, bw );
> +               return;
> +
> +       case FW_IRM_ALLOCATE_BANDWIDTH:
> +               if ( bw < response->data ) {
> +                       send_irm_reply ( response, INSUFFICIENT_BANDWIDTH, 0 );
> +                       return;
> +               }
> +               ld1 = bw - response->data;
> +               break;
> +
> +       case FW_IRM_FREE_BANDWIDTH:
> +               response->lock_data[0] = cpu_to_be32(bw);
> +               if ( bw + response->data > MAXIMUM_BANDWIDTH ) {
> +                       fw_notify ( "freeing more than max bandwidth\n" );
> +                       ld1 = MAXIMUM_BANDWIDTH;
> +               } else
> +                       ld1 = bw + response->data;
> +               break;
> +
> +       default:
> +               BUG();
> +       }
> +       response->lock_data[0] = cpu_to_be32(bw);
> +       response->lock_data[1] = cpu_to_be32(ld1);
> +       fw_send_request(card, &response->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       response->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
> +                       &response->lock_data[0], 8,
> +                       finish_irm_bw_transaction, response);
> +}
> +
> +static void
> +finish_irm_bw_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)
> +{
> +       struct irm_response *response = data;
> +       u32 bw;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               send_irm_reply ( response, rcode, 0 );
> +               return;
> +       }
> +       memcpy(&bw, payload, 4 );
> +       if ( response->lock_data[0] != bw ) {
> +               irm_bw_alloc ( card, response, bw );
> +               return;
> +       }
> +       if ( response->flags & FW_IRM_REALLOC_AFTER_RESET ) {
> +               if ( response->do_what == FW_IRM_ALLOCATE_BANDWIDTH )
> +                       response->client->rabr_bandwidth += response->data;
> +               else
> +                       response->client->rabr_bandwidth -= response->data;
> +       }
> +       if ( ( response->flags & FW_IRM_KEEP_ALLOCATED ) == 0 ) {
> +               if ( response->do_what == FW_IRM_ALLOCATE_BANDWIDTH )
> +                       response->client->foc_bandwidth += response->data;
> +               else
> +                       response->client->foc_bandwidth -= response->data;
> +       }
> +       send_irm_reply (response, 0, response->data );
> +}
> +
> +
> +static void
> +step2_irm_bw_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)
> +{
> +       struct irm_response *response = data;
> +       u32 bw;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               send_irm_reply ( response, rcode, 0 );
> +               return;
> +       }
> +
> +       memcpy(&bw, payload, 4 );
> +       irm_bw_alloc ( card, response, bw );
> +}
> +
> +static void
> +finish_irm_broadcast_transaction(struct fw_card *card, int rcode,
> +                    void *payload, size_t length, void *data)
> +{
> +       struct irm_response *response = data;
> +       u32 ch;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               send_irm_reply ( response, rcode, 0 );
> +               return;
> +       }
> +
> +       memcpy(&ch, payload, 4 );
> +       send_irm_reply ( response, 0, be32_to_cpu(ch) );
> +}
> +
> +
> +static int ioctl_irm_call(struct client *client, void *buffer)
> +{
> +       struct fw_device *device = client->device;
> +       struct fw_cdev_irm_request *i_request = buffer;
> +       struct irm_response *i_response;
> +       unsigned long flags;
> +
> +       if (  i_request->flags & ~(FW_IRM_REALLOC_AFTER_RESET|FW_IRM_KEEP_ALLOCATED) )
> +               return -EINVAL;
> +       i_response = kmalloc(sizeof(*i_response) + 4, GFP_KERNEL);
> +       if (i_response == NULL)
> +               return -ENOMEM;
> +
> +       i_response->response.closure = i_request->closure;
> +       i_response->do_what = i_request->request;
> +       i_response->flags = i_request->flags;
> +       i_response->data = i_request->data;
> +       i_response->generation = device->generation;
> +       i_response->client = client;
> +       i_response->got_data = 0;
> +       i_response->resource.release = release_irm_transaction;
> +       add_client_resource(client, &i_response->resource);
> +
> +       switch (i_request->request) {
> +
> +       case FW_IRM_GET_FREE_CHANNELS:
> +       case FW_IRM_ALLOCATE_CHANNEL:
> +       case FW_IRM_FREE_CHANNEL:
> +               fw_send_request(device->card, &i_response->transaction,
> +                       TCODE_READ_QUADLET_REQUEST,
> +                       device->card->irm_node->node_id,
> +                       i_response->generation,
> +                       device->card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> +                       &i_response->got_data, 4,
> +                       step2_irm_c_transaction, i_response);
> +               return 0;
> +
> +       case FW_IRM_GET_ALLOCATED_CHANNELS:
> +               if (  i_request->flags & (~FW_IRM_REALLOC_AFTER_RESET) )
> +                       goto invalid;
> +
> +               send_irm_reply ( i_response, 0, (i_request->flags & FW_IRM_REALLOC_AFTER_RESET) ? client->rabr_channels : client->foc_channels );
> +               return 0;
> +
> +       case FW_IRM_CHANGE_CHANNEL_STATE:
> +               goto invalid;
> +
> +       case FW_IRM_GET_ALLOCATED_BANDWIDTH:
> +               if (  i_request->flags & (~FW_IRM_REALLOC_AFTER_RESET) )
> +                       goto invalid;
> +
> +               send_irm_reply ( i_response, 0, (i_request->flags & FW_IRM_REALLOC_AFTER_RESET) ? client->rabr_bandwidth : client->foc_bandwidth );
> +               return 0;
> +
> +       case FW_IRM_GET_FREE_BANDWIDTH:
> +       case FW_IRM_ALLOCATE_BANDWIDTH:
> +       case FW_IRM_FREE_BANDWIDTH:
> +               fw_send_request(device->card, &i_response->transaction,
> +                       TCODE_READ_QUADLET_REQUEST,
> +                       device->card->irm_node->node_id,
> +                       i_response->generation,
> +                       device->card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
> +                       &i_response->got_data, 4,
> +                       step2_irm_bw_transaction, i_response);
> +               return 0;
> +
> +       case FW_IRM_CHANGE_BANDWIDTH_STATE:
> +               goto invalid;
> +
> +       case FW_IRM_GET_BROADCAST_CHANNEL:
> +           fw_send_request ( device->card, &i_response->transaction,
> +                             TCODE_READ_QUADLET_REQUEST,
> +                             device->card->irm_node->node_id,
> +                             i_response->generation,
> +                             device->card->irm_node->max_speed,
> +                             CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL,
> +                             &i_response->got_data, 4,
> +                             finish_irm_broadcast_transaction, i_response );
> +           return 0;
> +
> +       default:
> +               goto invalid;
> +       }
> + invalid:
> +       spin_lock_irqsave(&client->lock, flags);
> +       list_del(&i_response->resource.link);
> +       spin_unlock_irqrestore(&client->lock, flags);
> +       kfree(i_response);
> +       return -EINVAL;
> +}
> +
>  static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
>        ioctl_get_info,
>        ioctl_send_request,
> @@ -864,6 +1554,7 @@ static int (* const ioctl_handlers[])(st
>        ioctl_start_iso,
>        ioctl_stop_iso,
>        ioctl_get_cycle_timer,
> +       ioctl_irm_call,
>  };
>
>  static int
> @@ -954,16 +1645,190 @@ static int fw_device_op_mmap(struct file
>
>        return retval;
>  }
> +struct freey_thingy {
> +       struct completion done;
> +       struct fw_transaction transaction;
> +       struct client *client;
> +       u32 generation;
> +       u32 lock_data[2];
> +};
> +
> +static void
> +irm_free_chans_hi(struct fw_card *card, int rcode,
> +                         void *payload, size_t length, void *data)
> +{
> +       struct freey_thingy *f = data;
> +       u32 bits;
> +       u32 ch;
> +       u32 ld1;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               fw_error ( "channel hi free failed: %llx channels not freed\n", f->client->foc_channels&HIGH_CHANNELS );
> +               complete ( &f->done );
> +               return;
> +       }
> +       memcpy(&ch, payload, 4 );
> +       if ( ch == f->lock_data[0] ) {
> +               f->client->foc_channels &= ~HIGH_CHANNELS;
> +               complete ( &f->done);
> +               return;
> +       }
> +       fw_notify("channel hi modify failed, trying again (%x %x)\n", ch, f->lock_data[0] );
> +       ch = be32_to_cpu(ch);
> +       bits = f->client->foc_channels>>32;
> +       if ( ch & bits )
> +               fw_notify ( "irm_free_chans_hi: Some channels already free %x00000000\n", ch&bits );
> +       ld1 = ch | bits;
> +       f->lock_data[0] = cpu_to_be32(ch);
> +       f->lock_data[1] = cpu_to_be32(ld1);
> +       fw_send_request(card, &f->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       f->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> +                       &f->lock_data[0], 8,
> +                       irm_free_chans_hi, f);
> +}
> +
> +
> +static void
> +irm_free_chans_lo(struct fw_card *card, int rcode,
> +                         void *payload, size_t length, void *data)
> +{
> +       struct freey_thingy *f = data;
> +       u32 bits;
> +       u32 ch;
> +       u32 ld1;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               fw_error ( "channel lo free failed: %llx channels not freed\n", f->client->foc_channels&LOW_CHANNELS );
> +               complete ( &f->done );
> +               return;
> +       }
> +       memcpy(&ch, payload, 4 );
> +       if ( ch == f->lock_data[0] ) {
> +               f->client->foc_channels &= ~LOW_CHANNELS;
> +               complete ( &f->done);
> +               return;
> +       }
> +       fw_notify("channel lo modify failed (%x %x), trying again\n", ch, f->lock_data[0] );
> +       ch = be32_to_cpu(ch);
> +       bits = f->client->foc_channels;
> +       if ( ch & bits )
> +               fw_notify ( "irm_free_chans_lo: Some channels already free %x\n", ch&bits );
> +       ld1 = ch | bits;
> +       f->lock_data[0] = cpu_to_be32(ch);
> +       f->lock_data[1] = cpu_to_be32(ld1);
> +       fw_send_request(card, &f->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       f->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
> +                       &f->lock_data[0], 8,
> +                       irm_free_chans_lo, f);
> +}
> +
> +static void
> +irm_free_bandwidth(struct fw_card *card, int rcode,
> +                         void *payload, size_t length, void *data)
> +{
> +       struct freey_thingy *f = data;
> +       u32 bw;
> +       u32 ld1;
> +
> +       if (rcode != RCODE_COMPLETE || length != 4) {
> +               fw_error ( "bandwith modify failed: %u bandwidth not freed\n", f->client->foc_bandwidth );
> +               complete ( &f->done );
> +               return;
> +       }
> +       memcpy(&bw, payload, 4 );
> +       if ( bw == f->lock_data[0] ) {
> +               f->client->foc_bandwidth = 0;
> +               complete ( &f->done);
> +               return;
> +       }
> +       fw_notify("bandwidth modify failed, trying again (%x %x)\n", bw, f->lock_data[0] );
> +       bw = be32_to_cpu(bw);
> +       if ( bw + f->client->foc_bandwidth > MAXIMUM_BANDWIDTH ) {
> +               fw_notify ( "irm_free_bandwidth: freeing more than max bandwidth\n" );
> +               ld1 = MAXIMUM_BANDWIDTH;
> +       } else
> +               ld1 = bw + f->client->foc_bandwidth;
> +       f->lock_data[0] = cpu_to_be32(bw);
> +       f->lock_data[1] = cpu_to_be32(ld1);
> +       fw_send_request(card, &f->transaction,
> +                       TCODE_LOCK_COMPARE_SWAP,
> +                       card->irm_node->node_id,
> +                       f->generation,
> +                       card->irm_node->max_speed,
> +                       CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
> +                       &f->lock_data[0], 8,
> +                       irm_free_bandwidth, f);
> +}
>
>  static int fw_device_op_release(struct inode *inode, struct file *file)
>  {
> +       struct freey_thingy f;
>        struct client *client = file->private_data;
>        struct event *e, *next_e;
>        struct client_resource *r, *next_r;
>        unsigned long flags;
> +       struct fw_device *device = client->device;
> +
> +       init_completion ( &f.done );
> +       f.client = client;
> +       f.generation = device->generation;
> +       /*
> +        * it would be an optimization to fire off the channel and bandwidth free
> +        * requests in parallel, but I don't think it would actually gain us much,
> +        * because they're all going to the same IRM.
> +        */
> +       if ( client->foc_channels ) {
> +               if ( client->foc_channels&HIGH_CHANNELS ) {
> +                       f.lock_data[0] = cpu_to_be32(~(client->foc_channels>>32));
> +                       f.lock_data[1] = cpu_to_be32(~0);
> +                       fw_send_request(device->card, &f.transaction,
> +                                       TCODE_LOCK_COMPARE_SWAP,
> +                                       device->card->irm_node->node_id,
> +                                       f.generation,
> +                                       device->card->irm_node->max_speed,
> +                                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
> +                                       &f.lock_data[0], 8,
> +                                       irm_free_chans_hi, &f);
> +                       wait_for_completion(&f.done);
> +               }
> +               if ( client->foc_channels&LOW_CHANNELS ) {
> +                       f.lock_data[0] = cpu_to_be32(~client->foc_channels);
> +                       f.lock_data[1] = cpu_to_be32(~0);
> +                       fw_send_request(device->card, &f.transaction,
> +                                       TCODE_LOCK_COMPARE_SWAP,
> +                                       device->card->irm_node->node_id,
> +                                       f.generation,
> +                                       device->card->irm_node->max_speed,
> +                                       CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
> +                                       &f.lock_data[0], 8,
> +                                       irm_free_chans_lo, &f);
> +                       wait_for_completion(&f.done);
> +               }
> +       }
> +       if ( client->foc_bandwidth ) {
> +               f.lock_data[0] = cpu_to_be32(MAXIMUM_BANDWIDTH-client->foc_bandwidth);
> +               f.lock_data[1] = cpu_to_be32(MAXIMUM_BANDWIDTH);
> +               fw_send_request(device->card, &f.transaction,
> +                               TCODE_LOCK_COMPARE_SWAP,
> +                               device->card->irm_node->node_id,
> +                               f.generation,
> +                               device->card->irm_node->max_speed,
> +                               CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
> +                               &f.lock_data[0], 8,
> +                               irm_free_bandwidth, &f);
> +               wait_for_completion(&f.done);
> +       }
>
>        if (client->buffer.pages)
> -               fw_iso_buffer_destroy(&client->buffer, client->device->card);
> +               fw_iso_buffer_destroy(&client->buffer, device->card);
>
>        if (client->iso_context)
>                fw_iso_context_destroy(client->iso_context);
> @@ -979,11 +1844,11 @@ static int fw_device_op_release(struct i
>        list_for_each_entry_safe(e, next_e, &client->event_list, link)
>                kfree(e);
>
> -       spin_lock_irqsave(&client->device->card->lock, flags);
> +       spin_lock_irqsave(&device->client_list_lock, flags);
>        list_del(&client->link);
> -       spin_unlock_irqrestore(&client->device->card->lock, flags);
> +       spin_unlock_irqrestore(&device->client_list_lock, flags);
>
> -       fw_device_put(client->device);
> +       fw_device_put(device);
>        kfree(client);
>
>        return 0;
> --- linux-2.6.25.i686/drivers/firewire/fw-device.c      2008-05-08 16:23:37.000000000 -0400
> +++ ../../../firewire/firewire-2008-05-06/fw-device.c   2008-05-06 17:50:36.000000000 -0400
> @@ -950,6 +950,7 @@ void fw_node_event(struct fw_card *card,
>                device->node = fw_node_get(node);
>                device->node_id = node->node_id;
>                device->generation = card->generation;
> +               spin_lock_init(&device->client_list_lock);
>                INIT_LIST_HEAD(&device->client_list);
>
>                /*
> --- linux-2.6.25.i686/drivers/firewire/fw-device.h      2008-05-08 16:23:37.000000000 -0400
> +++ ../../../firewire/firewire-2008-05-06/fw-device.h   2008-05-06 17:50:36.000000000 -0400
> @@ -63,6 +63,8 @@ struct fw_device {
>        struct fw_card *card;
>        struct device device;
>        struct list_head link;
> +       /* take this lock while manipulating the client_list */
> +       spinlock_t client_list_lock;
>        struct list_head client_list;
>        u32 *config_rom;
>        size_t config_rom_length;
>
> -------------------------------------------------------------------------
> This SF.net email is sponsored by: Microsoft
> Defy all challenges. Microsoft(R) Visual Studio 2008.
> http://clk.atdmt.com/MRT/go/vse0120000070mrt/direct/01/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>



