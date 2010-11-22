Message-ID: <4CEA7F03.3020708@ladisch.de>
Date: Mon, 22 Nov 2010 15:32:35 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: AR rewrite
References: <4CE4E5AD.6060100@ladisch.de>	<1290396143.24787.1.camel@maxim-laptop>
	<20101122145243.1b9609b7@stein>
In-Reply-To: <20101122145243.1b9609b7@stein>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Actually I plan to submit my cheap 2x4K -> 2x8K patch=C2=B9 as an interim
> solution for 2.6.37, since it (a) solves the 4K payload problem and
> seems to marginally help with AR bandwidth and (b) did not regress
> for me on any of the controllers that I have here.  Any objections?

Not really, but there is that larger-than-4KB-buffers problem on the
Apple K2 and allegedly the LSI FW643.

> > On Thu, 2010-11-18 at 09:37 +0100, Clemens Ladisch wrote:
> > > Furthermore, using streaming DMA mappings should improve perfomance on
> > > architectures where coherent DMA mappings are not cacheable.  Even on
> > > other architectures, the caching behaviour should be improved slightly
> > > because the CPU no longer writes to the buffer pages.
>=20
> On the other hand, streaming DMA might involve bounce buffers,

I suspect that even bounce buffers, if they were used, would be faster
than all the copying that is currently going on in the AR code when
there is heavy traffic.  :)

> but I guess the GFP_DMA32 flag will prevent those on all architectures
> that matter for FireWire.

Yes; the OHCI spec requires that the controller can access (at least)
the full 32-bit address space.

(I looked for OHCI implementations for nommu architectures because of
the MMU dependency, but for embedded devices, almost nobody seems to
care about OHCI.)


Regards,
Clemens



