Message-ID: <1363198685.25976.84.camel@thor.lan>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
From: Peter Hurley <peter@hurleysoftware.com>
Date: Wed, 13 Mar 2013 14:18:05 -0400
In-Reply-To: <20130312231641.5283a8ed@stein>
References: <512726B2.1050901@kabelmail.de> <5127270B.8020505@kabelmail.de>
	<20130222193418.4752a7a0@stein> <512B19DA.10707@kabelmail.de>
	<513EEAF8.2050807@kabelmail.de> <20130312151800.4680377f@stein>
	<1363121979.27803.229.camel@thor.lan> <20130312231641.5283a8ed@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ralf Moder <ralf.moder@kabelmail.de>

On Tue, 2013-03-12 at 23:16 +0100, Stefan Richter wrote:
> On Mar 12 Peter Hurley wrote:
> > The workaround for the TI bug is unsafe. Generating a deadlock is
> > trivial: simply calling fw_run_transaction() from any unit driver's
> > update() method will hang if another bus reset happens before or while
> > those packets are transmitted:
> > 
> > 1. the unit driver's update() method is running from the fw_workqueue
> > 2. this thread calls fw_run_transaction(), which sends a packet and
> > sleeps, waiting for packet completion. This has just slept the
> > fw_workqueue and the thread servicing the workqueue.
> > 3. a bus reset occurs. The Host Controller enters and stays in the bus
> > reset condition.
> > 4. bus_reset_work() is queued but cannot run. So the AT DMA programs
> > aren't flushed.
> 
> It should run.  The workqueue infrastructure handles up to 256 parallel
> jobs per queue by default.  It spawns a new worker thread whenever a new
> work becomes available for processing until this thread limit is reached.
...
> Though not all the time, because concurrency with a single workqueue
> instance is, for all practical purposes, just as high as concurrency with
> two or more workqueue instances.

256 is not a very big number when you consider that a series of bus
resets with many devices will flood the fw_workqueue with topology work
items for abandoned trees in various states of initialization, refresh,
update, and shutdown.

In addition, since every fw_run_transaction() that does complete is
returning RCODE_GENERATION (or RCODE_SEND_ERROR), those work items are
likely not making much forward progess because they're retrying the
transaction (so they're staying on the workqueue, contributing to the
work item count).

[ It's likely that bm_work and br_work are also not making forward
progress; bm_work is just going to be constantly rescheduled and br_work
is blocking on the phy_config_mutex until the previous transaction times
out. ]

I don't know how the situation can get passed several multiples of the
tlabel_mask but there is obviously a way.

Maybe the recycling of the device->work item is creating dependencies on
the device work that can't make forward progress? There's this message
in the workqueue implementation:

/**
 * find_worker_executing_work - find worker which is executing a work
 * @pool: pool of interest
 * @work: work to find worker for
 *
 * Find a worker which is executing @work on @pool by searching
 * @pool->busy_hash which is keyed by the address of @work.  For a worker
 * to match, its current execution should match the address of @work and
 * its work function.  This is to avoid unwanted dependency between
 * unrelated work executions through a work item being recycled while still
 * being executed.
 *
 * This is a bit tricky.  A work item may be freed once its execution
 * starts and nothing prevents the freed area from being recycled for
 * another work item.  If the same work item address ends up being reused
 * before the original execution finishes, workqueue will identify the
 * recycled work item as currently executing and make it wait until the
 * current execution finishes, introducing an unwanted dependency.
 *
 * This function checks the work item address, work function and workqueue
 * to avoid false positives.  Note that this isn't complete as one may
 * construct a work function which can introduce dependency onto itself
 * through a recycled work item.  Well, if somebody wants to shoot oneself
 * in the foot that badly, there's only so much we can do, and if such
 * deadlock actually occurs, it should be easy to locate the culprit work
 * function.


However, I'm also failing to understand how the recycling of the
device->work item is safe.

What happens if the workqueue worker thread was scheduled to execute
fw_device_update(), but a bus_reset_work() -> fw_core_handle_bus_reset()
-> fw_destroy_nodes() -> fw_node_event(FW_NODE_DESTROYED) sets the work
function to fw_device_shutdown()?

Won't fw_device_shutdown() run now and then run again later since it's
been scheduled by fw_node_event()?  I see that on the 2nd execution of
fw_device_shutdown() the atomic state transition will keep it from
actually doing 2 shutdowns, but if the first shutdown already ran, what
is keeping the fw_device from being released prior to the 2nd shutdown?

Regards,
Peter Hurley






