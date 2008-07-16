Subject: Re: Packet-per-buffer support
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <487E4194.10600@s5r6.in-berlin.de>
References: <1216186903.5831.18.camel@pisces.mit.edu>
	<1216232293.26078.3.camel@dmoore.corp.google.com>
	<20080716182728.10467.qmail@stuge.se>
	<487E4194.10600@s5r6.in-berlin.de>
Date: Wed, 16 Jul 2008 14:54:04 -0700
Message-Id: <1216245244.26078.19.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-07-16 at 20:44 +0200, Stefan Richter wrote:
> Peter Stuge wrote:
> > On Wed, Jul 16, 2008 at 11:18:13AM -0700, David Moore wrote:
> >>> ioctl()
> >> Oops, this is a read() not an ioctl(), but my reasoning still
> >> applies.
> > 
> > Mine too.
> 
> I'm only guessing, but I too think that process context is preferable. 
> Then the involved CPU load is subject to the normal scheduling which the 
> user can influence, more or less.

Yes, I am inclined to agree as well.

There are only two main drawbacks of this approach:

 - This will introduce some latency into the application because the
read() will now block as the memmoves take place (of course, this is
only for ohci 1.0).

 - There are currently no hooks in the read() handler to deal with this
custom per-context processing, but that can be added of course.


-David




