From: Peter Hurley <peter@hurleysoftware.com>
Date: Fri, 24 Aug 2012 13:40:15 -0400
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <1345830015.3023.8.camel@thor>
References: <1345359002.6089.3.camel@thor>	<20120819122759.30f9981f@stein>
	<1345403610.7706.72.camel@thor> <20120820030450.7f5bfa37@stein>
In-Reply-To: <20120820030450.7f5bfa37@stein>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Sun, 2012-08-19 at 21:04 -0400, Stefan Richter wrote:
> On Aug 19 Peter Hurley wrote:
> > Hi Stefan,
> >=20
> > On Sun, 2012-08-19 at 06:27 -0400, Stefan Richter wrote:
> > > On Aug 19 Peter Hurley wrote:
> > > > @@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
> > > >  void fw_core_remove_address_handler(struct fw_address_handler *han=
dler)
> > > >  {
> > > >  	spin_lock_bh(&address_handler_lock);
> > > > -	list_del(&handler->link);
> > > > +	list_del_rcu(&handler->link);
> > > >  	spin_unlock_bh(&address_handler_lock);
> > > > +	synchronize_rcu();
> > > >  }
> > > >  EXPORT_SYMBOL(fw_core_remove_address_handler);
> > >=20
> > > synchronize_rcu() may sleep:  synchronize_rcu() -> wait_rcu_gp() ->
> > > wait_for_completion().  Which means that we
> > >   - must take care that fw_core_remove_address_handler() is called fr=
om
> > >     process context only (I think it is; but we should have another l=
ook),
> > >   - can and should replace spin_lock_bh() by spin_lock().
> > > Furthermore, address_handler_lock should perhaps be renamed to
> > > address_handler_list_lock since it does not serialize the handlers an=
ymore.
> >=20
> > All the in-tree use of fw_core_remove_address_handler() is from process
> > context (AFAICT anyway - the sbp target uses GFP_KERNEL allocs in the
> > code paths where the address handler is removed so I assume it can sleep
> > there).
> >=20
> > However, an even better way of addressing this would be to remove the
> > synchronization requirement from the api. This would necessitate change
> > to the way unit drivers handle device removal.
> >=20
> > Easiest would be for unit drivers to call synchronize_rcu() themselves.
> > Next easiest, would be for unit drivers to replace the kfree() on their
> > device private data with kfree_rcu() (hopefully, the unit drivers are
> > already checking the state of the unit device in their handlers
> > anyway...).
> >=20
> > This more explicit approach would also reinforce that the unit driver is
> > responsible for managing references to the unit device (eg, when storing
> > the device data ptr as callback data - either for transactions or for
> > address handlers).
>=20
> I disagree with all of this.  The two suggestions involving the need to
> use the RCU API in protocol drivers clearly show how an implementation
> detail of firewire-core would bleed into upper layers --- in an even worse
> way compared to how the current address_handler_lock imposes some
> restrictions on upper layers.
>=20
> The third suggestion is bad too; it adds a need for nontrivial reference
> counting (and quite possibly also a need for new state variables in unit
> data) whereas the alternative --- synchronous unregistration of address
> handlers (either with the current synchronization by a lock, or the RCU
> synchronization in fw_core_remove_address_handler in your patch) --- is
> cheaper and easier.

I had to think about this for a while.

The existing synchronous address handler removal certainly protects the
address handler from execution after removal. How does the core protect
any subsequent handler from stale transactions?

ISTM that the implicit design assumption is that only a unit device (or
handler that will survive the lifetime of the fw_card) can "own" an
address handler. I was suggesting that design assumption be made
explicit.



