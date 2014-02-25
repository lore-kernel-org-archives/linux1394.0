Date: Tue, 25 Feb 2014 02:42:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/5] firewire: core: Fix spinlock flavor in
	fw_core_handle_bus_reset()
Message-ID: <20140225024230.68ae313f@stein>
In-Reply-To: <530BECFB.1010002@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
	<1393278115-4269-5-git-send-email-peter@hurleysoftware.com>
	<20140225015430.7b4529fa@stein>
	<530BECFB.1010002@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 24 Peter Hurley wrote:
> On 02/24/2014 07:54 PM, Stefan Richter wrote:
> > BTW, how about we split fw_card.lock into
> >    - an fw_card.topology_mutex (and turn core-topology.c's atomic
> >      allocations into sleeping ones),

Still need to be GFP_NOIO though to prevent deadlock between SBP-2
reconnect and memory reclaim.  So the benefits are limited.

> >    - an fw_card.transaction_lock (which needs to remain a spinlock as long
> >      as AT and AR event handling is done in tasklet context),
> 
> So would we want to be able to run transactions while holding the topo_mutex?

Such an ability wouldn't be useful.  (Not sure if it would even be
detrimental.)  I merely had in mind to exploit self-id-complete event
handler's ability to sleep particularly for self-id-complete event related
business.

On the other hand, there is the old question whether AT, AR, IT, IR
handling couldn't be done in kthread contexts (e.g. workqueues) instead of
tasklet context as well.

> >    - an firewire-sbp2.sbp2_target.lock, to put an end to firewire-sbp2's
> >      repurposing of the core lock for purely sbp2_target and
> >      sbp2_logical_unit related things.  This one should probably be done
> >      even if we don't do the topology and transaction lock split.
> 
> Yeah, this needs doing. I'm not very knowledgeable about sbp-2 but the lock
> usage looks simple enough.

Yep, it looks like a straightforward mechanical conversion.  I should have
done it rather than talk about it.  But not at this hour of the day.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



