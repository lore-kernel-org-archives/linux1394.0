Message-Id: <5CF44B4C-CDAA-4DF3-B96F-931998D9D290@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A89B241.7000004@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
Date: Thu, 20 Aug 2009 04:24:57 -0400
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
	<F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 17, 2009, at 3:40 PM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> Well, I guess that from my perspective, the way things currently  
>> work is a little odd.
>> I think that it is strange that the device file for a device on the  
>> bus changes if the bus topology changes. I understand that the idea  
>> is that the /dev/fw files are appended with the node number, but  
>> that is not really consistent with the higher-level software view  
>> of the bus (IMHO).
>
> Not really.  The %d in /dev/fw%d is an arbitrary number, handed out  
> by firewire-core to a core-internal node representation when a node  
> was discovered ( = its config ROM successfully read).  firewire-core  
> picks the number which is the lowest unused number at this moment.
>
> When the bus topology changes, node representations which stay there  
> (because firewire-core re-discovered the node) keep their %d number,  
> and udev does not remove their device file.

Ah -- I see now; I was a bit confused -- I thought the problem I was  
encountering was due to the device file changing, but rather it was  
due to the presence of the removed device in the epoll list.

Along these lines, you wrote:

> If the client doesn't wake up and read() each event immediately, I'd
> think that the "is being shut down" condition could become true with
> unread events still in the queue.  Events on the multi purpose  
> ioctl_fd
> and at the isochronous I/O fd would still be interesting then.

Well, at least as the fw-cdev is currently implemented, as soon as you  
receive the EPOLLHUP flag, the fd is effectively stale:

static long fw_device_op_ioctl(struct file *file,
			       unsignedint cmd, unsignedlong arg)
{
	struct client *client = file->private_data;

	if (fw_device_is_shutdown(client->device))
		return -ENODEV;

....


( fw_device_is_shutdown() == true is what causes the EPOLLHUP flag to  
be added to the event list).

So, once you get the EPOLLHUP, you can no longer fetch events from the  
device, even if there are additional events in the queue (as it is  
currently implemented)

> BTW, we also need to update libraw1394's handle->iso.filename if that
> file becomes inaccessible due to topology change.

The way that it is set up now, it will be the dev file for the first  
device on the card that is openable by the user of libraw. So it is  
possible to lose the device that was assigned. In my case it won't  
matter.

> Besides, shouldn't the kernel continue to accept and process  
> ioctl()s to
> device files of vanished nodes if the ioctl()s aren't directly
> peer-to-peer I/O related?  (Or rather, everything which is not tied  
> to a
> bus generation, notably isochronous I/O.)  We need to take care though
> that we don't break assumptions in higher-level firewire-cdev clients
> like libdc1394...

Probably; but that does not appear to be the way that the kernel is  
handling it now.

Maybe the way to do this would be to have a device for each bus that  
is permissive but only supports the isoch ioctls so that it won't be  
pulled out from under a client if the topology changes.

>> It seems to me that a better representation would be to have /dev  
>> files for the local nodes of each Host Bus Adapters (that don't go  
>> away unless the HBA goes away -- e.g. something like a cardbus card  
>> or an ExpressCard that has been ejected),
>
> ...that the local node's device file does not go away before the  
> entire bus goes away.

Got it.

>
> The local node's device file may be inaccessible to libraw1394  
> though, due to file access policy.
>
>> and then some sort of consistent dev file for each enumerated node  
>> (maybe something like /dev/fw<guid> and /dev/fw<guid>.<unit>),
>
> Udev helpers can implement any device file naming policy imaginable  
> (or any symlink naming policy).  However, enhanced names by  
> themselves won't help libraw1394 anyway because libraw1394 is too  
> low-level.  Libraw1394 doesn't actually support the notion of a  
> node, it only talks to a bus.
>
> So, maybe we /could/ help libraw1394 a little bit with new device  
> files which represent a bus (not a local node or any node).  But  
> which kinds of operations would be supported by such files?  How  
> would a typical Linux distribution implement an access policy for  
> these files?  (I'd like to stay away from this if possible.)

Well, the thing is that there a global resources for the bus (isoch,  
broadcast, cycletime, etc.). If you give access to a client via any  
node, they have access to these global resources. So, basically, if  
the policy allows a client to access any node, it should have access  
to the global resources.

Again, in my use of FireWire, I don't really care about access  
control, so I'm just musing about this.

B.J. Buchalter
	





