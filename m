Date: Mon, 20 Aug 2012 02:11:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 locking the card?
Message-ID: <20120820021156.52040527@stein>
In-Reply-To: <1345404357.7706.80.camel@thor>
References: <1345404357.7706.80.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 19 Peter Hurley wrote:
> While reconnoitering issues surrounding bus address handlers, I ran
> across this block of code in the sbp2 driver's status handler,
> sbp2_status_write():
> 
> 	.....
> 
> 	/* Lookup the orb corresponding to this status write. */
> 	spin_lock_irqsave(&card->lock, flags);
> 	list_for_each_entry(orb, &lu->orb_list, link) {
> 		if (STATUS_GET_ORB_HIGH(status) == 0 &&
> 		    STATUS_GET_ORB_LOW(status) == orb->request_bus) {
> 			orb->rcode = RCODE_COMPLETE;
> 			list_del(&orb->link);
> 			break;
> 		}
> 	}
> 	spin_unlock_irqrestore(&card->lock, flags);
> 
> 	.....
> 
> Does someone know why the sbp2 driver is preventing every transaction
> from being sent while it scans what appears to be a private list per
> LUN?

There is no reason.  Perhaps there was a reason before fw-sbp2 was
submitted for mainline inclusion or in some very early mainline versions; I
haven't checked.  (E.g. interaction with firewire-core's bus reset handler
perhaps.)

> Should claiming the card lock be replaced with a per-LUN lock instead?

firewire-sbp2 should indeed rather use an own lock instance, and
card->lock should become private to firewire-core.

Currently, card-lock not only protects the per-LU ORB list but also the
per-target "blocked" state (and per-LU "blocked" state).  Hence a
straight-forward lock replacement would be a per-target lock instance.

Furthermore, the replacement lock could an should be accessed with
spin_lock_bh rather than spin_lock_irq{,save}.

Also note that there are lu->generation versus card->generation
comparisons currently protected by card->lock.  This may require extra
considerations.

Besides, I am not satisfied with the scsi_block_requests/
scsi_unblock_requests business.  I would like to get rid of it all but
haven't gotten around to do that yet.
-- 
Stefan Richter
-=====-===-- =--- =-=--
http://arcgraph.de/sr/



