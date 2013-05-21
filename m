Sender: Tejun Heo <htejun@gmail.com>
Date: Wed, 22 May 2013 08:18:47 +0900
From: Tejun Heo <tj@kernel.org>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
Message-ID: <20130521231847.GA6985@mtj.dyndns.org>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
MIME-Version: 1.0
In-Reply-To: <519BA6AC.1080600@hurleysoftware.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Hello,

On Tue, May 21, 2013 at 12:54:04PM -0400, Peter Hurley wrote:
>> This rescuer thread is responsible to keep the queue working even
>> under high memory pressure so that a memory allocation might
>> sleep. If that happens, all work of that workqueue is designated to
>> that particular rescuer thread. The work in this rescuer thread is
>> done strictly sequential. Now we have the situation that the
>> rescuer thread runs
>> fw_device_init->read_config_rom->read_rom->fw_run_transaction. fw_run_transaction
>> blocks waiting for the completion object. This completion object
>> will be completed in bus_reset_work, but this work will never
>> executed in the rescuer thread.
> 
> Interesting.
> 
> Tejun, is this workqueue behavior as designed?  Ie., that a workqueue used
> as a domain for forward progress guarantees collapses under certain conditions,
> such as scheduler overhead and no longer ensures forward progress?

Yeap, from Documentation/workqueue.txt

  WQ_MEM_RECLAIM

	All wq which might be used in the memory reclaim paths _MUST_
	have this flag set.  The wq is guaranteed to have at least one
	execution context regardless of memory pressure.
		 
All it guarantees is that there will be at least one execution thread
working on the workqueue under any conditions.  If there are
inter-dependent work items which are necessary to make forward
progress in memory reclaim, they must be put into separate workqueues.
In turn, workqueues w/ WQ_RESCUER set *must* be able to make forward
progress in all cases at the concurrency level of 1.  Probably the
documentation needs a bit of clarification.

>> The interesting question is why the firewire wq stuff is designated
>> to the rescuer thread because we are definitely not under high
>> memory pressure. I looked into the workqueue code and found that
>> the work is shifted to the rescuer a new worker thread could not be
>> allocated in a certain time (static bool maybe_create_worker(struct
>> global_cwq *gcwq) in workqueue.c). This timeout
>> (MAYDAY_INITIAL_TIMEOUT) is set to 10ms.
>> 
>> What I don't understand is that the create_worker() call is not
>> satisfied within 10ms. We run the stuff on a 400Mhz PowerPC with
>> Xenomai realtime extension. Because we have a lot of firewire
>> participants, we got a log of bus resets when starting up the whole
>> system. Maybe we spend too much time during the interrupts, but
>> that's just a rough guess right now. We will look further into that
>> issue.
> 
> I've observed the string of bus resets on startup as well and I
> think it has to do with failing to ack the interrupt promptly
> because the log printk() takes too long (>50us).  The point being
> that I don't think this is contributing to the create_worker() +10ms
> delay.
> 
>> Our workaround is to declare the firewire workqueue as
>> CPU_INTENSIVE. This gives a slight different execution model in the
>> normal case (no work running on the rescuer thread). Maybe it's
>> worth to think about that because some work looks rather heavy to
>> me.
>
> I thought the whole point of needing WQ_MEM_RECLAIM is if a SBP-2
> device is swap.
> 
> FWIW, I still believe that we should revert to the original bus
> reset as tasklet and redo the TI workaround to use
> TI-workaround-specific versions of non-sleeping PHY accesses.

The right fix would be either dropping WQ_MEM_RECLAIM or breaking it
into two workqueues so that work items don't have interdependencies.

Thanks.

-- 
tejun



