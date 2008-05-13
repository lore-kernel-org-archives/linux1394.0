Date: Tue, 13 May 2008 13:15:28 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
Message-ID: <20080513171528.GA12727@redhat.com>
References: <20080513152428.GA6427@redhat.com>
	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
Mime-Version: 1.0
In-Reply-To: <7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, May 13, 2008 at 09:00:20AM -0700, David Moore wrote:

> Great!  Thanks for doing this.  I have been dreading the possibility  
> that I might have to do it myself, knowing how complicated it would be  
> -- and indeed, it sure looks complicated.

It's not terribly complicated if you look at it closely.  There's just
lots of duplicated code that does (almost) the same thing, and I
haven't found a good way to collect it all into one place.

> I'm glad you managed to include the automatic reallocation and free-on- 
> close features.  That will be very handy.

I hope so.  But you can't, for example, allocate an ISO channel for
use by a camera using the free-on-close feature.  The application may
crash, leaving the camera happily using the channel after the kernel
frees it.  Unless we can tell the kernel how to stop the camera
too.

> I haven't read the code too carefully, but I did look at the API.  It  
> mostly looks good.  I have a few minor comments:
> 
> 1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a bitmask of  
> acceptable channels instead of just the desired channel number.  The  
> allocation will then pick any of those acceptable channels.  This will  
> save userspace quite a bit of work.  It might be wise to include a  
> second unused data field in the struct in case the number of channels  
> is increased beyond 64 in a future release of the spec.

I thought about that, but I worried about confusion between "Allocate
one of these channels" vs "allocate all of these channels".  Maybe I
should implement both, just so the users will be able to see the
difference?

> 2.  A clarification:  What happens if an app allocates some bandwidth  
> "free-on-close" and some other bandwidth "keep-allocated" --  If the  
> app then frees a portion of the bandwidth, which is freed first, the  
> "free-on-close" bandwidth or the "keep-allocated" bandwidth?

Hurm.  Looking at the code, it looks at the flags passed to the free
request, and only frees bandwidth for which the appropriate flag is
set.  I should document this carefully, because there's nothing to
prevent an application from accidentally freeing more bandwidth than
it allocated, most obviously by allocating the bandwidth
free-on-close, then manually freeing it without that flag.

> I'll study some more and let you know of anything else as it comes to  
> mind.

Please do!  I figure it's going to take at least three passes before
this is ready to commit, so the faster we get pass #2 done, the sooner
it'll be in the tree.

			-- JF



