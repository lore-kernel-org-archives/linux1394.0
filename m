Message-ID: <3F475E5D.1080802@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: PCILynx implementors - please!
References: <20030716134546.A28206@morpheus>
In-Reply-To: <20030716134546.A28206@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 23 06:51:15 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> Hi all - Is anyone actively working on the PCILynx driver?

It seems that -- unfortunately -- there is no active maintainer. 
Officially it is still Andreas, but it seems he is not active anymore.

> I ask
> because I am working on an update of the rawiso DMA mechanisms, based
> on the patch by Alex Neundorf. I prefer not to use this patch in its
> original form since its interface is very OHCI-specific. But, I am
> still planning to add the concept of packet-based vs. buffer-based ISO
> reception. What I need to know is, does the PCILynx support anything
> remotely like this?

AFAIK: no. I had a look into the pcilynx specification just now and it 
clearly states that each PCL is used to transfer one 1394 data packet.

> There is no rawiso implementation for PCILynx
> right now,

I hope that I will sometime have time to start an implementation. But at 
the moment I have no time.

> By "packet-based" mode I mean an interrupt is triggered once every N
> packets received. Whereas in "buffer-based" mode an interrupt is
> triggered once every N bytes of data are received. (where N is chosen
> by the user)
> 
> I suppose at worst the PCILynx could only work in packet-based mode,
> but hopefully it has some way to support buffer-based reception.

If I interpreted the specification correctly, it seems that this is not 
possible.

Manfred




