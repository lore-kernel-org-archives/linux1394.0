Subject: Re: Image interleave with juju stack and 2 cameras
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47BC6E15.9000001@control.lth.se>
References: <47BB0F99.3080101@control.lth.se>
	<1203446333.28871.8.camel@aries.csail.mit.edu>
	<47BC48A1.2010105@control.lth.se> <47BC51C9.6000102@control.lth.se>
	<1203524791.21593.31.camel@pisces.mit.edu>
	<47BC5753.9000306@control.lth.se>
	<1203528165.21593.47.camel@pisces.mit.edu>
	<47BC6E15.9000001@control.lth.se>
Date: Wed, 20 Feb 2008 13:31:08 -0500
Message-Id: <1203532268.8650.7.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Wed, 2008-02-20 at 19:14 +0100, Anders Blomdell wrote:

> > 1.  In its simplest form we would need an ioctl for allocating a
> > channel, allocating bandwidth, deallocating a channel, and deallocating
> > bandwidth.  I haven't thought it through fully whether that should be 1
> > ioctl, 2, or 4.
> Should create_iso_context then check that the file descriptor has allocated the
> channel that is specified?
> 

No, you might be listening to a single ISO channel on two hosts at once
-- but only one of those hosts had to initialize the streaming device
and allocate the channel/bandwidth.

> > 2.  Those allocations should be automatically re-established after a bus
> > reset, when they are otherwise discarded by the IRM.
> Where is the channel allocations transferred to the IRM (or BM) now?

There is no kernel code for that if I understand you correctly.  You can
look at the libraw1394 source (the juju version -- may only be available
as a Fedora SRPM) for an example of manual user-space allocation.
However, that's not what we want because it requires opening the device
file of the device that contains the IRM.  Instead, we want the kernel
to directly communicate with the IRM device.  I don't think there's any
code in the kernel for anything similar yet.

> > 
> > 3.  There should be an extra argument for allocation that would let you
> > choose whether or not the allocation is automatically released if the
> > file descriptor is closed.  
> What rationale is there for keeping an allocation after a close?
> 

Similar to above -- you may want to set up a transfer in one application
(or host), but do the listening in another application (or host).

-David




