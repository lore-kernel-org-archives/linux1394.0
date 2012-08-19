Date: Sun, 19 Aug 2012 12:27:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <20120819122759.30f9981f@stein>
In-Reply-To: <1345359002.6089.3.camel@thor>
References: <1345359002.6089.3.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 19 Peter Hurley wrote:
> spin_lock_bh() is insufficient to prevent simultaneous access & update
> to the list of registered bus address handlers. It is possible for the
> list to be accessed in interrupt context, since local requests are
> immediately dispatched from the caller's context.

I am not aware of any IRQ handlers which would send requests...

> In addition, *any*
> spinlock flavor will deadlock here if a local request sends another
> local request before returning (ie., is reentrant).

...nor of response handlers which would send requests.  Could you point
out where this is a problem?

> Instead, use RCU read locks for non-blocking list access, and
> RCU-flavored list add/del. As the existing api guarantees a handler
> will not run after removal, wait for outstanding RCU locks to complete
> before returning.

This may nevertheless be a good change.  It is at least inflexible to call
out of the core into upper layers with a core lock held.  I will review
your patch in more depth when I get the time.

[...]
> @@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
>  void fw_core_remove_address_handler(struct fw_address_handler *handler)
>  {
>  	spin_lock_bh(&address_handler_lock);
> -	list_del(&handler->link);
> +	list_del_rcu(&handler->link);
>  	spin_unlock_bh(&address_handler_lock);
> +	synchronize_rcu();
>  }
>  EXPORT_SYMBOL(fw_core_remove_address_handler);

synchronize_rcu() may sleep:  synchronize_rcu() -> wait_rcu_gp() ->
wait_for_completion().  Which means that we
  - must take care that fw_core_remove_address_handler() is called from
    process context only (I think it is; but we should have another look),
  - can and should replace spin_lock_bh() by spin_lock().
Furthermore, address_handler_lock should perhaps be renamed to
address_handler_list_lock since it does not serialize the handlers anymore.
-- 
Stefan Richter
-=====-===-- =--- =--==
http://arcgraph.de/sr/



