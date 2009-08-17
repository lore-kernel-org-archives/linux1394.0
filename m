Message-Id: <F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A896409.3090803@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
Date: Mon, 17 Aug 2009 13:52:29 -0400
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 17, 2009, at 10:07 AM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> On Aug 17, 2009, at 3:25 AM, Stefan Richter wrote:
>>> Also, shouldn't we handle all remaining pending events from this
>>> device first before we close it?
>>
>> It looks to me like there can't be any additional pending events once
>> you get a EPOLLHP (but I could be confused).
>
> If the client doesn't wake up and read() each event immediately, I'd
> think that the "is being shut down" condition could become true with
> unread events still in the queue.  Events on the multi purpose  
> ioctl_fd
> and at the isochronous I/O fd would still be interesting then.
>
> BTW, we also need to update libraw1394's handle->iso.filename if that
> file becomes inaccessible due to topology change.
>
> Besides, shouldn't the kernel continue to accept and process  
> ioctl()s to
> device files of vanished nodes if the ioctl()s aren't directly
> peer-to-peer I/O related?  (Or rather, everything which is not tied  
> to a
> bus generation, notably isochronous I/O.)  We need to take care though
> that we don't break assumptions in higher-level firewire-cdev clients
> like libdc1394...

Well, I guess that from my perspective, the way things currently work  
is a little odd.

I think that it is strange that the device file for a device on the  
bus changes if the bus topology changes. I understand that the idea is  
that the /dev/fw files are appended with the node number, but that is  
not really consistent with the higher-level software view of the bus  
(IMHO). It seems to me that a better representation would be to have / 
dev files for the local nodes of each Host Bus Adapters (that don't go  
away unless the HBA goes away -- e.g. something like a cardbus card or  
an ExpressCard that has been ejected), and then some sort of  
consistent dev file for each enumerated node (maybe something like / 
dev/fw<guid> and /dev/fw<guid>.<unit>), with the property that the dev  
files for each node are preserved across topology changes as long as  
the device with the guid has not gone away.

Then libraw (or any other firewire-cdev) client could simply open up  
the local nodes, and perhaps any specific device or unit node they  
wanted, without having to track the lifetime of the dev file across  
events that are basically unrelated to the existance of their device  
or the local node in question.

As it is now, if the the local node is root, simply adding or removing  
a device from the bus invalidates the dev file for the local node --  
which leads to the confusion that you list above.

Thoughts?

B.J. Buchalter
	





