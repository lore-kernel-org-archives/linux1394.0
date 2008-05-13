Message-ID: <4829D62B.5070205@s5r6.in-berlin.de>
Date: Tue, 13 May 2008 19:55:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
	<20080513171528.GA12727@redhat.com>
In-Reply-To: <20080513171528.GA12727@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Tue, May 13, 2008 at 09:00:20AM -0700, David Moore wrote:
>> 1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a bitmask of  
>> acceptable channels instead of just the desired channel number.  The  
>> allocation will then pick any of those acceptable channels.  This will  
>> save userspace quite a bit of work.  It might be wise to include a  
>> second unused data field in the struct in case the number of channels  
>> is increased beyond 64 in a future release of the spec.

Since the channel field in the iso packet header is 6 bits wide, the 
IEEE 1394 isochronous protocol will never support more than 64 channels.

Maybe higher-level protocols which are embedded into the IEEE 1394 
isochronous protocol will do their own extensions, but the firewire-core 
API does not deal with higher-level protocols.

> I thought about that, but I worried about confusion between "Allocate
> one of these channels" vs "allocate all of these channels".  Maybe I
> should implement both, just so the users will be able to see the
> difference?

Please only implement
     "I want _all_ of the specified channels allocated."
This is how the low-level allocation protocol as per 1394(a) works.

The other variant
     "Pick the first available channel out of the following list of
     channels for me."
should be implemented in userspace only.

>> 2.  A clarification:  What happens if an app allocates some bandwidth  
>> "free-on-close" and some other bandwidth "keep-allocated" --  If the  
>> app then frees a portion of the bandwidth, which is freed first, the  
>> "free-on-close" bandwidth or the "keep-allocated" bandwidth?
> 
> Hurm.  Looking at the code, it looks at the flags passed to the free
> request, and only frees bandwidth for which the appropriate flag is
> set.  I should document this carefully, because there's nothing to
> prevent an application from accidentally freeing more bandwidth than
> it allocated, most obviously by allocating the bandwidth
> free-on-close, then manually freeing it without that flag.

I haven't looked at your API and implementation yet, but here is what I 
think it should be like:  A portion of allocated bandwidth or a set of 
allocated channels should be a /resource/ with a unique /handle/. 
(Unique for the opener of the fw_cdev.)

After the opener acquired a resource, it can
   - be notified when it lost the resource (due to failed
     auto-reallocation, or if auto-reallocation was not requested...
     is the latter interesting at all?),
   - deallocate this resource, i.e. this exact same portion of bandwidth
     or set of channels,
   - modify his resource?  I think not.  To modify it, it should IMO be
     sufficient if the library deallocates the resource and allocates a
     new one.

>> I'll study some more and let you know of anything else as it comes to  
>> mind.
> 
> Please do!  I figure it's going to take at least three passes before
> this is ready to commit, so the faster we get pass #2 done, the sooner
> it'll be in the tree.

I for one have currently a lot of other stuff going on, but I'll try to 
support you to get it ready for maybe 2.6.27(-rc1).

(Hrrmph, I haven't even checked out Dan's current libraw1394 yet...)
-- 
Stefan Richter
-=====-==--- -=-= -==-=
http://arcgraph.de/sr/



