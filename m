Message-ID: <428F1933.2000106@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Coriander-user] Coriander lockups (SMP?)
References: <428CCE22.5040002@cam.ac.uk> <1116556758.2411.37.camel@spiff>
In-Reply-To: <1116556758.2411.37.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 21 04:21:23 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: coriander-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Damien Douxchamps wrote:
> On Thu, 2005-05-19 at 18:34 +0100, Robert Harle wrote:
>>We've just started using Coriander within our research lab, and we're 
>>seeing a lot of complete lock-ups (total freezing, hard rebooting 
>>required!).  This is reproducible on two machines, with a variety of 
>>coriander/libdc/etc versions and different distros (FC, SuSe).  Both 
>>machines contain dual processors.  It seems to work OK on a single 
>>processor system. [...]
> 
> <newbie>
> IMHO this is more like a problem in the kernel space because AFAIK there
> is no dependency on the number of processor in the user space.
> </newbie>
> 
> However, as stated in the post you mention above, there could also be a
> race condition with coriander's threads, although this would probably
> also break single proc machines. One way to check it would be to run the
> examples in libdc1394, examples which don't have threads in them. If
> they work: thread problem; if they don't: kernel problem.
> 
> There might also be a dependency on whether you use raw1394 for capture
> or video1394 (DMA). It's worth checking those two possibilities too.
[...]

If the system locks hard, then the kernel is at fault.

BTW, a few days ago I saw ohci1394 crashing in its interrupt handler (on
a uni-processor system) when I connected a defective SBP-2 device which
generated a bus reset storm (kernel oops in interrupt context). But this
here is obviously a different problem:

>> kernel 2.6.10-1.741_FC3smp

AFAIU, there happened a few changes to ohci1394's isochronous receive
parts in the mean time. Could the original poster try the driver sources
from linux1394.org? Alas they require kernel 2.6.11.x.

[...]
>>Last few lines of /var/log/messages before crash:
>>
>>May 19 17:52:37 firestoker kernel:  [<f8aad027>] ohci_devctl+0x48c/0x4ad 
>>[ohci1394]
>>May 19 17:52:37 firestoker kernel:  [<f8afff41>] 
>>hpsb_unlisten_channel+0x3b/0x3e [ieee1394]
>>May 19 17:52:37 firestoker kernel:  [<f8e8fa79>] 
>>handle_iso_listen+0x10b/0x153 [raw1394]
>>May 19 17:52:37 firestoker kernel:  [<f8e91af6>] 
>>state_connected+0xf1/0x1c7 [raw1394]
>>May 19 17:52:37 firestoker kernel:  [<f8e91c4d>] raw1394_write+0x81/0x95 
>>[raw1394]
>>May 19 17:52:37 firestoker kernel:  [<c0151af4>] vfs_write+0xb6/0xe2
>>May 19 17:52:37 firestoker kernel:  [<c0151bbe>] sys_write+0x3c/0x62
>>May 19 17:52:37 firestoker kernel:  [<c0103c97>] syscall_call+0x7/0xb
>>May 19 17:52:38 firestoker kernel: Debug: sleeping function called from 
>>invalid context at include/asm/semaphore.h:107
>>May 19 17:52:38 firestoker kernel: in_atomic():0, irqs_disabled():1
>>May 19 17:52:38 firestoker kernel:  [<c011babd>] __might_sleep+0x7b/0x85
>>May 19 17:52:38 firestoker kernel:  [<c0212f68>] dma_pool_destroy+0x13/0x106
>>May 19 17:52:38 firestoker kernel:  [<f8aaed76>] 
>>free_dma_rcv_ctx+0xdb/0x106 [ohci1394]
>>May 19 17:52:38 firestoker kernel:  [<f8aad027>] ohci_devctl+0x48c/0x4ad 
>>[ohci1394]
>>May 19 17:52:38 firestoker kernel:  [<f8afff41>] 
>>hpsb_unlisten_channel+0x3b/0x3e [ieee1394]
>>May 19 17:52:38 firestoker kernel:  [<f8e8fa79>] 
>>handle_iso_listen+0x10b/0x153 [raw1394]
>>May 19 17:52:38 firestoker kernel:  [<f8e91af6>] 
>>state_connected+0xf1/0x1c7 [raw1394]
>>May 19 17:52:38 firestoker kernel:  [<f8e91c4d>] raw1394_write+0x81/0x95 
>>[raw1394]


-- 
Stefan Richter
-=====-=-=-= -=-= =-=-=
http://arcgraph.de/sr/




