Message-ID: <47BC6939.4090704@s5r6.in-berlin.de>
Date: Wed, 20 Feb 2008 18:54:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>	<47BC48A1.2010105@control.lth.se>
	<47BC51C9.6000102@control.lth.se>	<1203524791.21593.31.camel@pisces.mit.edu>	<47BC5753.9000306@control.lth.se>
	<1203528165.21593.47.camel@pisces.mit.edu>
In-Reply-To: <1203528165.21593.47.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> 1.  In its simplest form we would need an ioctl for allocating a
> channel, allocating bandwidth, deallocating a channel, and deallocating
> bandwidth.  I haven't thought it through fully whether that should be 1
> ioctl, 2, or 4.

Deallocation ioctls should perhaps be separate from allocation ioctls.
In presence of automatic management, the input and output data
associated with allocation is slightly different from those associated
with deallocation.  (Could still be done with a single ioctl though.)

> 2.  Those allocations should be automatically re-established after a bus
> reset, when they are otherwise discarded by the IRM.

Should this be optional, like the automatism for deallocation?

When automatic re-allocation is performed, do clients want to be
informed of re-allocation failure events?

> 3.  There should be an extra argument for allocation that would let you
> choose whether or not the allocation is automatically released if the
> file descriptor is closed.  This makes it behave well if an application
> dies prematurely.  In _both_ cases, the automatic renewal in (2) would
> cease once the file descriptor is closed.  Because of this automatic
> deallocation, there needs to be a way to associate each allocation with
> a deallocation, so that if you explicitly deallocate something, the
> kernel knows that it no longer needs to be automatically released if the
> file descriptor is closed.

Right, each allocation is a resource similar to an address space
allocation.  Bandwidth allocations need to have a handle assigned which
is unique per client.  Channel allocations don't necessarily need to
have a unique handle because the channel number is already unique.  (But
then, address space allocations are unique by their address as well, so
there is probably /some/ reason to put a handle on it...)
-- 
Stefan Richter
-=====-==--- --=- =-=--
http://arcgraph.de/sr/



