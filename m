Date: Tue, 12 Mar 2013 23:27:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
Message-ID: <20130312232753.3877e75d@stein>
In-Reply-To: <20130312231641.5283a8ed@stein>
References: <512726B2.1050901@kabelmail.de> <5127270B.8020505@kabelmail.de>
	<20130222193418.4752a7a0@stein> <512B19DA.10707@kabelmail.de>
	<513EEAF8.2050807@kabelmail.de> <20130312151800.4680377f@stein>
	<1363121979.27803.229.camel@thor.lan>
	<20130312231641.5283a8ed@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Ralf Moder <ralf.moder@kabelmail.de>

On Mar 12 Stefan Richter wrote:
> On Mar 12 Peter Hurley wrote:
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

PS:
This backing of workqueues by a dynamically sized thread pool was
implemented in kernel 2.6.36 by Tejun Heo.  Older kernels used a fixed
number of threads per queue (either as many treads per queue as CPUs in the
system, or one thread per queue, depending on queue type).  This older
workqueue implementation could lead to deadlocks like you describe, and one
of the goals of the 2.6.36 workqueue infrastructure overhaul was to
prevent this type of deadlock.
-- 
Stefan Richter
-=====-===-= --== -==--
http://arcgraph.de/sr/



