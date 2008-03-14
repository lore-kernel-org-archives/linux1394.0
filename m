From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: sync AT dma buffer before use
Date: Fri, 14 Mar 2008 14:26:26 -0400
References: <200803121743.29438.jwilson@redhat.com>
	<200803122111.55754.jwilson@redhat.com>
	<47D8EA7F.8040703@s5r6.in-berlin.de>
In-Reply-To: <47D8EA7F.8040703@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803141426.26098.jwilson@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Thursday 13 March 2008 04:49:03 am Stefan Richter wrote:
> >> So this patch shouldn't do
> >> anything, except that it inserts a call which happens to have barrier
> >> characteristics on some platforms.
>
> ...and potentially delays execution.
>
> > ...but got lucky in that it actually helps this particular setup (x86_64
> > kernel, dual quad-core opteron, 8G RAM, 3 FireWire controllers). Hrm.
>
> Unless you or I spot the real solution earlier, you could also try
> replacing your dma_sync_ with mb() and with mdelay() respectively to see
> what aspect of the dma_sync_ is fixing your setup. =A0Also move the mb()
> to other interesting places of the involved code.

So it would seem I screwed up something in my testing, and failed to reprod=
uce=20
the panic after adding '[PATCH] firewire: fw-ohci: use dma_alloc_coherent f=
or=20
ar_buffer' to the mix. Best as I can tell now, the panic was actually=20
resolved by that patch, as backing out the sync altogether now works just a=
s=20
well as with the sync, with an mb and with an mdelay.

This sort of makes some degree of sense, since this is another x86_64 syste=
m=20
w/>=3D 4GB of RAM. It would appear possible that at some higher layer, wher=
e AT=20
and AR transactions are coordinated with one another, we were getting an AT=
=20
packet into a bad state due to its corresponding AR traffic being stuck in =
a=20
non-coherent buffer we couldn't read. But this is only semi-informed=20
speculation...

--=20
Jarod Wilson
jwilson@redhat.com



