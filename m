Subject: Packet-per-buffer support
From: David Moore <dcm@MIT.EDU>
Date: Tue, 15 Jul 2008 22:41:43 -0700
Message-Id: <1216186903.5831.18.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The current support in Juju for isochronous receive packet-per-buffer
mode is still a little weak.

Right now, packet-per-buffer is used as a fallback when dual-buffer is
not available on OHCI 1.0 cards.  The original intent was that from a
user-space perspective, this fallback would be automatic and
indistinguishable from dual-buffer mode.

That goal was only partially achieved -- there is one missing piece:
Dual-buffer will automatically concatenate received packets that vary in
length into a continuous stream, where packet-per-buffer will keep them
spaced out at fixed intervals in the receive buffer.  Obviously, certain
applications benefit from the continuous stream and that was the whole
purpose of implementing dual-buffer support in the first place.  So to
finish the OHCI 1.0 fallback support, we need to emulate this packet
concatenation in software.  The question is, when should this buffer
concatenation happen?

There are two reasonable choices that I can think of:

- In the context_tasklet where the DMA descriptors are processed after
an interrupt occurs.

- In the ioctl() call when userspace reads back the result of the
interrupt and gets a copy of the headers, etc.

The concatenation is essentially a series of memcopies that walk through
the packet payloads.  In the best case (all packets are equal size and
fill the buffers), it does no work.  In the worst case (packets of
varying size), it has to memcpy every byte in the payload before
presenting it to the user.  Are both of the above locations acceptable
to do that much CPU usage?


Second issue:  It would be nice to allow userspace to enable
packet-per-buffer mode explicitly, even on a OHCI-1.1 card, when
userspace _does not want_ the automatic packet concatenation.

I think the easiest way to achieve this is to add a third "type" to
struct fw_cdev_create_iso_context:

FW_CDEV_ISO_CONTEXT_TRANSMIT
FW_CDEV_ISO_CONTEXT_RECEIVE
FW_CDEV_ISO_CONTEXT_RECEIVE_PACKET_PER_BUFFER

Does that seem like a reasonable solution?

-David




