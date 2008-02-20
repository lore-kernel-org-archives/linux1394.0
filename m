Subject: Re: Image interleave with juju stack and 2 cameras
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47BC5753.9000306@control.lth.se>
References: <47BB0F99.3080101@control.lth.se>
	<1203446333.28871.8.camel@aries.csail.mit.edu>
	<47BC48A1.2010105@control.lth.se>  <47BC51C9.6000102@control.lth.se>
	<1203524791.21593.31.camel@pisces.mit.edu>
	<47BC5753.9000306@control.lth.se>
Date: Wed, 20 Feb 2008 12:22:45 -0500
Message-Id: <1203528165.21593.47.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Wed, 2008-02-20 at 17:37 +0100, Anders Blomdell wrote:
> > When in-kernel allocation is implemented, it will probably be done with
> > a separate ioctl because many applications might need to know the
> > channel number before they allocate the iso context.  Also, it will need
> > additional arguments that create_iso_context doesn't provide, such as a
> > list of acceptable channel numbers.  Finally, it will need to be
> > coordinated with a method of bandwidth allocation as well.  All those
> > requirements will motivate the need for a new ioctl.
> OK, tell me what is needed, and I'll give it a try.
> 

Okay, I'll try to lay out the issues here.  Kristian or Stefan, please
chime in if I miss something:

1.  In its simplest form we would need an ioctl for allocating a
channel, allocating bandwidth, deallocating a channel, and deallocating
bandwidth.  I haven't thought it through fully whether that should be 1
ioctl, 2, or 4.

2.  Those allocations should be automatically re-established after a bus
reset, when they are otherwise discarded by the IRM.

3.  There should be an extra argument for allocation that would let you
choose whether or not the allocation is automatically released if the
file descriptor is closed.  This makes it behave well if an application
dies prematurely.  In _both_ cases, the automatic renewal in (2) would
cease once the file descriptor is closed.  Because of this automatic
deallocation, there needs to be a way to associate each allocation with
a deallocation, so that if you explicitly deallocate something, the
kernel knows that it no longer needs to be automatically released if the
file descriptor is closed.

Okay, I think that's about it.

-David




