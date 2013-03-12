Message-ID: <1363121979.27803.229.camel@thor.lan>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 12 Mar 2013 16:59:39 -0400
In-Reply-To: <20130312151800.4680377f@stein>
References: <512726B2.1050901@kabelmail.de> <5127270B.8020505@kabelmail.de>
	<20130222193418.4752a7a0@stein> <512B19DA.10707@kabelmail.de>
	<513EEAF8.2050807@kabelmail.de> <20130312151800.4680377f@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: Ralf Moder <ralf.moder@kabelmail.de>, linux1394-devel@lists.sourceforge.net

On Tue, 2013-03-12 at 15:18 +0100, Stefan Richter wrote:
> On Mar 12 Ralf Moder wrote:
> > Other tests have shown that even the own workqueue is not enough.
> > The deadlock also occurs here.  Not nearly as  often, but it happens.
> > Only with the tasklet can I yet be sure that the deadlock does not occur.
> > 
> > But why does the workqueue not work? Here an idea:
> > After a bus reset, the self-id-handler (bus_reset_work) called.
> > Among other things at_context_flush() is called, which ensures that unsent
> > packets are sent.
> 
> It does not send unsent requests.  It cancels unsent requests.
> (Transaction is completed with RCODE_GENERATION.)
> 
> AFAIU the deadlock is when the transaction is never completed at all.
> (Of course in theory, all transactions are eventually completed.)
> 
> > But  what happens when bus_reset_work() after the at_context_flush() is
> > interrupted by a lock_request (e.g. alloc bandwidth) and if this
> > lock_request is interrupted by a bus reset again, so that the packet
> > could not be sent?
> > 
> > The self-id-complete interrupt occurs but since bus_reset_work() has not
> > yet gone through completely, it can not be hooked again in the work queue,
> > so that the lock_request () is never sent.
> 
> "queue_work(fw_workqueue, &ohci->bus_reset_work)" does enqueue
> bus_reset_work (IOW will make this work "pending") regardless whether a
> worker thread is still working on ohci->bus_reset_work or not.
> 
> [Since fw_workqueue is non-reentrant, execution of this newly queued work
> is deferred until after the currently running work of the same instance is
> finished.  In "non-non-reentrant" workqueues, the work instance could be
> executed immediately in parallel on another CPU.  In kernel 3.7, all
> workqueues were changed to be non-reentrant.  fw_workqueue has already
> been marked non-reentrant in kernel 3.0, i.e. before the self-ID-complete
> hander was converted from tasklet to worklet in kernel 3.2.]
> 
> While a work is "pending", another attempt to queue it will return false
> ( == zero) and not change the state of the work.  In this regard a worklet
> is like a tasklet:  Multiple queueing attempts /before/ the worklet or
> tasklet is being acted upon will result in this worklet or tasklet to be
> acted upon just once, not multiple times.
> 
> But regardless whether queue_work() returned true or false, the
> work /will/ be executed after queue_work() returned.  In this sense, the
> first, second, third, and last call in a rapid series of calls to
> queue_work() are equally successful.
> 
> [...]
> > Since the tasklet seems to work without problems but because of the
> > TSB41BA3DI we are forced to use ohci_read_phy_reg(), here's a question:
> > Would it be possible the mutex_lock() in ohci_read_phy_reg() (and thus in
> > ohci_update_phy_reg()) to be replaced by a spinlock, so that the function
> > can be used even in a tasklet?
> 
> It would require to remove msleep() from read_phy_reg() and
> write_phy_reg(), and maybe to increase the maximum number of for loop
> iterations from the current 103 to something more.
> 
> Or add a "bool can_sleep" call parameter to the PHY register accessors and
> then do the msleep conditionally on can_sleep, and change all users to
> set the can_sleep parameter according to their execution context.
> 
> Either way, non-sleeping PHY register access is less likely to succeed and
> is at the same time unfriendly to processing latency and bandwidth of the
> whole system.
> 
> We should better find the cause of the deadlock and fix that, instead of
> trying to revert the self-ID-complete handler to a tasklet.

Hi Stefan,

Sorry, I've been busy with tty stuff.

The workaround for the TI bug is unsafe. Generating a deadlock is
trivial: simply calling fw_run_transaction() from any unit driver's
update() method will hang if another bus reset happens before or while
those packets are transmitted:

1. the unit driver's update() method is running from the fw_workqueue
2. this thread calls fw_run_transaction(), which sends a packet and
sleeps, waiting for packet completion. This has just slept the
fw_workqueue and the thread servicing the workqueue.
3. a bus reset occurs. The Host Controller enters and stays in the bus
reset condition.
4. bus_reset_work() is queued but cannot run. So the AT DMA programs
aren't flushed.
5. the packet is never completed.
6. Deadlock.

Of course, the sequence does not need to originate from the update()
method; any code running from the fw_workqueue that uses
fw_run_transaction() can hang as well.

That's why when Ralf moved the bus reset to it's own workqueue, this
solved the deadlock most of the time.

I recommend the TI workaround be reverted. There are simply too many
unconsidered consequences of delaying bus resets until a process context
can be scheduled.

For those TI chips requiring the selfID workaround, they should use
TI-specific PHY reads using mdelay() rather than msleep().

Regards,
Peter Hurley






