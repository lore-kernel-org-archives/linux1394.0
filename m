Date: Tue, 12 Mar 2013 23:16:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
Message-ID: <20130312231641.5283a8ed@stein>
In-Reply-To: <1363121979.27803.229.camel@thor.lan>
References: <512726B2.1050901@kabelmail.de> <5127270B.8020505@kabelmail.de>
	<20130222193418.4752a7a0@stein> <512B19DA.10707@kabelmail.de>
	<513EEAF8.2050807@kabelmail.de> <20130312151800.4680377f@stein>
	<1363121979.27803.229.camel@thor.lan>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Ralf Moder <ralf.moder@kabelmail.de>

On Mar 12 Peter Hurley wrote:
> The workaround for the TI bug is unsafe. Generating a deadlock is
> trivial: simply calling fw_run_transaction() from any unit driver's
> update() method will hang if another bus reset happens before or while
> those packets are transmitted:
> 
> 1. the unit driver's update() method is running from the fw_workqueue
> 2. this thread calls fw_run_transaction(), which sends a packet and
> sleeps, waiting for packet completion. This has just slept the
> fw_workqueue and the thread servicing the workqueue.
> 3. a bus reset occurs. The Host Controller enters and stays in the bus
> reset condition.
> 4. bus_reset_work() is queued but cannot run. So the AT DMA programs
> aren't flushed.

It should run.  The workqueue infrastructure handles up to 256 parallel
jobs per queue by default.  It spawns a new worker thread whenever a new
work becomes available for processing until this thread limit is reached.

[Due to this high parallelism, the firewire subsystem could almost just as
well use the globally shared system_wq.  But it doesn't because we want to
have a so-called rescuer thread in reserve for situations when GFP_KERNEL
allocations would begin to block on writeback I/O.  This is required to
prevent deadlocks during writeback if the firewire subsystem acts as
SBP-2 initiator.]

> 5. the packet is never completed.
> 6. Deadlock.
> 
> Of course, the sequence does not need to originate from the update()
> method; any code running from the fw_workqueue that uses
> fw_run_transaction() can hang as well.
> 
> That's why when Ralf moved the bus reset to it's own workqueue, this
> solved the deadlock most of the time.

Though not all the time, because concurrency with a single workqueue
instance is, for all practical purposes, just as high as concurrency with
two or more workqueue instances.

This is why I still am not convinced that we know what is really going on
here.

> I recommend the TI workaround be reverted. There are simply too many
> unconsidered consequences of delaying bus resets until a process context
> can be scheduled.
> 
> For those TI chips requiring the selfID workaround, they should use
> TI-specific PHY reads using mdelay() rather than msleep().

[I wrote:]
> > Or add a "bool can_sleep" call parameter to the PHY register accessors
> > and then do the msleep conditionally on can_sleep, and change all
> > users to set the can_sleep parameter according to their execution
> > context.

Well, that was easier said than done.  How would we serialize atomic versus
nonatomic PHY register accesses?
-- 
Stefan Richter
-=====-===-= --== -==--
http://arcgraph.de/sr/



