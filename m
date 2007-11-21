Message-ID: <59ad55d30711210910r51a29cecja391d71c1a3d8e79@mail.gmail.com>
Date: Wed, 21 Nov 2007 12:10:16 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
In-Reply-To: <4743400D.2060508@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 20, 2007 3:14 PM, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Jarod Wilson wrote:
...
> > While buffer-fill IR mode would seem to be a bit better than
> > packet-per-buffer IR mode for OHCI 1.0 controllers, the approach taken
> > here was to use packet-per-buffer. It turned out to be a bit difficult
> > (if not impossible) with buffer-fill to maintain the same API for both
> > OHCI 1.0 and 1.1, so with this approach, no changes are needed to the
> > juju-enabled userspace to get dv capture working, just this patch.
>
> But buffer-fill is used via libraw1394/ raw1394/ ieee1394/ ohci1394
> (a.k.a. rawiso), isn't it?  (I should look into the source instead of
> asking this.)

I don't know off-hand what the old stack uses, but I know that the
rawiso API just calls a callback you provide for each packet.  In the
callback you receive a pointer to the payload and there are no
guarantees on where in memory the payload is placed.  We can do this
with either buffer-fill or packet-per-buffer.  The reason we're using
packet-per-buffer here is that it's the only way can emulate the juju
iso API.  It's not going to lead to lower performance over a
buffer-fill approach.  Conceivably, and buffer-fill approach could use
less memory, but compared to rawiso, the packet-per-buffer approach
we're using is on par.

> > Of course, I wouldn't yet call it perfect, as my captures (via dvgrab
> > and kino) tend to have a touch more artifacts in them than with a 1.1
> > controller in the same system and I see the occasional packet dropped,
>
> I'm totally unfamiliar with DV formats and protocol, hence I have no
> idea what the consequences of dropped packets on the resulting video
> are.  *If* buffer-fill is necessary to solve this and the userspace ABI
> prevents the use of buffer-fill, then an ABI change (or extension) would
> be the right thing to do.  But can't there be shortcuts taken for the
> special(?) case of supporting clients of the old stack's (and
> libra1394's) rawiso interface?

The dropped packets aren't caused by buffer fill vs.
packet-per-buffer, and I don't it's the memcpy's either.  There's
almost no load on the machine while capturing.  We are rewriting this
to DMA straight into the user buffer now, which may or may not make
the problem go away, but we decided that there's no point in debugging
this heavily before we have the final structure of the code laid out.

> > but its still a lot better than nothing, eh?
>
> Needless to say, as long as the new stack drops packets on systems where
> the old stack doesn't, or even if there will merely remain a
> considerably higher CPU load than with the old stack, it is not a
> feasible replacement for the old stack.  Also, if it takes us too long
> to resolve this, we will eventually be asked what's up with having two
> IEEE 1394 stacks in the kernel for so long, one stagnating and the other
> partially unusable, and both clearly undermaintained.

Sure, this was just a heads-up to say that we're working on closing
this gap.  With the approach we're doing now, we'll use two (or more,
in case of payloads spanning page boundaries) packet per-buffer
descriptors per packet: one for the headers to strip and one for the
payload.  This allows userspace to direct the payload straight into
the mmap()'ed buffer and we avoid the copy.

cheers,
Kristian



