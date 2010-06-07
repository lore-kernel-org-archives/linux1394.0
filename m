Message-ID: <4C0D670E.1050308@s5r6.in-berlin.de>
Date: Mon, 07 Jun 2010 23:39:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: low latency abilities of the firewire drivers;
	where to use GFP_NOIO allocations?
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
	<4C0CD418.10505@ladisch.de>
In-Reply-To: <4C0CD418.10505@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>>  b) audit all of the GFP_KERNEL allocations in core-cdev.c and beneath
>>     it for whether they may occur in latency sensitive paths that should
>>     rather use GFP_NOIO.  Perhaps take also file->f_flags & O_NONBLOCK
>>     into account in decisions between GFP_KERNEL and GFP_NOIO.
>>
>> I may be on a wrong track though with the O_NONBLOCK flack;  perhaps it
>> is semantically wrong to use O_NONBLOCK as "fail allocations if they
>> would require swap activity".
> 
> O_NONBLOCK is already used for a completely different kind of blocking,
> where userspace wants to wait until the device is ready for something.
> Is would be perfectly legitimate to use O_NONBLOCK and at the same time
> to want to have low latencies for streaming-related ioctls.

OK, it's not the appropriate interface then.

>> Here is a complete list of explicit GFP_KERNEL allocations [...]
> 
> Latencies matter only during streaming.  None of the listed allocations
> happen during streaming (i.e., in FW_CDEV_IOC_QUEUE_ISO).

If a userspace process has an iso handler thread and an async
communications thread (possibly using different fd instances for them,
to avoid iso events and transaction closure events coming serially), and
 one of the threads is blocked in the kernel, the other thread will
sstill be run if it runable, won't it?  (I'm ignorant of these userspace
thread scheduling things.)

> (The resource allocation ioctls have real-time constraints after a bus
> reset, but one second is a large enough limit that GFP_KERNEL-induced
> waits should not matter; and if there are waits that come near a second,
> userspace will have bigger problems.)
> 
>>  1. do we need GFP_NOIO as an option in allocation-like paths,
>>     including open() and mmap()?
> 
> No, these aren't latency sensitive.

Good.

>>  2. Do we need GFP_NOIO as an option, or even always on, in the "send
>>     request" and maybe "deallocate iso resource" ioctls?
> 
> "Send request" is for asynchronous requests which do not have any
> latency guarantees.

The ioctls are nonblocking ones though; when they finish the request was
sumitted to the DMA program but may not even have hit the wire yet.  But
sure, whether anybody would need to perform them in a path that is
guaranteed to not block due to paging is another question.

> IMNSHO the only thing worth optimizing for would be FW_CDEV_IOC_QUEUE_ISO
> in a currently running stream.  The low-level driver doesn't do any
> memory allocations if the number of DMA descriptors doesn't increase.
> One might think about caching a bunch of iso_interrupt_event structures,
> but I doubt those are a problem.

Unless somebody is going to encounter scenarios in which these atomic
iso_interrupt_event allocations fail, there isn't need to become active
there.
-- 
Stefan Richter
-=====-==-=- -==- --===
http://arcgraph.de/sr/



