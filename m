Message-ID: <4DD53670.1040807@ladisch.de>
Date: Thu, 19 May 2011 17:25:36 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings
	for iso packets
References: <4DC960B2.40406@ladisch.de>	<20110510203826.17d1ad91@stein>	<4DCAAEFF.8060907@ladisch.de>	<20110517223618.43633eee@stein>	<4DD36B16.6040802@ladisch.de>
	<20110519154720.7133c107@stein>
In-Reply-To: <20110519154720.7133c107@stein>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Implementing synchronization in firewire-core (to be called in upper layer
> drivers) sounds natural since the initial DMA-mapping happens there... at
> the moment.=C2=B9  The downside is that it is hard or impossible to make =
such a
> synchronization routine a NOP=C2=B2 on coherent architectures.
>=20
> That latter downside can likely be avoided if the syncing happens either
> in firewire-ohci or in the upper layer drivers.
>=20
> =C2=B9)  The folks who were involved in IP-over-1394 implementation for J=
uju
> asked me why firewire-core uses homegrown scatter gather buffers for
> isochronous I/O rather than <linux/scatterlist.h>.

For historical reasons, of course.  :)
That excuse isn't as easy when Juju is called the "new" stack ...

Using sg_table might be useful because it also allows boundaries smaller
than one page, but the assumption of iso data being part of a virtually
contiguous buffer (where the page boundaries are just an invisible
implementation detail) is already baked in the current user space API.

> Aside from this question, I wonder whether it could make sense to move
> more of the buffer allocation and DMA mapping out of the core, into
> the users (the upper layer drivers and core-cdev.c).

I think that it should move in the opposite direction, i.e., that DMA
mapping belongs into the driver of the device that actually does the
DMA, firewire-ohci.  E.g., the necessity of having to export the OHCI
controller's struct device feels like a layering violation, and nobody
except the OHCI driver should need to know that buffers are to be
allocated with GFP_DMA32.  (There will have to be changes when adding
support for 48-bit physical DMA.)

> What's your impression from having to deal extensively with it in your
> IR+IT using drivers?

My drivers don't want to deal with memory at such a low abstraction
level, I even abstracted away the fw_iso_buffer_* functions into
packets-buffer.c.  (firedtv-fw.c has similar code; this needs merging.)


Regards,
Clemens



