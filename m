Message-ID: <59ad55d30712171217k642f0ce3o99d20cf030d822ae@mail.gmail.com>
Date: Mon, 17 Dec 2007 15:17:12 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for DMA
	descriptors
In-Reply-To: <1197834949.27414.92.camel@pisces.mit.edu>
MIME-Version: 1.0
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<4765690D.50308@s5r6.in-berlin.de>
	<1197834949.27414.92.camel@pisces.mit.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Dec 16, 2007 2:55 PM, David Moore <dcm@mit.edu> wrote:
> On Sun, 2007-12-16 at 19:06 +0100, Stefan Richter wrote:
> > > Once this is done, we can actually remove the dual-buffer support from
> > > juju and use packet-per-buffer for everything.
> >
> > There have been concerns raised whether this can be done with a
> > comparably low overhead as dual-buffer, which might be relevant in
> > embedded applications or to people who want to capture many simultaneous
> > streams on a single box.
>
> Well, if dual-buffer truly provides a performance advantage, you're
> right, we should keep it.
>
> Looking at the code, however, I think the current packet-per-buffer
> support should be just as fast as the dual buffer support.  Both are
> zero-copy.  Is the larger number of descriptors required for the
> packet-per-buffer program the concern?

All the world is not IIDC.  All the IEC61883 based protocols (DV,
Audio, MPEG2) use variable payload size streaming to throttle the
rate.  There is no way for  the recieving end to predict how big the
payload of the next packet will be.  IIDC cameras (AFAICT) are always
synced to the bus clock and deliver a preditable stream of bytes.
However, a CD player streaming on firewire (don't laugh, they exist :)
 will often be clocked by an internal crystal and the clock skew alone
make the payload size unpredicable.  Also, you can't know the exact
algorithm by which it throttles the payload rate - it could be
throttling between 0 or 8 samples per packet or between 5 and 6 for
example.

So to sum that up, you can only do zero-copy packet-per-buffer DMA
when you know exactly how big the payloads will be, and only IIDC has
that property.  With the current interface, dv capture, FFADO and
mpeg2 capture has a chance of hitting the dual buffer zero copy path,
and as I outline in my other email, we can make it work even for OHCI
1.0 sw fallback.

cheers,
Kristian



