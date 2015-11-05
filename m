From: Ralf Moder <ralf.moder@mail.de>
Subject: FW: Race condition between fw_device_init/fw_device_shutdown
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com>
Message-ID: <563B1D32.2090809@mail.de>
Date: Thu, 5 Nov 2015 10:11:14 +0100
MIME-Version: 1.0
In-Reply-To: <5311F319.5000009@hurleysoftware.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net



>-----Original Message-----
>From: Peter Hurley [mailto:peter@hurleysoftware.com]
>Sent: Saturday, March 01, 2014 3:48 PM
>To: stephan.gatzka@gmail.com; linux1394-devel@lists.sourceforge.net;
>Stefan Richter
>Subject: Re: Race condition between fw_device_init/fw_device_shutdown
>
>On 12/18/2013 07:20 AM, Stephan Gatzka wrote:
>> I discovered a new race condition in core-device between
>> fw_device_shutdown and fw_device_init.
>>
>> In case of an bus reset storm (bus resets > 100 ),
>> fw_core_handle_bus_reset() calls fw_destroy_nodes() if the bus reset
>> generation is not just one above the previous bus reset generation. This
>> leads to a call to fw_node_event(card, node, FW_NODE_DESTROYED),
>which
>> schedules fw_device_shutdown() after a certain delay.
>>
>> Meanwhile, a lot of FW_NODE_CREATED events are generated due to the
>bus
>> reset storm, leading to a minimal device initialization and a delayed
>> schedule of fw_device_init(). The queuing of this fw_device_init always
>> succeeds, because it is always a new work.
>>
>> Typically, fw_device_init() gives up after some retries because it's not
>> able to access the config ROM due to the bus reset storm. Nevertheless,
>> after the bus reset storm ceases, there are 2-3 calls to
>> fw_device_init() that successfully can read the config ROM.
>>
>> The first one revives the device that was scheduled for shutdown. The
>> second and third erroneously create new devices because the revive code
>> in lookup_existing_devices() only checks if the previous state in
>> FW_DEVICE_GONE. But due to the first successful revive the state in now
>> FW_DEVICE_RUNNING.
>>
>> Of course I can simply change the atomic_cmpxchg(&old->state,
>> FW_DEVICE_GONE, FW_DEVICE_RUNNING) == FW_DEVICE_GONE) to also
>check if
>> the previous state is FW_DEVICE_RUNNING. But this feels a bit ugly to
>> me.
>>
>> In my opinion a lot of complexity in this device code comes from
>> reviving "nearly dead" devices. What is the reason for this reviving? Is
>> a device shutdown followed by a new creation of a device really that
>> costly?
>>
>> For some time I was puzzled that I haven't seen a fw_device_shutdown
>> running to the end because I've seen it successfully queued into the
>> fw_work_queue. This is due to the fact that lookup_existing_devices()
>> just calls PREPARE_DELAYED_WORK(&old->work, fw_device_update) and
>then
>> tries to schedule this new work. In my case this queuing never succeeds,
>> but because we changed the pointer of the work to fw_device_update(),
>> this will be executed later because we originally scheduled
>> fw_device_shutdown(). Hopefully this "function pointer exchange"
>happens
>> atomically...
>>
>> Nevertheless, any advice how to resolve this race in a clean manner
>> would be really appreciated.
>
>Stephan,
>
>I'm sorry to say this is a small fraction of the number of problems
>with device work.
>
>1. fw_device_shutdown can be re-scheduled. If the first call was
>    successful and put the reference, what memory is the second call looking
>at?
>
>2. fw_device_refresh and fw_device_update may not run because
>fw_device_init
>    has not completed.
>
>3. Following from #2, some units may have the correct node id and generation
>    and some may not, with no further updates forthcoming.
>
>4. Following from #2, the cached config rom can be wrong for the current
>    generation and never updated.
>
>5. Following from #4, units can be created from a stale config rom with the
>    current node id and generation.
>
>6. Following from #4, units may not be created because a stale config rom
>    is being used with the current node id and generation.
>
>6. lookup_existing_device can revive a device that is still running
>    fw_device_refresh.
>
>7. concurrent state transitions can cause device work inversions; ie.,
>    the wrong device work is will run for the most recent state
>
>8. a device in shutdown state can return to gone state, which means it can
>    be revived and then destroyed in the running state.
>

In our test environment (27 modules connected via firewire, each having
a powerpc mpc5200 cpu running linux 3.14.17 on it) we have an error
image, that seems related to one of the points listed above. After
system start (power on) there are round about 80 bus resets until all
devices finished booting. And sometimes we see the following error on
one or more modules:
- all required devices (fw_device, fwnet_device,...) for all connected
modules seems to exist
- but for some devices the nodeid and the generation is no longer
updated in case of a bus reset
- printk's have shown that the bus reset initiate a fw_node_event with
FW_NODE_UPDATED and in error case node->data == NULL (core-device.c line
1293). That explains why these devices can not be updated but we do not
know why node->data == NULL.Additional bus resets does not repair this
error state.
- We tested all the possible errors Peter mentioned above but no one
seems to explain our error.

Has anyone an idea for a ninth case of error?
I should mention that we have expanded our state machine as Stephan has
suggested above in order to avoid duplicate devices.

The realization of this state machine seems very complicated and
contains a large number of possible errors. Would it not be better to
revise once again or rewrite?


>Regards,
>Peter Hurley
>
>
>------------------------------------------------------------------------------
>Flow-based real-time traffic analytics software. Cisco certified tool.
>Monitor traffic, SLAs, QoS, Medianet, WAAS etc. with NetFlow Analyzer
>Customize your own dashboards, set traffic alerts and generate reports.
>Network behavioral analysis & security monitoring. All-in-one tool.
>http://pubads.g.doubleclick.net/gampad/clk?id=126839071&iu=/4140/ostg.clk
>trk
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel

Regards

Ralf Moder



