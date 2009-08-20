Message-ID: <4A8D478F.7040901@s5r6.in-berlin.de>
Date: Thu, 20 Aug 2009 14:54:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
	<F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
	<5CF44B4C-CDAA-4DF3-B96F-931998D9D290@mhlabs.com>
In-Reply-To: <5CF44B4C-CDAA-4DF3-B96F-931998D9D290@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> On Aug 17, 2009, at 3:40 PM, Stefan Richter wrote:
>> If the client doesn't wake up and read() each event immediately, I'd
>> think that the "is being shut down" condition could become true with
>> unread events still in the queue.  Events on the multi purpose ioctl_fd
>> and at the isochronous I/O fd would still be interesting then.
> 
> Well, at least as the fw-cdev is currently implemented, as soon as you 
> receive the EPOLLHUP flag, the fd is effectively stale:
> 
> static long fw_device_op_ioctl(struct file *file,
>                    unsignedint cmd, unsignedlong arg)
> {
>     struct client *client = file->private_data;
> 
>     if (fw_device_is_shutdown(client->device))
>         return -ENODEV;
[...]
> So, once you get the EPOLLHUP, you can no longer fetch events from the 
> device, even if there are additional events in the queue (as it is 
> currently implemented)

No, the events are read(), not ioctl()'d.

(Events = incoming responses or requests, bus reset events, isochronous 
receive or transmit events and the likes.  The ioctls start operations 
which will cause subsequent creation of 0..n events, enqueued for the 
userspace client to read.)

>> Besides, shouldn't the kernel continue to accept and process ioctl()s to
>> device files of vanished nodes if the ioctl()s aren't directly
>> peer-to-peer I/O related?  (Or rather, everything which is not tied to a
>> bus generation, notably isochronous I/O.)  We need to take care though
>> that we don't break assumptions in higher-level firewire-cdev clients
>> like libdc1394...
> 
> Probably; but that does not appear to be the way that the kernel is 
> handling it now.

Sure, this would be a kernel change rather than a libraw1394 change.

> Maybe the way to do this would be to have a device for each bus that is 
> permissive but only supports the isoch ioctls so that it won't be pulled 
> out from under a client if the topology changes.
[...]
>> So, maybe we /could/ help libraw1394 a little bit with new device 
>> files which represent a bus (not a local node or any node).  But which 
>> kinds of operations would be supported by such files?  How would a 
>> typical Linux distribution implement an access policy for these 
>> files?  (I'd like to stay away from this if possible.)
> 
> Well, the thing is that there a global resources for the bus (isoch, 
> broadcast, cycletime, etc.). If you give access to a client via any 
> node, they have access to these global resources. So, basically, if the 
> policy allows a client to access any node, it should have access to the 
> global resources.

Right.  To implement this, firewire-core would have to maintain a new 
struct device instance per card which contains an attribute with the 
concatenation of all specifier/ version tuples of all units on the bus, 
updated as units come and go.  I.e. more of the stuff of this kind here: 
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=0210b66dd88a2a1e451901b00378a2068b6ccb35

Its userland counterpart could remain unchanged: 
http://git.kernel.org/?p=linux/hotplug/udev.git;a=commitdiff;h=f0fb82d821a9b1c078d98fb283f20ee359d756ab

firewire-core though would have to treat these device instances 
specially in its card children iterators, sysfs attribute accessors, and 
cdev interface.  All possible --- but if libraw1394 can be tweaked to 
work sufficiently well with the existing device files, I'd very much 
prefer that over any kernel changes.
-- 
Stefan Richter
-=====-==--= =--- =-=--
http://arcgraph.de/sr/



