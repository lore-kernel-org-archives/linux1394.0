Message-ID: <4D764DAE.1030101@ladisch.de>
Date: Tue, 08 Mar 2011 16:39:26 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Kernel Panic when accessing Firewire
References: <75780A35-ECFA-4EEF-AC26-2592667423B6@mhlabs.com>
In-Reply-To: <75780A35-ECFA-4EEF-AC26-2592667423B6@mhlabs.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> I'm trying to bring up a PCIe OHCI card on a TI 816x/389x EVM. This is
> an ARM Cortex A8 board running Linux 2.6.34.

That kernel isn't quite new, but this seems to be common with embedded
devices.  Do you have at least the stable/longterm patches?

Could you try 2.6.37.3?

> The HDD that I have plugged into one of the FW ports is also
> recognized and the the /dev/sda* device nodes are created.
> 
> I have a FAT filesystem on /dev/sda1 and that is automatically mounted
> by the OS at /media/sda1

That mounting does several reads from the partition, so everything seems
to be working for the most part.

> If I do 
> 
> $ ls /media/sda1/

So this is repeatable?

> I get a kernel panic:
> 
> Unhandled fault: Precise External Abort on non-linefetch (0x1008) at 0xca87a080

I'm no ARM expert, but Google tells me that this an error from outside
the MMU, usually when I/O memory is not mapped correctly.

> Backtrace: 
> [<c0200688>] (at_context_transmit+0x0/0x510) from [<c0200bcc>] (ohci_send_request+0x18/0x1c)
>  r9:0000ffc0 r8:00000023 r7:00000000 r6:00000000 r5:00000001
>  r4:c6ad1000
> [<c0200bb4>] (ohci_send_request+0x0/0x1c) from [<c01fecf4>] (fw_send_request+0x284/0x29c)
> ...

This is somewhere inside at_context_queue_packet(), which got inlined
into at_context_transmit().

> This seems like a problem at the PCIe level,

This code accesses both OHCI registers and DMA buffers; the latter may
be cached or not depending on whether this architecture supports
coherent DMA.

So far, I have no clue what happened.  A catch-all explanation would be
that memory got corrupted; in this case you should try the following
patches (which are for some reason not in the longterm 2.6.34.x series):
http://git.kernel.org/linus/85f7ffd5d2b3
http://git.kernel.org/linus/a1f805e5e73a
However, the problem fixed by these patches should, in theory, not
appear when using the SBP2 driver.

The "ls" command is the first access that results in big amounts of data
being transferred, but those buffers are not handled in the at_context_*
functions, so I don't see how there could by a connection.

> Is the linux1394-devel list the right place to be looking at this sort
> of thing, or is there a better place help track down the source of
> this problem?

If other PCI(e) devices work, it's unlikely that the error is not inside
the FireWire subsystem.


Regards,
Clemens



