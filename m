Message-ID: <519BA6AC.1080600@hurleysoftware.com>
Date: Tue, 21 May 2013 12:54:04 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
In-Reply-To: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: Tejun Heo <tj@kernel.org>, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

[ +cc Tejun Heo]

On 05/21/2013 04:42 AM, Stephan Gatzka wrote:
> Hi!
>
> I want to keep you informed about that issue, Ralf described some month ago:
>
> http://marc.info/?l=linux1394-devel&m=136152042914650&w=2
>
> We instrumented the workqueue and got a lot of insight how it works. :)

Well done!

> The deadlock occurs mainly because the firewire workqueue is allocated with WQ_MEM_RECLAIM. That's why a so called rescuer thread is started while allocating the wq.
                       ^^^^^^
Are there other conditions which contribute?  For example, Ralf reported that
having the bus_reset_work on its own wq delayed but did not eliminate the
deadlock.

> This rescuer thread is responsible to keep the queue working even under high memory pressure so that a memory allocation might sleep. If that happens, all work of that workqueue is designated to that particular rescuer thread. The work in this rescuer thread is done strictly sequential. Now we have the situation that the rescuer thread runs fw_device_init->read_config_rom->read_rom->fw_run_transaction. fw_run_transaction blocks waiting for the completion object. This completion object will be completed in bus_reset_work, but this work will never executed in the rescuer thread.

Interesting.

Tejun, is this workqueue behavior as designed?  Ie., that a workqueue used
as a domain for forward progress guarantees collapses under certain conditions,
such as scheduler overhead and no longer ensures forward progress?

> The interesting question is why the firewire wq stuff is designated to the rescuer thread because we are definitely not under high memory pressure. I looked into the workqueue code and  found that the work is shifted to the rescuer a new worker thread could not be allocated in a certain time (static bool maybe_create_worker(struct global_cwq *gcwq) in workqueue.c). This timeout (MAYDAY_INITIAL_TIMEOUT) is set to 10ms.
>
> What I don't understand is that the create_worker() call is not satisfied within 10ms. We run the stuff on a 400Mhz PowerPC with Xenomai realtime extension. Because we have a lot of firewire participants, we got a log of bus resets when starting up the whole system. Maybe we spend too much time during the interrupts, but that's just a rough guess right now. We will look further into that issue.

I've observed the string of bus resets on startup as well and I think it has to do
with failing to ack the interrupt promptly because the log printk() takes too long (>50us).
The point being that I don't think this is contributing to the create_worker() +10ms
delay.

> Our workaround is to declare the firewire workqueue as CPU_INTENSIVE. This gives a slight different execution model in the normal case (no work running on the rescuer thread). Maybe it's worth to think about that because some work looks rather heavy to me.

I thought the whole point of needing WQ_MEM_RECLAIM is if a SBP-2 device is swap.

FWIW, I still believe that we should revert to the original bus reset
as tasklet and redo the TI workaround to use TI-workaround-specific versions
of non-sleeping PHY accesses.

Regards,
Peter Hurley



