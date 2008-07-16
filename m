Subject: Re: Packet-per-buffer support
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <487D9306.1070200@s5r6.in-berlin.de>
References: <1216186903.5831.18.camel@pisces.mit.edu>
	<487D9306.1070200@s5r6.in-berlin.de>
Date: Wed, 16 Jul 2008 10:11:51 -0700
Message-Id: <1216228311.26078.1.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-07-16 at 08:19 +0200, Stefan Richter wrote:
> David Moore wrote:
> > The concatenation is essentially a series of memcopies that walk through
> > the packet payloads.  In the best case (all packets are equal size and
> > fill the buffers), it does no work.  In the worst case (packets of
> > varying size), it has to memcpy every byte in the payload before
> > presenting it to the user.
> 
> Could mmap()'s mapping be manipulated to reduce memcopies/ memmoves?

I presume that could only work on page-sized manipulations, right?  For
packet compaction, we need memmoves of a few bytes at a time.

-David




