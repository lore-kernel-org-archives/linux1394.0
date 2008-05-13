Message-Id: <BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20080513171528.GA12727@redhat.com>
Mime-Version: 1.0 (Apple Message framework v919.2)
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
Date: Tue, 13 May 2008 10:40:14 -0700
References: <20080513152428.GA6427@redhat.com>
	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
	<20080513171528.GA12727@redhat.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net


On May 13, 2008, at 10:15 AM, Jay Fenlason wrote:
> I hope so.  But you can't, for example, allocate an ISO channel for
> use by a camera using the free-on-close feature.  The application may
> crash, leaving the camera happily using the channel after the kernel
> frees it.  Unless we can tell the kernel how to stop the camera
> too.
>

One option is:  If an app has allocated anything free-on-close and it  
dies without cleaning up, force a bus reset.  I think(?) that would  
stop the camera from streaming, and it would definitely clean up any  
dangling allocations.

This is the approach that Mac OS takes and it works pretty well.

On the other hand, I don't really mind if the camera keeps streaming  
despite not having an allocation.  In all likelihood, the application  
will be started right up again.  I consider it much more annoying when  
a resource stays allocated despite the application having died.

>> I haven't read the code too carefully, but I did look at the API.  It
>> mostly looks good.  I have a few minor comments:
>>
>> 1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a bitmask  
>> of
>> acceptable channels instead of just the desired channel number.  The
>> allocation will then pick any of those acceptable channels.  This  
>> will
>> save userspace quite a bit of work.  It might be wise to include a
>> second unused data field in the struct in case the number of channels
>> is increased beyond 64 in a future release of the spec.
>
> I thought about that, but I worried about confusion between "Allocate
> one of these channels" vs "allocate all of these channels".  Maybe I
> should implement both, just so the users will be able to see the
> difference?
>

Yeah, that's not a bad idea.  Although I can't really think of any  
current application where a device uses more than one channel  
simultaneously.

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
>

Well, it should definitely be allowed to free more bandwidth than  
you've allocated, since the app may be cleaning up after another  
device or previous app.

-David




