Message-ID: <4DBA6B9F.4090807@ladisch.de>
Date: Fri, 29 Apr 2011 09:41:19 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Looping Isoch Programs?
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
In-Reply-To: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> I am finding that the overhead of adding packets to the running DMA
> program is non-trivial. 
> 
> Here is an oprofile run (note that this is with an interrupt per
> packet):
> 
> samples  %        image name               app name                 symbol name
> 2626      2.6199  vmlinux                  vmlinux                  irq_handler
> 2359      2.3535  vmlinux                  test_mh                  ohci_queue_iso

Does this become better if you reduce the interrupt rate from 8 kHz to
something more sane?  ;-)

> On other platforms, we have used a looping DMA program, so that once
> the DMA has been set up, we no longer need to queue packets at all; we
> just set up a suitably sized ring, and the DMA program executes until
> it is turned off. 

I'm wondering how much processing would be saved; the interrupt handler
still needs to reset the completed descriptor, so that's one modified
cache line either way.  What we do avoid is the syscall overhead and the
need to write (and flush!) the wake bit of the DMA context.

At the moment, the waking is done once for each packet, even if
userspace tries to queue multiple packets at once; I'd estimate that
this might be worth optimizing independently.  I'll look into it ...

> It seems like the cleanest way to add such a thing would be to add
> another ioctl to tell the isoch context to loop from the end to the
> beginning. I suppose there could be a way to use one of the topmost
> bits of the "payload length" field of the control field of
> fw_cdev_iso_packet to set a jump or loop flag (AFAIK, the maximum
> isoch payload is much smaller that 65535 bytes, so there should be one
> or two bits available that could be used for that). 

At S3200, the maximum isoch payload is 32768 bytes.

I already thought about adding some flag (to allow the controller to
skip instead of retry certain non-empty packets), and concluded that
this is not possible without introducing a new fw_cdev_iso_packet2.

> From my examination of the kernel code, ohci currently maintains
> a ring buffer of descriptors, with an active and a free area, and the
> code actively retires descriptors.

It's more a FIFO than a ring buffer, because there is no fixed size of
the descriptor program.  (That free descriptor pages are recycled is
just an optimization.)

> Off the top of my head, it looks like a workable approach might be to
> add a flag to "struct context" to indicate that the DMA is intended to
> loop,

This mode changes the behaviour of the context quite a lot, so I think
it should be a separate context type (like RECEIVE_MULTICHANNEL);
FW_ISO_CONTEXT_TRANSMIT/RECEIVE_LOOP or something like that.

> and then to adjust the behavior of the context_tasklet and
> handle_it_packet and handle_ir_packet_per_buffer to not retire packets,
> but rather reset the transfer_status so of he descriptor so that it
> can be reused.

Agreed; possibly with entirely new handle_* functions.

> 1) Does anyone else see the value in this?

Yes; having a descriptor loop would be useful for most audio drivers,
where the data is in a ring buffer.  (Although this wouldn't work if
a playback stream's sample clock is synchronized to something else.)


Regards,
Clemens



