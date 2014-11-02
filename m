Date: Sun, 2 Nov 2014 16:28:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fix lockup in op_release() with outstanding transactions
Message-ID: <20141102162822.451a6d2d@kant>
In-Reply-To: <1414786095.5384.13.camel@NREC-014563>
References: <1414786095.5384.13.camel@NREC-014563>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Christopher R. Baker" <cbaker@rec.ri.cmu.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 31 Christopher R. Baker wrote:
>  1 - My 1394 card stops responding, until
>  2 - I rmmod/insmod firewire-ohci, which
>  3 - Has a good (90+%) chance of locking up rmmod (i.e., rmmod never
> returns), in a way that breaks subsequent attempts to insmod, and
>  4 - Requires a hard reboot of the whole system to clear.
>=20
> ... this is bad.
>=20
> I believe the true origin of my problem to be some quirky interaction
> between my 1394b controllers (LSI FW643 revs 06 and 07) and my fancy
> server hardware and/or BIOS,

...or a buggy PCIe bridge/switch perhaps?

> but that this root cause is exposing an
> assumption in the OHCI driver about an interrupt that "always" occurs in
> response to an I/O write, leading to the situation above. My present
> understanding of the typical sequence of events is:
>=20
> 0 - Userland: Async write some bytes
>=20
> 1 - Kernel-land: create transaction object, add to list of active
> transactions, push down to PHY for processing
>=20
> 2 - PHY->Kernel (interrupt, almost immediately in response): got it!
> transaction in progress.  If necessary (non-local), kernel assigns a
> time-out event to the transaction that will clean it up if the
> transaction times out in the PHY.
>=20
> 4 - Either via timeout or natural completion, the transaction is pulled
> off of the active list, and userland is notified of the net result.
>=20
> What I think is happening is that I'm getting into a situation where #1
> is occurring, but #2 is not, so I end up with an active transaction with
> no remaining path to completion, which means that in core-cdev.c near
> line 1776, in fw_device_op_release():
>=20
> wait_event(client->tx_flush_wait, !has_outbound_transactions(client));
>=20
> ... never returns.
>=20
> so "client_put(client)" shortly thereafter never occurs, and thus rmmod
> cannot succeed because the card is busy, and one or more locks in the
> vicinity are permanently held until a hard reboot.
[...]

You analysis of the problem is correct.  It is a known problem, but until
now I assumed this problem was limited to a few buggy OHCI-1394 chips
which occasionally lock up, such as JMicron JMB38x.  Therefore I for one
haven't acted on the problem yet, nor has anybody else obviously.

The history of 1394 outbound transaction timeout implementation in Linux is
this:

  - In the original implementation of firewire-core, and I believe in
    its predecessor ieee1394 as well, was to count the timeout from when
    just before the request was put into the DMA queue.

  - In v2.6.38, firewire-core was changed to count the timeout only from
    just after when the OHCI-1394 sent an AT-Req IRQ event.=B9  This is more
    correct with properly working hardware, since the former way of doing
    it could cause the timeout to fire too early.  However, this way of
    doing it relies on the hardware to continue to send IRQ events, while
    the harsh reality is that some chips suddenly just lock up themselves.
    https://git.kernel.org/linus/410cf2bd3dc6

  - Unrelated to the previous change, the default timeout was changed in
    v2.6.39 from IEEE 1394's minimum of 100 ms to a value more fit to the
    real world of 2000 ms.
    https://git.kernel.org/linus/dd5eeb99f47d

--------
=B9) There are two interrupt events involved in an outbound transaction:
AT-Request and AR-Response.  As a curious aside, the latter could happen
before the former in case of sufficiently low latency of the responder.

> Sadly, repeating the problem requires that you somehow finagle your PCIe
> controller into a situation where the card still appears to be present,
> and I/O writes succeed, but interrupts are no longer delivered.  It may
> be possible to simulate the phenomenon by selective lobotomization
> somewhere in ohci.c, but I haven't gotten that far yet.

In the past, I have sometimes managed to hit the problem by connecting an
IIDC camera to a JMB381, receive video in Coriander, and fiddle with one
or another control slider in Coriander during that.  Haven't tried it in a
while.

> The following patch applies cleanly to the present git master and alters
> the cleanup method to actively cancel pending transactions (instead of
> just waiting for them to complete).  This touches a few disjoint
> locations connected via a long chain of callbacks, so I've thoroughly
> documented my alterations for the time being.  Any comment that begins
> with "CRB" is meant to be removed before upstream submission.  I have
> both inlined and attached the patch, as some lists seem to prefer one
> over the other.
>=20
> diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
> index 5d997a3..e8227e6 100644
> --- a/drivers/firewire/core-cdev.c
> +++ b/drivers/firewire/core-cdev.c
[...]

This could only be a part of the solution.  Even if you only run userspace
protocol drivers (as opposed to kernelspace protocol drivers like
firewire-sbp2, firewire-net, or one of the firewire drivers in sound/ or
drivers/media/), there is still firewire-core issuing outbound
transactions besides your userspace driver.  Hence, firewire-core's threads
could get stuck under certain conditions too.

Therefore I tend to think that the preferrable approach would be to ensure
that all transactions will be completed, naturally or by timeout.  There
two ways to do that:

  - Start the timeout timer with a timeout sufficiently larger than
    SPLIT_TIMEOUT before submitting the request to the OHCI.  When
    receiving an AT-Req event with status "pending" before
    receiving an AR-Resp, modify the timer with timeout =3D SPLIT_TIMEOUT.

    If a transaction times out before we got an AT-Req, call
    card->driver->cancel_packet, then close the transaction.

Or simpler:

  - Start the timeout timer before submitting the request to the OHCI,
    like in the old days.

    If a transaction times out before we got an AT-Req, call
    card->driver->cancel_packet, then close the transaction.

As long as a large SPLIT_TIMEOUT like the default 2000 ms is applied, the
lack of precision of the latter method relative to the former method is
negligible.

Note that card->driver->cancel_packet is unsafe in the unlikely case that
the OHCI resumes DMA and IRQ submission after all.

Opinions?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- =3D-=3D=3D ---=3D-
http://arcgraph.de/sr/



