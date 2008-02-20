Message-ID: <47BC6E15.9000001@control.lth.se>
Date: Wed, 20 Feb 2008 19:14:45 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	
	<1203446333.28871.8.camel@aries.csail.mit.edu>	
	<47BC48A1.2010105@control.lth.se>
	<47BC51C9.6000102@control.lth.se>	
	<1203524791.21593.31.camel@pisces.mit.edu>	
	<47BC5753.9000306@control.lth.se>
	<1203528165.21593.47.camel@pisces.mit.edu>
In-Reply-To: <1203528165.21593.47.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> On Wed, 2008-02-20 at 17:37 +0100, Anders Blomdell wrote:
>>> When in-kernel allocation is implemented, it will probably be done with
>>> a separate ioctl because many applications might need to know the
>>> channel number before they allocate the iso context.  Also, it will need
>>> additional arguments that create_iso_context doesn't provide, such as a
>>> list of acceptable channel numbers.  Finally, it will need to be
>>> coordinated with a method of bandwidth allocation as well.  All those
>>> requirements will motivate the need for a new ioctl.
>> OK, tell me what is needed, and I'll give it a try.
>>
> 
> Okay, I'll try to lay out the issues here.  Kristian or Stefan, please
> chime in if I miss something:
> 
> 1.  In its simplest form we would need an ioctl for allocating a
> channel, allocating bandwidth, deallocating a channel, and deallocating
> bandwidth.  I haven't thought it through fully whether that should be 1
> ioctl, 2, or 4.
Should create_iso_context then check that the file descriptor has allocated the
channel that is specified?

> 2.  Those allocations should be automatically re-established after a bus
> reset, when they are otherwise discarded by the IRM.
Where is the channel allocations transferred to the IRM (or BM) now?
> 
> 3.  There should be an extra argument for allocation that would let you
> choose whether or not the allocation is automatically released if the
> file descriptor is closed.  
What rationale is there for keeping an allocation after a close?

> This makes it behave well if an application
> dies prematurely.  In _both_ cases, the automatic renewal in (2) would
> cease once the file descriptor is closed.  Because of this automatic
> deallocation, there needs to be a way to associate each allocation with
> a deallocation, so that if you explicitly deallocate something, the
> kernel knows that it no longer needs to be automatically released if the
> file descriptor is closed.
> 
> Okay, I think that's about it.
> 
> -David
> 


-- 
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden



