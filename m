Date: Tue, 25 Feb 2014 01:54:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/5] firewire: core: Fix spinlock flavor in
	fw_core_handle_bus_reset()
Message-ID: <20140225015430.7b4529fa@stein>
In-Reply-To: <1393278115-4269-5-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
	<1393278115-4269-5-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 24 Peter Hurley wrote:
> The lone caller of fw_core_handle_bus_reset(), bus_reset_work(),
> calls from workqueue worker context; thus the interrupt state is
> known to be on, and the interrupt state need not be saved and restored.
> 
> Use spin_lock_irq()/spin_unlock_irq().

OK.

BTW, how about we split fw_card.lock into
  - an fw_card.topology_mutex (and turn core-topology.c's atomic
    allocations into sleeping ones),
  - an fw_card.transaction_lock (which needs to remain a spinlock as long
    as AT and AR event handling is done in tasklet context),
  - an firewire-sbp2.sbp2_target.lock, to put an end to firewire-sbp2's
    repurposing of the core lock for purely sbp2_target and
    sbp2_logical_unit related things.  This one should probably be done
    even if we don't do the topology and transaction lock split.
Just thinking out loud.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



