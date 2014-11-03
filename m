Message-ID: <1415046608.17520.64.camel@acrs-z800-1>
Subject: Re: [PATCH] Fix lockup in op_release() with outstanding transactions
From: "Christopher R. Baker" <cbaker@rec.ri.cmu.edu>
Date: Mon, 03 Nov 2014 15:30:08 -0500
In-Reply-To: <20141102162822.451a6d2d@kant>
References: <1414786095.5384.13.camel@NREC-014563>
	<20141102162822.451a6d2d@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

[...]
> > I believe the true origin of my problem to be some quirky interaction
> > between my 1394b controllers (LSI FW643 revs 06 and 07) and my fancy
> > server hardware and/or BIOS,
> 
> ...or a buggy PCIe bridge/switch perhaps?

Yup, this is on the list.  In fact if I get another PCIe switch
involved, such as in Point Grey's FWB-PCIE-02 (2-port 1394b implemented
as 2 OHCI's and a simple PCIe switch), things get way worse on this
front.

It is also noteworthy that I'm stuck for the time being on a 3.2-ish
(Ubuntu 12.04 LTS) kernel with the latest firewire{-core,-ohci}
backported and managed via dkms.  My present hope is that a newer kernel
will at least include quirk support for whatever PCIe bizarreness is
going on, but I think all of that is secondary to what we're discussing
here.

> [...]
> > The following patch applies cleanly to the present git master and alters
> > the cleanup method to actively cancel pending transactions (instead of
> > just waiting for them to complete).  This touches a few disjoint
> > locations connected via a long chain of callbacks, so I've thoroughly
> > documented my alterations for the time being.  Any comment that begins
> > with "CRB" is meant to be removed before upstream submission.  I have
> > both inlined and attached the patch, as some lists seem to prefer one
> > over the other.
> > 
> > diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
> > index 5d997a3..e8227e6 100644
> > --- a/drivers/firewire/core-cdev.c
> > +++ b/drivers/firewire/core-cdev.c
> [...]
> 
> This could only be a part of the solution.  Even if you only run userspace
> protocol drivers (as opposed to kernelspace protocol drivers like
> firewire-sbp2, firewire-net, or one of the firewire drivers in sound/ or
> drivers/media/), there is still firewire-core issuing outbound
> transactions besides your userspace driver.  Hence, firewire-core's threads
> could get stuck under certain conditions too.

I agree that my proposed patch is only treating one among many probable
symptoms, and that a broader solution that actually guarantees
completion (natural or timeout) of all transactions is warranted.  In
fact, this may be the reason that I occasionally still get hard lockups,
often associated with a little storm of bus resets, even after
incorporating the fixes in the vicinity of bus resets that went into
linux 3.12.

> Therefore I tend to think that the preferrable approach would be to ensure
> that all transactions will be completed, naturally or by timeout.  There
> two ways to do that:
> 
>   - Start the timeout timer with a timeout sufficiently larger than
>     SPLIT_TIMEOUT before submitting the request to the OHCI.  When
>     receiving an AT-Req event with status "pending" before
>     receiving an AR-Resp, modify the timer with timeout = SPLIT_TIMEOUT.
> 
>     If a transaction times out before we got an AT-Req, call
>     card->driver->cancel_packet, then close the transaction.

> Or simpler:
> 
>   - Start the timeout timer before submitting the request to the OHCI,
>     like in the old days.
> 
>     If a transaction times out before we got an AT-Req, call
>     card->driver->cancel_packet, then close the transaction.
> 
> As long as a large SPLIT_TIMEOUT like the default 2000 ms is applied, the
> lack of precision of the latter method relative to the former method is
> negligible.

Let me speak this back to you so I'm sure we're on the same page:
Conceptually, there are two separate timeouts here:

 1 - The card isn't listening to me (or can't talk back), and I have
waited "too long" for the AT-Req interrupt.  This is tied to host-side
hardware/quirks and can be very short.

 2 - The 1394 device I'm trying to talk to isn't responding, and I have
waited "too long" for the AR-Resp interrupt.  This is tied most
specifically to the 1394 standard, but is presently inflated to
accommodate a wide variety of OHCI impl quirks.

Your first option is probably more semantically accurate, but requires a
more extensive state model than the two-state machine provided by
fw_transaction::is_split_transaction.  Something like a full-fledged
state enumeration (or maybe cheat and use the ACK_XXX enumerants) is
probably warranted here, with a lot of associated replumbing around the
timeout concept to manage the lifeline of the timer.

However, these timeouts do not run in parallel, and the first is
negligibly small in comparison to the second.  Thus, the second option
is probably "good enough" for all but the most prickly of sticklers, and
it can easily be prototyped by directly calling
start_split_transaction_timeout() in fw_send_request().

In either case, we are proposing that each and every transaction,
including local transactions, will get a timeout.  We already
setup_timer() every time, and I presume that mod_timer() is not too
terribly expensive, but are there any performance concerns here?

> Note that card->driver->cancel_packet is unsafe in the unlikely case that
> the OHCI resumes DMA and IRQ submission after all.

Yeah... every time I read through cancel_packet, it's not clear to me
how this is ever a definitely-provably-safe thing to do without
out-of-band guards like client->in_shutdown, and such guards get very
messy very fast.

Or are you suggesting that the card might "wake up" of its own accord
and start DMA-ing into memory that has been kfree'd by cancellation (and
maybe kmalloc'd by some totally unrelated subsystem?).  If that's the
case, then the net result is way scarier, but I thought that case was
covered by maintenance of card->transaction_list.

> Opinions?

I will at least prototype this second option and kick my test server off
some time in the next couple of days.  I think the first option is worth
pursuing, though, as it allows sticklers the ability to configure for
tighter adherence to the standard.  I might be able to poke around at
this later in the week if you would like me to, but I'm not sure I'll
sufficient cycles to really chase this out until later in November.

Thanks!

-Chris




