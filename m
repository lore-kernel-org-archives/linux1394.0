Date: Thu, 19 May 2011 15:47:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings
	for iso packets
Message-ID: <20110519154720.7133c107@stein>
In-Reply-To: <4DD36B16.6040802@ladisch.de>
References: <4DC960B2.40406@ladisch.de> <20110510203826.17d1ad91@stein>
	<4DCAAEFF.8060907@ladisch.de> <20110517223618.43633eee@stein>
	<4DD36B16.6040802@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 18 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > On May 11 Clemens Ladisch wrote:
> > > Stefan Richter wrote:
> > > >   - Without having thought deeply about it:  Can't we sync in
> > > >     dequeue_event (IR) and queue_iso (IT)?=20=20
> > >=20
> > > dequeue_event should be possible, but as for queue_iso, the API allows
> > > filling the payoad buffer after queueing the packet.  (I don't know if
> > > anybody does this, though.)
> >=20
> > Queuing IT buffers before they are filled sounds unreliable.  The
> > application program would race with the controller's DMA.  Real
> > controllers' IT FIFOs are not particularly deep --- 8 kByte at best, 2
> > kByte in most controllers --- but still.
>=20
> OHCI 1.1 9.3.2:
> | The Host Controller is permitted to work up to two cycles ahead of the
> | current cycle time.
>=20
> That's 0.25 =C2=B5s; no software will dare to come near it.

Oh good, I didn't remember this clause.  Fortunately this clause is also
already present in OHCI 1.0 and still present in a 1.2 draft that I once
found somewhere.

> > So, how motivated are we to start to support the use case of "I have go=
t a
> > non-coherent architecture, know my controller's IT DMA intimately enoug=
h,
> > and want to fill IT buffers after they were queued in a userspace drive=
r"?
>=20
> At the moment, non-coherent architectures are not supported at all (and
> as far as we know, nobody has ever tried),

Sure; I consider this thread more about how far we want to go when (or if)
we add non-coherent DMA support.

In other words, the decision whether we enhance current streaming iso DMA
to include proper syncing or switch to coherent iso DMA should be governed
by the runtime impact on current working architectures and by how the code
turns out to look like.  Support of deferred IT buffer filling appears to
be of lesser importance to this decision.

> and it's unlikely that there
> will be any such new design.  So it makes sense to optimize as much as
> possible for coherent architectures (where dma_sync_* is essentially
> a NOP).
>=20
> Requirements for filling IT buffers are undocumented at the moment.  I
> suggested queueing packets in advance only as a workaround for the low
> performance of queue_iso; this should have been improved somewhat by my
> other patch.
>=20
> (I gather from this question that you are not very motivated to be
> responsible for accepting that big pile of #ifdef's?  ;-)

The number of #ifdefs is not a big deal as long as it is fairly
concentrated in the code.  Though some of the #ifdeffery could be expressed
in drivers/firewire/Kconfig instead, perhaps.

The only real concern here is that we have to add architecture specific
code into the driver, which should obviously be avoided whenever possible
for sake of maintainability of the overall kernel.

As for taking responsibility:  Before commit and linux-next exposure, I
would repost to LKML and maybe linux-arch, and request comments.  If
nobody there minds, then fine.

BTW, since Linus predicted last week's -rc7 to be the last .39-rc, I
concluded that any noncoherent iso DMA work is going to be 2.6.41 stuff at
the earliest.  Which is among the reasons why I am responding a bit slow to
this patch series.

> I'll look into moving the dma_sync_*s into the OHCI driver.

I was asking myself where to sync (if we go the streaming DMA route with
non-coherent architecture support).  We have precedents of every variant
of DMA handling (including allocation, address mapping, synchronization,
deallocation):
  - all done in firewire-ohci,
  - some parts done in firewire-core,
  - some parts done in upper layer drivers.
[core-cdev.c is somewhat special in this set o layers, as it is a middle
man between firewire-core and upper layer drivers (which are implemented in
userspace).  core-cdev.c could be counted as core or as upper layer.]

An example for the first way of organization is asynchronous reception.
An example of the last is physical response DMA in the < 4GB range which is
only used by firewire-sbp2 (without firewire-core providing an interface
to this kind of DMA).

Implementing synchronization in firewire-core (to be called in upper layer
drivers) sounds natural since the initial DMA-mapping happens there... at
the moment.=C2=B9  The downside is that it is hard or impossible to make su=
ch a
synchronization routine a NOP=C2=B2 on coherent architectures.

That latter downside can likely be avoided if the syncing happens either
in firewire-ohci or in the upper layer drivers.

=C2=B9)  The folks who were involved in IP-over-1394 implementation for Juju
asked me why firewire-core uses homegrown scatter gather buffers for
isochronous I/O rather than <linux/scatterlist.h>.  Aside from this
question, I wonder whether it could make sense to move more of the buffer
allocation and DMA mapping out of the core, into the users (the upper
layer drivers and core-cdev.c).  What's your impression from having to
deal extensively with it in your IR+IT using drivers?

=C2=B2)  For approximations of NOP along the lines of your following note:

> > On patch 1/3:  Ideal would be an implementation that is recognizable as
> > dead code to the compiler on cache-coherent architectures.
>=20
> Most such arches use the inline functions from
> include/asm-generic/dma-mapping-common.h, which don't look to be too bad
> (but always at least check for dev->dma_ops->sync_* =3D=3D NULL).

Right, the something->dev->dma_ops->sync... dereference will be introduced.

[Generally speaking we should already perform that check and possible call
of the sync method because it does something vital even on some coherent
architectures --- copying from or to bounce buffers on 64 bit
architectures without IOMMU hardware --- but we avoid that by GFP_DMA32
allocations of course.]
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D-=3D =3D--=3D=3D
http://arcgraph.de/sr/



