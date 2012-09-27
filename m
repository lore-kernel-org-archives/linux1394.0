From: Peter Hurley <peter@hurleysoftware.com>
Date: Thu, 27 Sep 2012 09:12:52 -0400
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <1348751572.2803.7.camel@thor>
References: <1345359002.6089.3.camel@thor>	<20120819122759.30f9981f@stein>
	<20120927120826.220c4294@stein>
In-Reply-To: <20120927120826.220c4294@stein>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Thu, 2012-09-27 at 06:08 -0400, Stefan Richter wrote:
> On Aug 19 Stefan Richter wrote:
> > On Aug 19 Peter Hurley wrote:
> > > @@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
> > >  void fw_core_remove_address_handler(struct fw_address_handler *handl=
er)
> > >  {
> > >  	spin_lock_bh(&address_handler_lock);
> > > -	list_del(&handler->link);
> > > +	list_del_rcu(&handler->link);
> > >  	spin_unlock_bh(&address_handler_lock);
> > > +	synchronize_rcu();
> > >  }
> > >  EXPORT_SYMBOL(fw_core_remove_address_handler);
> >=20
> > synchronize_rcu() may sleep:  synchronize_rcu() -> wait_rcu_gp() ->
> > wait_for_completion().  Which means that we
> >   - must take care that fw_core_remove_address_handler() is called from
> >     process context only (I think it is; but we should have another loo=
k),
>=20
> All mainline users can sleep.

[snip]

I agree.

However, did you see my follow-up note in which I pointed out that
synchronous removal of the address handler does not protect an address
handler that has been reassigned the same address from stale
transactions?

A more robust solution would be to hold the address handler in a
pending-delete list and delete the handler at the next bus reset.

Peter Hurley



