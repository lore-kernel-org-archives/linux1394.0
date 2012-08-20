Date: Mon, 20 Aug 2012 03:04:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <20120820030450.7f5bfa37@stein>
In-Reply-To: <1345403610.7706.72.camel@thor>
References: <1345359002.6089.3.camel@thor> <20120819122759.30f9981f@stein>
	<1345403610.7706.72.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 19 Peter Hurley wrote:
> Hi Stefan,
> 
> On Sun, 2012-08-19 at 06:27 -0400, Stefan Richter wrote:
> > On Aug 19 Peter Hurley wrote:
> > > spin_lock_bh() is insufficient to prevent simultaneous access & update
> > > to the list of registered bus address handlers. It is possible for the
> > > list to be accessed in interrupt context, since local requests are
> > > immediately dispatched from the caller's context.
> > 
> > I am not aware of any IRQ handlers which would send requests...
> 
> Purely theoretical there with respect to interrupt context.
> 
> fw_send_request() does specifically document allowing calls from an
> atomic context. If the caller is actually in_irq() or irqs_disabled(),
> local_bh_enable() will WARN when releasing the spinlock.

There are various atomic contexts besides IRQ context. :-)

You are right though that the special requirement to have IRQs enabled if
issuing a request to the local node, introduced by commit ea102d0ec475, is
glaringly undocumented.

> An example from an early prototype that was holding a spinlock when
> calling fw_send_request();
[...]

OK.

> > > In addition, *any*
> > > spinlock flavor will deadlock here if a local request sends another
> > > local request before returning (ie., is reentrant).
> > 
> > ...nor of response handlers which would send requests.  Could you point
> > out where this is a problem?
> 
> Out-of-tree TTY over firewire. Still a little ways from staging
> submission. I discovered this while getting a loopback tty device
> working. Ultimately, it probably won't depend on this fix anyway though,
> as the only place left that's reentrant will soon be replaced by kicking
> off a workqueue instead.

BTW, even if recursion were possible, you would have to be very careful
not to overuse the stack.

> > [...]
> > > @@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
> > >  void fw_core_remove_address_handler(struct fw_address_handler *handler)
> > >  {
> > >  	spin_lock_bh(&address_handler_lock);
> > > -	list_del(&handler->link);
> > > +	list_del_rcu(&handler->link);
> > >  	spin_unlock_bh(&address_handler_lock);
> > > +	synchronize_rcu();
> > >  }
> > >  EXPORT_SYMBOL(fw_core_remove_address_handler);
> > 
> > synchronize_rcu() may sleep:  synchronize_rcu() -> wait_rcu_gp() ->
> > wait_for_completion().  Which means that we
> >   - must take care that fw_core_remove_address_handler() is called from
> >     process context only (I think it is; but we should have another look),
> >   - can and should replace spin_lock_bh() by spin_lock().
> > Furthermore, address_handler_lock should perhaps be renamed to
> > address_handler_list_lock since it does not serialize the handlers anymore.
> 
> All the in-tree use of fw_core_remove_address_handler() is from process
> context (AFAICT anyway - the sbp target uses GFP_KERNEL allocs in the
> code paths where the address handler is removed so I assume it can sleep
> there).
> 
> However, an even better way of addressing this would be to remove the
> synchronization requirement from the api. This would necessitate change
> to the way unit drivers handle device removal.
> 
> Easiest would be for unit drivers to call synchronize_rcu() themselves.
> Next easiest, would be for unit drivers to replace the kfree() on their
> device private data with kfree_rcu() (hopefully, the unit drivers are
> already checking the state of the unit device in their handlers
> anyway...).
> 
> This more explicit approach would also reinforce that the unit driver is
> responsible for managing references to the unit device (eg, when storing
> the device data ptr as callback data - either for transactions or for
> address handlers).

I disagree with all of this.  The two suggestions involving the need to
use the RCU API in protocol drivers clearly show how an implementation
detail of firewire-core would bleed into upper layers --- in an even worse
way compared to how the current address_handler_lock imposes some
restrictions on upper layers.

The third suggestion is bad too; it adds a need for nontrivial reference
counting (and quite possibly also a need for new state variables in unit
data) whereas the alternative --- synchronous unregistration of address
handlers (either with the current synchronization by a lock, or the RCU
synchronization in fw_core_remove_address_handler in your patch) --- is
cheaper and easier.
-- 
Stefan Richter
-=====-===-- =--- =-=--
http://arcgraph.de/sr/



