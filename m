Date: Tue, 11 Mar 2014 15:27:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: Fix unsafe 64-bit timestamp
Message-ID: <20140311152735.1d724269@stein>
In-Reply-To: <531EF092.6030501@hurleysoftware.com>
References: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>
	<20140311103901.2c071b15@stein>
	<531EF092.6030501@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 11 Peter Hurley wrote:
> On 03/11/2014 05:39 AM, Stefan Richter wrote:
> > There are a few issues with this patch.  In no particular oder:
> >    - It introduces alternative architecture-dependent implementations
> >      of atomics into device driver code.
>=20
> No different than if using a spinlock to protect split access.
> Some mechanism for 32-bit arches which is not required by 64-bit arches
> is necessary to use 64-bit timestamps.

I conflated two comments into one.
   + It adds #if/#else/#endif code sections.  Are the gains of two
     implementations greater than the cost of carrying both?  I am not
     convinced of that, but I am biased due to my belief that generation
     and reset_jiffies are dependent.
   + It adds implementation(s) of atomic64_t (although of a lighter-weight
     variant of it which only needs read and write accesses, no inc, no
     cmpxchg, etc.).
The latter comment is connected with the one about atomic64_t being there
for consideration.

[...]
> >    - Symbols are exported without using them.
> >      (BTW, as far as firewire-core's API to protocol drivers is concern=
ed,
> >      EXPORT_SYMBOL and EXPORT_SYMBOL_GPL are arguably synonymous.)
>=20
> Initially, I didn't provide a helper for sound. After adding the
> sound helper, leaving the raw accessor seemed like a good idea.

Oops, my mistake, the single EXPORT_SYMBOL_GPL that you added is in fact
being used.

[...]
> >    - core-card.c::bm_work is already safe because card->generation and
> >      card->reset_jiffies are read in a single card->lock protected
> >      section, while core-topology.c::fw_core_handle_bus_reset writes
> >      card->generation and card->reset_jiffies in a single card->lock
> >      protected section too.
>=20
> You're not seriously suggesting that unlocked access should be special-ca=
sed
> here simply because these two particular areas of code _currently_ happen
> to be mutually exclusive?

No, I am not suggesting this, neither seriously nor in jest.
I am only stating the fact that the core-card.c::bm_work and
core-topology.c::fw_core_handle_bus_reset reader-writer pair works
correctly.

Why this is correct is of secondary importance.  It may be correct because
Kristian thought about it and I accidentally did not break it. or it may
be correct because Kristian got it right by accident and I accidentally
did not break it.

> >    - To make core-cdev.c::iso_resource_work strictly compliant,
> >      card->reset_jiffies and device->generation need to be
> >      accessed as dependent data.  That is, fw_core_handle_bus_reset must
> >      write card->reset_jiffies before card->generation, and
> >      iso_resource_work needs to device->generation before
> >      card->reset_jiffies.
>=20
> I disagree.
>=20
> Everything that is not in bus_reset_work context has a stale view; the
> time computations accurately reflect the stale view.

bus_reset_work has a stale view as well.  We just need to make sure that
  - the rest of the software stack is even further behind than
    bus_reset_work,
  - hardware assists to not send requests for an outdated generation out
    to the wire.

card->reset_jiffies may be named misleadingly.  I am pretending now that
it is actually called card->birthdate_of_generation.

So here is my bug in core-cdev.c::iso_resource_work:

  - The operations in the self-id-complete event handler could be
    reordered such that a device->generation is written before
    card->birthdate_of_generation.  (Unlikely, but it seems from a
    superficial look that it is theoretically possible.)

  - Or/and the operations in the allocate-isoch-resource worker could be
    reordered such that the worker reads card->birthdate_of_generation
    before device->generation.

  - Either one of these can cause that the allocate-isoch-resource worker
    reads the timestamp of generation "n or older than n" and the
    generation sequence number of generation "n".

  - If the birthdate of generation "n or older than n" is more than 1000 ms
    in the past=C2=B9, then the worker will wait no longer and try to access
    the IRM.  If generation "n" is current, worker will probably succeed in
    doing so.  That way, worker may have disobeyed the 1000 ms waiting
    period in which only reallocations, not allocations, are supposed to
    happen.

    (But if generation "n" is not current anymore, no harm is done because
    the requests will be held back, with the OHCI hardware being the last
    but reliable safeguard.)

=C2=B9) actually, more than HZ jiffies in the past

sound/firewire/iso-resources.c::fw_iso_resources_allocate is not prone to
the reordering bug:

  - Its access to card->birthdate_of_generation could be reordered to
    happen within its spin_{,un}lock_irq(card->lock) protected section, in
    which case everything will be alright because this is serialized
    against the likewise protected writer section of the self-id-complete
    handler.

  - On the other hand, if there is no reordering going on in
    fw_iso_resources_allocate, then it might read
    card->birthdate_of_generation nonatomically exactly at the same time
    when core's write side updates it nonatomically.  This could cause
    fw_iso_resources_allocate to assume the birthdate to be far more
    behind than it really is.  But in this case, it invariably already has
    set r->generation to a generation number which is definitely not the
    current one.  Hence, the subsequent attempts to talk with the IRM will
    fail due to the outdated request generation.

Hence, fw_iso_resources_allocate is safe from this race condition.
Whether it is this way by deliberation or by accident, I don't know.

Anyway.  Just like the card:generation:node_id tuple, the
card:generation:birthdate_of_generation tuple is a connected dataset which
needs to be accessed in ways that achieve consistent results.  In case of
card:generation:node_id, firewire-core's topology and node management
offers two access methods to readers:

	/* the sophisticated lockless method */
	g =3D {card,device}->generation;
	smp_rmb();
	n =3D {whatever}->node_id;
or
	/* the old-fashioned but easy to understand serialized method */
	spin_lock(topology_lock);  /* currently, topology_lock =3D &card->lock */
	g =3D {card,device}->generation;
	n =3D {whatever}->node_id;
	spin_unlock(topology_lock);

At this time, firewire-core's topology management offers only the latter
way for safe access to the card:generation:birthdate_of_generation tuple.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- --=3D=3D -=3D-=3D=3D
http://arcgraph.de/sr/



