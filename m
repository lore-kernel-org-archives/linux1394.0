Message-ID: <3DB613D4.8020900@maasdigital.com>
From: Dan Maas <dmaas@maasdigital.com>
MIME-Version: 1.0
Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 20:13:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: nw@softwarekombinat.de

> But perhaps I can find some hooks to use your module "from the inside", 
> or I try to find a way to somehow provide a v4l2 device from userspace...
> As V4L2 uses some kind of ringbuffer, too, it might be possible to let 
> the raw-iso buffer be in fact the v4l2 buffer.  I'll know after I looked 
> at the code...

OK... If it's not too late to change the v4l2 interface, I'd highly 
recommend allowing user-space drivers.

I'm not sure it would be a good idea to use the rawiso ringbuffer 
directly as the v4l2 ringbuffer. When DV is received you have to strip 
out isochronous headers and empty packets, and when transmitting DV you 
must packetize the data correctly. It would be best if these operations 
were hidden from high-level programs; they should use a simple 
frame-based interface like dv1394.

Back when I wrote dv1394 I didn't have much experience with ISO 
transmission so I thought it was necessary to handle all of the DV 
protocol handling in kernel space. Now I have a much better 
understanding of the process, and I am certain that protocol handling 
belongs in user space. The savings in code complexity alone are 
tremendous. dv1394 is 3000+ lines of quite complicated kernel code. The 
new rawiso infrastructure is far more general, and the implementation is 
much simpler. The user-space utilities for DV protocol handling amount 
to less than 500 lines of simple code.

Also, as some list members have been pointing out recently, dv1394 is 
not quite up to the 1394 spec for ISO operations. To be fully compliant, 
we have to handle ISO bandwidth allocation and add some stuff to the 
ConfigROM. I'd much rather accomplish these things in user-space than 
pollute the kernel with them.

> If there's something I can help you with - I currently have the time to 
> do so...

The most important thing is to make sure that we can implement the 
rawiso API on PCILynx cards. I've already written the low-level 
implementation for ohci1394.c (lines 980-1650). I don't have specs or 
hardware for PCILynx, so my concern is that there might be some problem 
with the API that prevents it from being implemented on those cards. I 
don't want that to happen... But, I'm not terribly worried - my upcoming 
changes to the user-space API should allow a lot of flexibility for 
future changes in the underlying implementation.

The rest of the remaining work on rawiso is just cosmetic. I'll try to 
have it done by the end of the week. Lots of people could benefit from it.

Regards,
Dan




