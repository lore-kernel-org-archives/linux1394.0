Date: Thu, 27 Sep 2012 18:48:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <20120927184856.65852441@stein>
In-Reply-To: <1348751572.2803.7.camel@thor>
References: <1345359002.6089.3.camel@thor> <20120819122759.30f9981f@stein>
	<20120927120826.220c4294@stein> <1348751572.2803.7.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 27 Peter Hurley wrote:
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
[...]
> did you see my follow-up note in which I pointed out that
> synchronous removal of the address handler does not protect an address
> handler that has been reassigned the same address from stale
> transactions?

I did see this message and still had it in my folder of messages waiting
for an answer.  In fact, I was actually composing an answer today in the
morning but hadn't sent it yet.

But until now I apparently misunderstood what you meant at the time.  Now
I think you are referring to the following race conditions.

Condition 1:

  driver A maintains handler X for |
  address range M...O              |
                                   |
  driver A unregisters the range   |
  and its handler X:               |
                                   |  driver B registers address range
  spin_lock(&a_h_lock);            |  N...P (overlaps M...O) and its
  list_del_rcu(&handler->link);    |  handler Y:
  spin_unlock(&a_h_lock);          |
                                   |  spin_lock(&a_h_lock);
                                   :  list_add_tail_rcu(&handler->link,
                                   :             &address_handler_list);
                                   :  spin_unlock(&a_h_lock);
                                   :
  synchronize_rcu();               :
                                   |

During the period which I marked with ":" instead of "|", a CPU which has
not yet seen the list update will handle requests to the range N...O with
handler X, but a CPU which has seen the update will handle such requests
with handler Y.

This condition is trivial.  A handler needs to be prepared for nonsensical
requests to the address range anyway.  The kernel does not have full
control over the state of remote nodes.  A remote node may still issue
requests to M...O/ N...O for seconds or days after the M...O range was
removed.  Or for some reason a remote node may send requests to N...P/
N...O long before the kernel begins to handle range N...P.

Condition 2:

  driver A maintains handler X for |
  address range M...N              |
                                   |
  driver A unregisters the range   |
  and its handler X:               |
                                   |  driver A registers address range
  spin_lock(&a_h_lock);            |  O...P (does not overlap M...N) and
  list_del_rcu(&handler->link);    |  reuses handler X for that:
  spin_unlock(&a_h_lock);          |
                                   |  spin_lock(&a_h_lock);
                                   :  list_add_tail_rcu(&handler->link,
                                   :             &address_handler_list);
                                   :  spin_unlock(&a_h_lock);
                                   :
  synchronize_rcu();               :
                                   |

During the period which I marked with ":" instead of "|", a CPU which has
not yet seen the list update will let X handle requests to the old range.

This is trivial too.  Either the driver is able to cope.  Or it is not,
but then it is buggy, it should have waited for
fw_core_remove_address_handler() to return if it needs an external
guarantee that X does not receive requests to M...N anymore at some point
in time.

Or do you have some other condition in mind?


> A more robust solution would be to hold the address handler in a
> pending-delete list and delete the handler at the next bus reset.

At the moment I cannot see how this would make anything safer or easier.


On Aug 24 Peter Hurley wrote:
> On Sun, 2012-08-19 at 21:04 -0400, Stefan Richter wrote:
[...]
> > synchronous unregistration of address
> > handlers (either with the current synchronization by a lock, or the RCU
> > synchronization in fw_core_remove_address_handler in your patch) --- is
> > cheaper and easier.
>=20
> I had to think about this for a while.
>=20
> The existing synchronous address handler removal certainly protects the
> address handler from execution after removal. How does the core protect
> any subsequent handler from stale transactions?
>=20
> ISTM that the implicit design assumption is that only a unit device (or
> handler that will survive the lifetime of the fw_card) can "own" an
> address handler. I was suggesting that design assumption be made
> explicit.

There is no such design assumption.  Currently, an IEEE 1212 address range
allocation and the associated handler of inbound requests is independent
of a particular card device=C2=B9, node device, or unit device.  We have ra=
nge
allocations which outlive any card or node or unit, and we have address
range allocations which come and go during the lifetime of devices or
units.

Besides, the lifetime of fw_device instances and of fw_node devices is
guaranteed to end before the lifetime of the respective parent device.

--------
=C2=B9) If somebody is strongly interested in API extensions which allow
   per-card Configuration ROM entries and per-card address allocations,
   then he could certainly send a proposed implementation for such a
   feature.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D--=3D =3D=3D-=3D=3D
http://arcgraph.de/sr/



