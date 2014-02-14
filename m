Message-ID: <52FE6661.5030207@hurleysoftware.com>
Date: Fri, 14 Feb 2014 13:54:25 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
In-Reply-To: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On 12/18/2013 07:20 AM, Stephan Gatzka wrote:
> I discovered a new race condition in core-device between
> fw_device_shutdown and fw_device_init.
>
> In case of an bus reset storm (bus resets > 100 ),
> fw_core_handle_bus_reset() calls fw_destroy_nodes() if the bus reset
> generation is not just one above the previous bus reset generation. This
> leads to a call to fw_node_event(card, node, FW_NODE_DESTROYED), which
> schedules fw_device_shutdown() after a certain delay.
>
> Meanwhile, a lot of FW_NODE_CREATED events are generated due to the bus
> reset storm, leading to a minimal device initialization and a delayed
> schedule of fw_device_init(). The queuing of this fw_device_init always
> succeeds, because it is always a new work.
>
> Typically, fw_device_init() gives up after some retries because it's not
> able to access the config ROM due to the bus reset storm. Nevertheless,
> after the bus reset storm ceases, there are 2-3 calls to
> fw_device_init() that successfully can read the config ROM.
>
> The first one revives the device that was scheduled for shutdown. The
> second and third erroneously create new devices because the revive code
> in lookup_existing_devices() only checks if the previous state in
> FW_DEVICE_GONE. But due to the first successful revive the state in now
> FW_DEVICE_RUNNING.
>
> Of course I can simply change the atomic_cmpxchg(&old->state,
> FW_DEVICE_GONE, FW_DEVICE_RUNNING) == FW_DEVICE_GONE) to also check if
> the previous state is FW_DEVICE_RUNNING. But this feels a bit ugly to
> me.

I think this is the right solution. The actual device is already in
state FW_DEVICE_RUNNING so there is nothing to do but return a match,
which will abort this device.

A better solution would be to not generate all the FW_NODE_CREATED events
in the first place, but I don't see how.

> In my opinion a lot of complexity in this device code comes from
> reviving "nearly dead" devices. What is the reason for this reviving? Is
> a device shutdown followed by a new creation of a device really that
> costly?

There will a ton of config rom traffic. Plus the child device teardowns, etc.

> For some time I was puzzled that I haven't seen a fw_device_shutdown
> running to the end because I've seen it successfully queued into the
> fw_work_queue. This is due to the fact that lookup_existing_devices()
> just calls PREPARE_DELAYED_WORK(&old->work, fw_device_update) and then
> tries to schedule this new work. In my case this queuing never succeeds,
> but because we changed the pointer of the work to fw_device_update(),
> this will be executed later because we originally scheduled
> fw_device_shutdown(). Hopefully this "function pointer exchange" happens
> atomically...

Yep, I agree this is fragile. Recycling the device work to fw_device_update
while racing with workqueue.c:process_one_work() seems unnecessary. Since
the device state atomic already ensures a given work is not performing
stale operations (or should), fw_device_update should just have its own
work item, update_work.

> Nevertheless, any advice how to resolve this race in a clean manner
> would be really appreciated.
>
> Please note that I'm still working on kernel 3.4.28, but I haven't seen
> any differences int the linux1394 git regarding theses pieces of code.

Regards,
Peter Hurley



