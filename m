Date: Mon, 22 Nov 2010 14:52:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: AR rewrite
Message-ID: <20101122145243.1b9609b7@stein>
In-Reply-To: <1290396143.24787.1.camel@maxim-laptop>
References: <4CE4E5AD.6060100@ladisch.de>
	<1290396143.24787.1.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 22 Maxim Levitsky wrote:
> On Thu, 2010-11-18 at 09:37 +0100, Clemens Ladisch wrote:
> > Move the AR DMA descriptors out of the buffer pages, and map the buffer
> > pages linearly into the kernel's address space.  This allows the driver
> > to ignore any page boundaries in the DMA data and thus to avoid any
> > copying around of packet payloads.

The division of descriptor buffers from data buffers, linear mapping of
data buffer pages, and double mapping of start pages as end pages sound
all good to me.

> > This fixes the bug where S800 packets that are so big (> 4080 bytes)
> > that they can be split over three pages were not handled correctly.

Actually I plan to submit my cheap 2x4K -> 2x8K patch=C2=B9 as an interim
solution for 2.6.37, since it (a) solves the 4K payload problem and
seems to marginally help with AR bandwidth and (b) did not regress
for me on any of the controllers that I have here.  Any objections?

=C2=B9) "firewire: ohci: fix reception of 4k sized asynchronous packets" of
Nov 13, now sitting at
http://git.kernel.org/?p=3Dlinux/kernel/git/ieee1394/linux1394-2.6.git;a=3D=
shortlog;h=3Drefs/heads/fixes

(No need to rebase the AR rewrite on top of that, I can handle such
trivial things.)

> > Furthermore, using streaming DMA mappings should improve perfomance on
> > architectures where coherent DMA mappings are not cacheable.  Even on
> > other architectures, the caching behaviour should be improved slightly
> > because the CPU no longer writes to the buffer pages.

On the other hand, streaming DMA might involve bounce buffers, but I
guess the GFP_DMA32 flag will prevent those on all architectures that
matter for FireWire.

> Only had a quick look at this, I wasa busy setting up my DVB card.
> This patch crashes at least my desktop upon firewire transfer.
> Will soon try to figure out why.

Maxim, since you already got your own hands dirty with OHCI-1394 AR DMA
programming, your review means a lot to me.

(I did not check the patch yet myself, will do so RSN.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D-=3D=3D =3D-=3D=3D-
http://arcgraph.de/sr/



