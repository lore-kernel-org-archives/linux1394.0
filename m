Message-ID: <484A45A8.8060607@s5r6.in-berlin.de>
Date: Sat, 07 Jun 2008 10:24:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2.1: add support for ISO
	resource	management
References: <200806061245.21292.jwilson@redhat.com>
	<200806062124.50695.jwilson@redhat.com>
In-Reply-To: <200806062124.50695.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Pete Zaitcev <zaitcev@redhat.com>

Jarod Wilson wrote:
> the code really needs to be broken up into a series of smaller functions
> with distinct purposes,

Besides, I still believe that "allocate, reallocate, deallocate 
bandwidth or channels" can be done with fewer code.  (Well, unrelated 
code was mixed in this posting.)  Using blocking (sleeping) functions 
should help, and implementing functionality of different level of 
abstraction, like
   - perform a lock transaction,
   - change an IRM register by means of lock transaction,
   - allocate or deallocate a channel,
   - change client status data,
in separate functions might help too.  (BTW, three of these example 
levels should be implemented in fw-iso.c or so, not in fw-cdev.c which 
only contains the character device file interface.)

>> +static void
>> +broadcast_worker(struct fw_card *card, int rcode, void *payload,
>> +		 size_t length, void *data)
>> +{
>> +	struct irm_thingy *a = data;
>> +	u32 lout;
>> +
>> +	switch (a->do_what) {
>> +
>> +	case BCAST_ALLOC_CHANNEL:
>> +		if (rcode != RCODE_COMPLETE || length != 4) {
> 
> Would be good to know what is special about length == 4. Offhand, I can guess, but don't know for 
> sure. The value seems to get used often enough, probably worth making it a #define somewhere with a 
> descriptive name.

Looks like the size of the broadcast channel register and the allowed 
size of accesses to it.  If so, I would leave it as 4 instead of a 
macro; it's simple enough.  However, I don't know what broadcast_worker 
does, though I expect it to belong into a separate submission, hence 
this is moot for now.

[...]
>> +	}
>> +	lout = be32_to_cpu(lout);
> 
> Byte-swapping a variable mid-function is rather unsettling...

I didn't actually look for endianess issues yet.  In a later round, the 
submission will be subject to
$ make C=1 CHECKFLAGS="-D__CHECK_ENDIAN__" modules
which would report the line above.

>> +	case FW_IRM_FREE_BANDWIDTH:
>> +		if (lout + a->data > MAXIMUM_BANDWIDTH) {
>> +			fw_notify("freeing more than max bandwidth\n");
>> +			ld1 = MAXIMUM_BANDWIDTH;
> 
> Can this actually happen? Or are we just expecting userspace to do stupid things, and doing what we 
> think is the right thing with just a simple notice spit out?

I can't speak for this code, but we have to look out for
   - a client deallocating more than it ever allocated
     (which should be allowed),
   - a client wanting to deallocate more than is currently
     allocated at the IRM (can happen if other clients
     deallocate, needs to be handled somehow).

If we treat bandwidth allocations like I had in mind (tracked vs. 
untracked allocations), then the following can happen:
   - A client deallocates untracked.  If more is deallocated
     than is allocated in total at the IRM, we should simply
     report the failure and the current contents of
     BANDWIDTH_AVAILABLE to the client.
   - A tracked bandwidth allocation is deallocated by the client
     or automatically on close.  If this would deallocate more
     than is currently allocated at the IRM, we deallocate just
     the remaining part.

BTW, after a bus reset, deallocations should wait until after the period 
reserved for reallocations (like allocations should wait).  Otherwise we 
may deallocate too few bandwidth.

> Actually, I'm also curious as to the origin of the 4915 number defined for MAXIMUM_BANDWIDTH... Is 
> that in a spec somewhere? Can't recall seeing it, but I've been distracted by other stuff lately...

It's in the spec.  Also in Don Anderson's book page 339 ff.  (The book 
may miss one or another update from 1394a.)  It is the maximum value 
that BANDWIDTH_AVAILABLE.bw_remaining may contain.

>> +	if (client->rabr_channels & HIGH_CHANNELS) {
>> +		a = kzalloc(sizeof(*a), GFP_ATOMIC);
>> +		if (a == NULL) {
>> +			fw_notify("Out of memory reallocing high channels\n");
>> +			send_resource_status(client,
>> +				FW_CDEV_EVENT_RESOURCE_LOST,
>> +				client->rabr_bandwidth, client->rabr_channels);
>> +			client->foc_channels = 0;
>> +			client->rabr_channels = 0;
>> +			client->foc_bandwidth = 0;
>> +			client->rabr_bandwidth = 0;
>> +			return;
>> +		}
> 
> Would it make sense for this function to be altered to return an int, so we can pass back -ENOMEM 
> here and let the caller do the status notification and clean-up?

This will come naturally when separating out the lower-level 
functionality into blocking (sleeping) functions.

[...]
>>  /**
>> + * struct fw_cdev_event_resource status - Sent when resources have
>> attempted + * to be reallocated after a bus reset event.
>> + * @closure:	See &fw_cdev_event_common;
>> + *		the same as the bus reset closure set by a previous
>> + *		%FW_CDEV_GET_INFO ioctl
>> + * @type:	See &fw_cdev_event_common; either %FW_CDEV_EVENT_RESOURCE_LOST
>> + *		or FW_CDEV_EVENT_RESOURCE_REALLOCATED
>> + * @bandwidth:	If nonzero, the amount of bandwidth either reallocated or
>> lost + * @channels:	If nonzero, a bitmask of the channels that were either
>> + *		reallocated or lost
>> + *
>> + * This event is sent when the device has either successfully reallocated
>> + * resources after a bus reset event, or when the device has stopped
>> trying + * to reallocate them.
>> + */
>> +struct fw_cdev_event_resource_status {
>> +	__u64 closure;
>> +	__u32 type;
>> +	__u32 bandwidth;
>> +	__u64 channels;
>> +};
> 
> Most of the other structs in the code use u32/u64, any particular reason for the __ variants?

In headers exported to userspace, __u64 and friends are AFAIK mandatory.

>> @@ -474,4 +508,132 @@ struct fw_cdev_get_cycle_timer {
>>  	__u32 cycle_timer;
>>  };
>>
>> +/*
>> + * The following bits may be set on the flags variable of channel and bandwidth
>> + * allocation requests. 
>> + *
>> + * If FW_IRM_REALLOC_AFTER_RESET is set, the kernel
>> + * will attempt to automatically reallocate the resource after a bus reset,
>> + * and will send FW_CDEV_EVENT_RESOURCE_{LOST,REALLOCATED} events to show
>> + * whether it succeeded or failed. 
>> + * if FW_IRM_KEEP_ALLOCATED is set, the kernel will not attempt to
>> + * automatically free the resource when the device node is closed.  You
>> + * should set this flag if the resource is going to be used by an external
>> + * device (like a camera) that will continue to use the resource even if the
>> + * application or host computer crashes. 
>> + */
>> +#define FW_IRM_REALLOC_AFTER_RESET	0x01
>> +#define FW_IRM_KEEP_ALLOCATED		0x02
> 
> Going to refrain from comment on any of this, userspace API isn't really my cup of tea... My only 
> thought off the top of my head is that bitmaps are a pain in the ass to work with, and I like a 
> nice straight-forward bool, but this is probably more efficient w/so many different options...

I doubt that the representation of the bool type is well enough defined 
to be safe for ABIs.  (Need to get me the language spec...)

One thing we should always consider when ioctl arguments have mode flags 
(and has been mentioned in this discussion before):  We could split the 
respective ioctl into separate ones, e.g. have different ioctl numbers 
for tracked and for untracked allocations and deallocations.
-- 
Stefan Richter
-=====-==--- -==- --===
http://arcgraph.de/sr/



