Subject: Re: [Coriander-user] Coriander lockups (SMP?)
From: Damien Douxchamps <douxchamps@tele.ucl.ac.be>
In-Reply-To: <428CCE22.5040002@cam.ac.uk>
References: <428CCE22.5040002@cam.ac.uk>
Message-Id: <1116556758.2411.37.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 19 19:46:30 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: coriander-user@lists.sourceforge.net
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Robert,

On Thu, 2005-05-19 at 18:34 +0100, Robert Harle wrote:
> Hi all,
> 
> We've just started using Coriander within our research lab, and we're 
> seeing a lot of complete lock-ups (total freezing, hard rebooting 
> required!).  This is reproducible on two machines, with a variety of 
> coriander/libdc/etc versions and different distros (FC, SuSe).  Both 
> machines contain dual processors.  It seems to work OK on a single 
> processor system.  I saw the following post from a few months ago:
> 
> http://sourceforge.net/mailarchive/forum.php?thread_id=6061254&forum_id=40596
> 
> But there's no resolution there - were the dual processors determined to 
> be a problem?  The lockups seem quite random (sometimes the camera runs 
> for many minutes, sometimes a few seconds).

<newbie>
IMHO this is more like a problem in the kernel space because AFAIK there
is no dependency on the number of processor in the user space.
</newbie>

However, as stated in the post you mention above, there could also be a
race condition with coriander's threads, although this would probably
also break single proc machines. One way to check it would be to run the
examples in libdc1394, examples which don't have threads in them. If
they work: thread problem; if they don't: kernel problem.

There might also be a dependency on whether you use raw1394 for capture
or video1394 (DMA). It's worth checking those two possibilities too.

> Currently:
> coriander 1.0.1
> libdc1394-1.1.0
> libraw1394-0.10.1-3
> kernel 2.6.10-1.741_FC3smp

These versions should work...

> [although, as I say, other configurations behave the same AFAICT]
> 
> Last few lines of /var/log/messages before crash:
> 
> May 19 17:52:37 firestoker kernel:  [<f8aad027>] ohci_devctl+0x48c/0x4ad 
> [ohci1394]
> May 19 17:52:37 firestoker kernel:  [<f8afff41>] 
> hpsb_unlisten_channel+0x3b/0x3e [ieee1394]
> May 19 17:52:37 firestoker kernel:  [<f8e8fa79>] 
> handle_iso_listen+0x10b/0x153 [raw1394]
> May 19 17:52:37 firestoker kernel:  [<f8e91af6>] 
> state_connected+0xf1/0x1c7 [raw1394]
> May 19 17:52:37 firestoker kernel:  [<f8e91c4d>] raw1394_write+0x81/0x95 
> [raw1394]
> May 19 17:52:37 firestoker kernel:  [<c0151af4>] vfs_write+0xb6/0xe2
> May 19 17:52:37 firestoker kernel:  [<c0151bbe>] sys_write+0x3c/0x62
> May 19 17:52:37 firestoker kernel:  [<c0103c97>] syscall_call+0x7/0xb
> May 19 17:52:38 firestoker kernel: Debug: sleeping function called from 
> invalid context at include/asm/semaphore.h:107
> May 19 17:52:38 firestoker kernel: in_atomic():0, irqs_disabled():1
> May 19 17:52:38 firestoker kernel:  [<c011babd>] __might_sleep+0x7b/0x85
> May 19 17:52:38 firestoker kernel:  [<c0212f68>] dma_pool_destroy+0x13/0x106
> May 19 17:52:38 firestoker kernel:  [<f8aaed76>] 
> free_dma_rcv_ctx+0xdb/0x106 [ohci1394]
> May 19 17:52:38 firestoker kernel:  [<f8aad027>] ohci_devctl+0x48c/0x4ad 
> [ohci1394]
> May 19 17:52:38 firestoker kernel:  [<f8afff41>] 
> hpsb_unlisten_channel+0x3b/0x3e [ieee1394]
> May 19 17:52:38 firestoker kernel:  [<f8e8fa79>] 
> handle_iso_listen+0x10b/0x153 [raw1394]
> May 19 17:52:38 firestoker kernel:  [<f8e91af6>] 
> state_connected+0xf1/0x1c7 [raw1394]
> May 19 17:52:38 firestoker kernel:  [<f8e91c4d>] raw1394_write+0x81/0x95 
> [raw1394]

Sorry, this is beyond my knowledge. I forwarded this to the 1394-devel
lists, hopefully someone will be able to help there...

Damien

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, Nara Institute of Science and Technology
 V_/_  http://chihara.aist-nara.ac.jp/





