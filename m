Message-ID: <4C0CD418.10505@ladisch.de>
Date: Mon, 07 Jun 2010 13:12:24 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: low latency abilities of the firewire drivers;
	where to use GFP_NOIO allocations?
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> conversations on ffado-user and #ffado reminded me that we still need to
> 
>  a) migrate isochronous I/O away from tasklets,

Can we measure the delay?

Quick partial fix: use high-priority tasklets (tasklet_hi_schedule).
However, the -rt kernels regularly break them because almost nobody uses
them.  (This is why the ALSA MIDI code switched back to normal tasklets.)

>  b) audit all of the GFP_KERNEL allocations in core-cdev.c and beneath
>     it for whether they may occur in latency sensitive paths that should
>     rather use GFP_NOIO.  Perhaps take also file->f_flags & O_NONBLOCK
>     into account in decisions between GFP_KERNEL and GFP_NOIO.
> 
> I may be on a wrong track though with the O_NONBLOCK flack;  perhaps it
> is semantically wrong to use O_NONBLOCK as "fail allocations if they
> would require swap activity".

O_NONBLOCK is already used for a completely different kind of blocking,
where userspace wants to wait until the device is ready for something.
Is would be perfectly legitimate to use O_NONBLOCK and at the same time
to want to have low latencies for streaming-related ioctls.

> Here is a complete list of explicit GFP_KERNEL allocations [...]

Latencies matter only during streaming.  None of the listed allocations
happen during streaming (i.e., in FW_CDEV_IOC_QUEUE_ISO).

(The resource allocation ioctls have real-time constraints after a bus
reset, but one second is a large enough limit that GFP_KERNEL-induced
waits should not matter; and if there are waits that come near a second,
userspace will have bigger problems.)

>  1. do we need GFP_NOIO as an option in allocation-like paths,
>     including open() and mmap()?

No, these aren't latency sensitive.

>  2. Do we need GFP_NOIO as an option, or even always on, in the "send
>     request" and maybe "deallocate iso resource" ioctls?

"Send request" is for asynchronous requests which do not have any
latency guarantees.

IMNSHO the only thing worth optimizing for would be FW_CDEV_IOC_QUEUE_ISO
in a currently running stream.  The low-level driver doesn't do any
memory allocations if the number of DMA descriptors doesn't increase.
One might think about caching a bunch of iso_interrupt_event structures,
but I doubt those are a problem.


Regards,
Clemens



