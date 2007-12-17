Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171217k642f0ce3o99d20cf030d822ae@mail.gmail.com>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<4765690D.50308@s5r6.in-berlin.de>
	<1197834949.27414.92.camel@pisces.mit.edu>
	<59ad55d30712171217k642f0ce3o99d20cf030d822ae@mail.gmail.com>
Date: Mon, 17 Dec 2007 15:29:45 -0500
Message-Id: <1197923385.27127.17.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2007-12-17 at 15:17 -0500, Kristian Høgsberg wrote:
> So to sum that up, you can only do zero-copy packet-per-buffer DMA
> when you know exactly how big the payloads will be, and only IIDC has
> that property.  With the current interface, dv capture, FFADO and
> mpeg2 capture has a chance of hitting the dual buffer zero copy path,
> and as I outline in my other email, we can make it work even for OHCI
> 1.0 sw fallback.
> 

I understand that variable-length packets are a concern, but
packet-per-buffer still handles them in a zero-copy fashion.

The benefit of dual-buffer for these streams is that it will reduce the
number of padding gaps between packets.  However, an application has to
expect these gaps anyway, since only a OHCI 1.0 controller may be
available.  So what advantage does dual-buffer really provide in this
case?  And how do we properly inform the application whether these gaps
exist or not for a particular stream, in such a way that doesn't make
the interface too confusing to use?

-David




