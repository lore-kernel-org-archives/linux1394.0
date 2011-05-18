Message-ID: <4DD36B16.6040802@ladisch.de>
Date: Wed, 18 May 2011 08:45:42 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings
	for iso packets
References: <4DC960B2.40406@ladisch.de>	<20110510203826.17d1ad91@stein>	<4DCAAEFF.8060907@ladisch.de>
	<20110517223618.43633eee@stein>
In-Reply-To: <20110517223618.43633eee@stein>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On May 11 Clemens Ladisch wrote:
> > Stefan Richter wrote:
> > >   - Without having thought deeply about it:  Can't we sync in
> > >     dequeue_event (IR) and queue_iso (IT)?=20=20
> >=20
> > dequeue_event should be possible, but as for queue_iso, the API allows
> > filling the payoad buffer after queueing the packet.  (I don't know if
> > anybody does this, though.)
>=20
> Queuing IT buffers before they are filled sounds unreliable.  The
> application program would race with the controller's DMA.  Real
> controllers' IT FIFOs are not particularly deep --- 8 kByte at best, 2
> kByte in most controllers --- but still.

OHCI 1.1 9.3.2:
| The Host Controller is permitted to work up to two cycles ahead of the
| current cycle time.

That's 0.25 =C2=B5s; no software will dare to come near it.

> So, how motivated are we to start to support the use case of "I have got a
> non-coherent architecture, know my controller's IT DMA intimately enough,
> and want to fill IT buffers after they were queued in a userspace driver"?

At the moment, non-coherent architectures are not supported at all (and
as far as we know, nobody has ever tried), and it's unlikely that there
will be any such new design.  So it makes sense to optimize as much as
possible for coherent architectures (where dma_sync_* is essentially
a NOP).

Requirements for filling IT buffers are undocumented at the moment.  I
suggested queueing packets in advance only as a workaround for the low
performance of queue_iso; this should have been improved somewhat by my
other patch.

(I gather from this question that you are not very motivated to be
responsible for accepting that big pile of #ifdef's?  ;-)


I'll look into moving the dma_sync_*s into the OHCI driver.

> On patch 1/3:  Ideal would be an implementation that is recognizable as
> dead code to the compiler on cache-coherent architectures.

Most such arches use the inline functions from
include/asm-generic/dma-mapping-common.h, which don't look to be too bad
(but always at least check for dev->dma_ops->sync_* =3D=3D NULL).


Regards,
Clemens



