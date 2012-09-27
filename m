Date: Thu, 27 Sep 2012 12:08:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <20120927120826.220c4294@stein>
In-Reply-To: <20120819122759.30f9981f@stein>
References: <1345359002.6089.3.camel@thor>
	<20120819122759.30f9981f@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Aug 19 Stefan Richter wrote:
> On Aug 19 Peter Hurley wrote:
> > @@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
> >  void fw_core_remove_address_handler(struct fw_address_handler *handler)
> >  {
> >  	spin_lock_bh(&address_handler_lock);
> > -	list_del(&handler->link);
> > +	list_del_rcu(&handler->link);
> >  	spin_unlock_bh(&address_handler_lock);
> > +	synchronize_rcu();
> >  }
> >  EXPORT_SYMBOL(fw_core_remove_address_handler);
> 
> synchronize_rcu() may sleep:  synchronize_rcu() -> wait_rcu_gp() ->
> wait_for_completion().  Which means that we
>   - must take care that fw_core_remove_address_handler() is called from
>     process context only (I think it is; but we should have another look),

All mainline users can sleep.

drivers/firewire/core-cdev.c::release_address_handler()

	ioctl handler

drivers/firewire/net.c::fwnet_broadcast_start()

	part of fwnet_open == "ifup"

drivers/firewire/net.c::fwnet_remove()

	device remove handler

drivers/firewire/sbp2.c::sbp2_remove()

	device remove handler

drivers/media/dvb/firewire/firedtv-fw.c::fdtv_init() and fdtv_exit()

	module init, module exit

drivers/target/sbp/sbp_target.c::sbp_target_agent_unregister()

	I guess this is a user context.  In any case, it also calls
	cancel_work_sync() which may sleep as well.

drivers/target/sbp/sbp_target.c::sbp_management_agent_unregister()

	ditto

sound/firewire/fcp.c::fcp_module_exit()

	module exit

Two out-of-tree users appear to be OK too:

sound/firewire/dice.c::dice_card_free()

	ALSA snd_card.private_free hook

sound/firewire/fireworks.c::echofire_card_free()

	ditto

-- 
Stefan Richter
-=====-===-- =--= ==-==
http://arcgraph.de/sr/



