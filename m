Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate
	buffers	for	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47656CAA.4020804@s5r6.in-berlin.de>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<47656CAA.4020804@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 15:04:24 -0500
Message-Id: <1197835464.27414.100.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2007-12-16 at 19:21 +0100, Stefan Richter wrote:
> David Moore wrote:
> > I think I know what the problems are here.  For your non-working OHCI
> > 1.1 controller, could you comment out this line near line 69 of
> > dc1394/juju/capture.c and see if it makes it work:
> > 
> >     f->packets[0].control |= FW_CDEV_ISO_SKIP;
> 
> Yes, this makes coriander work with VT6307/OHCI-1.1 and, according to a
> quick test, doesn't affect the already working TSB82AA2.

Okay, good, that confirms my suspicion.  I'll describe the problem:

The OHCI 1.1 spec does not describe what happens in the case where a
single packet straddles 3 or more dual-buffer descriptors.
Specifically, should firstResCount and secondResCount be updated for the
"middle" descriptors or only for the first and last?

It seems that some controllers update the middle descriptors and some
don't.  I don't blame them, considering that it's unspecified in the
spec.  For buffer-fill descriptors, it is documented that the middle
descriptor should _not_ be updated, so it's reasonable for some
controllers to take this route.

The problem is that the code currently assumes (in
handle_ir_dualbuffer_packet) that firstResCount and secondResCount of
the middle descriptor are always updated.  This problem is typically
manifested when "sync" is enabled because only then do we have a
situation where a single packet can straddle three descriptors.

I do have a patch for this -- however, it's not pretty.  It requires us
to parse the headers of every packet that goes by to get its length, and
then predict where these "middle" descriptors are and selectively ignore
the value of firstResCount and secondResCount there.

This is one reason why I was hoping to eliminate dual-buffer support.

I will mull it over some more -- maybe there's a better fix for this
bug.

-David




