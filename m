Message-ID: <4829DCB0.7060409@s5r6.in-berlin.de>
Date: Tue, 13 May 2008 20:23:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>	<20080513171528.GA12727@redhat.com>
	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
In-Reply-To: <BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

David Moore wrote:
> On May 13, 2008, at 10:15 AM, Jay Fenlason wrote:
>> I hope so.  But you can't, for example, allocate an ISO channel for
>> use by a camera using the free-on-close feature.  The application may
>> crash, leaving the camera happily using the channel after the kernel
>> frees it.  Unless we can tell the kernel how to stop the camera
>> too.
>>
> 
> One option is:  If an app has allocated anything free-on-close and it  
> dies without cleaning up, force a bus reset.  I think(?) that would  
> stop the camera from streaming, and it would definitely clean up any  
> dangling allocations.

The talker does generally not stop streaming by itself.  As per the spec 
(1394-1995 clause 8.4.2.4, not altered by 1394a-2000), the "node who 
owned the resource" is responsible to cause the talker to stop streaming 
when a bus reset happened and the resource was not re-allocated.

How to stop the talker is not in scope of 1394 and, if I have something 
to say in the matter :-), not in scope of the firewire-core API.

> This is the approach that Mac OS takes and it works pretty well.

That's an aspect.  Although it is not clear (to me) whether they want to 
achieve by this hack
   - merely that the resources are deallocated,
   - or also as a bonus that implementations of certain unit
     architectures stop streaming when they encountered a bus reset.

Actually, what does IIDC say?  Does the controlling application have to 
restart the camera after each bus reset?

If not, then we know that this forced bus reset does not serve the 
purpose of stopping iso talkers.

(Generally, bus resets should only happen for very special occasions, 
such as link layer going online or offline, configuration ROM being 
changed, or the bus manager doing his job.  So we should think twice 
before resorting to bus reset.)

>>> 1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a bitmask  
>>> of
>>> acceptable channels instead of just the desired channel number.  The
>>> allocation will then pick any of those acceptable channels.  This  
>>> will
>>> save userspace quite a bit of work.  It might be wise to include a
>>> second unused data field in the struct in case the number of channels
>>> is increased beyond 64 in a future release of the spec.
>> I thought about that, but I worried about confusion between "Allocate
>> one of these channels" vs "allocate all of these channels".  Maybe I
>> should implement both, just so the users will be able to see the
>> difference?
>>
> 
> Yeah, that's not a bad idea.  Although I can't really think of any  
> current application where a device uses more than one channel  
> simultaneously.

Can someone from the audio folks comment whether there is a need to 
request several channels at once, as a single combined resource?

>>> 2.  A clarification:  What happens if an app allocates some bandwidth
>>> "free-on-close" and some other bandwidth "keep-allocated" --  If the
>>> app then frees a portion of the bandwidth, which is freed first, the
>>> "free-on-close" bandwidth or the "keep-allocated" bandwidth?
>> Hurm.  Looking at the code, it looks at the flags passed to the free
>> request, and only frees bandwidth for which the appropriate flag is
>> set.  I should document this carefully, because there's nothing to
>> prevent an application from accidentally freeing more bandwidth than
>> it allocated, most obviously by allocating the bandwidth
>> free-on-close, then manually freeing it without that flag.
>>
> 
> Well, it should definitely be allowed to free more bandwidth than  
> you've allocated, since the app may be cleaning up after another  
> device or previous app.

Hmm...  Do we need an API for this?  Can't this be done unassisted by a 
plain lowlevel lock transaction to the IRM's Bandwidth_Available register?

Freeing bandwidth which the requester hadn't allocated is certainly a 
privileged operation and hence could be required to be performed on the 
IRM's fw_cdev.

(There is also a well-known quick and dirty way to free other client's 
leftover resources:  Bus reset...)
-- 
Stefan Richter
-=====-==--- -=-= -==-=
http://arcgraph.de/sr/



