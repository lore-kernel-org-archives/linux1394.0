Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate
	buffers	for	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4765690D.50308@s5r6.in-berlin.de>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<4765690D.50308@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 14:55:48 -0500
Message-Id: <1197834949.27414.92.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2007-12-16 at 19:06 +0100, Stefan Richter wrote:
> > Once this is done, we can actually remove the dual-buffer support from
> > juju and use packet-per-buffer for everything.
> 
> There have been concerns raised whether this can be done with a
> comparably low overhead as dual-buffer, which might be relevant in
> embedded applications or to people who want to capture many simultaneous
> streams on a single box.

Well, if dual-buffer truly provides a performance advantage, you're
right, we should keep it.

Looking at the code, however, I think the current packet-per-buffer
support should be just as fast as the dual buffer support.  Both are
zero-copy.  Is the larger number of descriptors required for the
packet-per-buffer program the concern?

-David




