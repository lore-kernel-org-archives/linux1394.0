Subject: Re: Image interleave with juju stack and 2 cameras
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47BC51C9.6000102@control.lth.se>
References: <47BB0F99.3080101@control.lth.se>
	<1203446333.28871.8.camel@aries.csail.mit.edu>
	<47BC48A1.2010105@control.lth.se>  <47BC51C9.6000102@control.lth.se>
Date: Wed, 20 Feb 2008 11:26:31 -0500
Message-Id: <1203524791.21593.31.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-02-20 at 17:14 +0100, Anders Blomdell wrote:

> After some more thought, I think that the simplest and least error prone way to
> handle iso channel allocations, is to modify ioctl_create_iso_context
> (drivers/firewire/fw-cdev.c) to assign request->channel an unique value iff it
> contains a suitable magic value (if it hadn't been defined as a __u32, -1 would
> have been a possible choice).
> 

When in-kernel allocation is implemented, it will probably be done with
a separate ioctl because many applications might need to know the
channel number before they allocate the iso context.  Also, it will need
additional arguments that create_iso_context doesn't provide, such as a
list of acceptable channel numbers.  Finally, it will need to be
coordinated with a method of bandwidth allocation as well.  All those
requirements will motivate the need for a new ioctl.

But either way, the eventual goal is for the kernel to handle these
things, not user-space.

-David




