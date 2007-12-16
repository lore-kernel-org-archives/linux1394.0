Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers
	for	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47652316.1090905@s5r6.in-berlin.de>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 12:21:33 -0500
Message-Id: <1197825693.27414.71.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2007-12-16 at 14:07 +0100, Stefan Richter wrote:
> And in case anyone wonders:  Of the 5 controllers which I currently have
> in active duty (3 different OHCI 1.0 ones, 1 TI OHCI 1.1, 1 VIA OHCI
> 1.1), there is still only the TI controller working with coriander.

I think I know what the problems are here.  For your non-working OHCI
1.1 controller, could you comment out this line near line 69 of
dc1394/juju/capture.c and see if it makes it work:

    f->packets[0].control |= FW_CDEV_ISO_SKIP;

If so, I know what the problem is (it's in fw-ohci.c, dealing with
packets that span 3 or more descriptors).

For the OHCI 1.0 controllers, the problem is that Kristian originally
assumed dual-buffer would be available when he wrote the juju patch for
libdc1394.  The DMA program constructed in userspace thus does not work
for OHCI 1.0.

I think libdc1394 is the only app which has made these assumptions, so
we can fix it by changing the libdc1394 code, and then updating the
firewire-cdev.h documentation to be clear on what is allowed and what is
not allowed.  The current API of juju is fine I think.

Once this is done, we can actually remove the dual-buffer support from
juju and use packet-per-buffer for everything.

-David




