Message-ID: <4C4C1FE5.6060107@s5r6.in-berlin.de>
Date: Sun, 25 Jul 2010 13:28:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: multichannel isochronous reception
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Hi,

I was just looking at [RFC PATCH firewire] "Add support for buffer-fill
and multichannel receive ISO modes" [1] from December 2009 again, and
how it could made working for libraw1394 based clients.
[1] http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13637

Two questions.

1.)

As proposed there, a multichannel receive context would have to be
created with fw_cdev_create_iso_context.header_size = 0 and consequently
would emit fw_cdev_event_iso_interrupt events with header_length = 0.
The mmap()ed buffer would contain IEEE 1394 isochronous packet header
and OHCI 1394 isochronous packet trailer, as per OHCI 1.0/1.1 clause
10.6.1.1.

So, in packet-per-buffer mode (as currently used for the usual
single-channel isochronous reception),
fw_cdev_event_iso_interrupt.header_length /
fw_cdev_create_iso_context.header_size directly tells the client how
many packets were received at that moment and thus how far to advance in
the mmap()ed buffer.  In contrast, in multichannel = buffer-fill mode as
proposed, fw_cdev_event_iso_interrupt merely tells the client that
/something/ was received and that it shall look at the buffer contents
for details.

How does the client know what data in the buffer is valid and what is
old data or partially DMA'ed data of a currently received packet?  Am I
missing something?

The same question arises for potential kernelspace drivers, since the
isochronous reception callback is currently defined as
typedef void (*fw_iso_callback_t)(struct fw_iso_context *context,
				  u32 cycle, size_t header_length,
				  void *header, void *data).

2.)

The other thing which I wonder about is how to handle the wrapping of a
packet at the end of the mmap()ed buffer.

As far as I can tell, it works in the ohci1394 + ieee1394 + raw1394 +
libraw1394 stack thus that the client tells libraw1394's
raw1394_iso_{recv,multichannel_recv}_init what the largest packet size
is going to be.  ohci1394 then sets the receive DMA program up thus that
there is a sufficiently large unused gap from the end of the DMA buffer
to the end of the client buffer.  When it detects a packet wrapped at
the DMA buffer boundary, it copies the 2nd part of the packet into that
otherwise unused tail region of the client buffer.

This method works the same for ieee1394 core based isochronous receive
kernel drivers BTW.  That's currently only firedtv which uses
HPSB_ISO_DMA_DEFAULT = buffer-fill.  The other ieee1394 core based
isochronous receiver, eth1394, uses HPSB_ISO_DMA_PACKET_PER_BUFFER in
order to get an IRQ interval of 1 per packet.

Now, we could require <linux/firewire-cdev.h> based clients to handle
packet wrapping at the buffer boundary by themselves.  I think this is
the case with the proposed patch.  This might not be a problem for
making it work with libraw1394; libraw1394's fw-iso.c could perform the
memcopy similar to ohci1394.  Except that it has to copy both parts of
the packet into an extra bounce buffer, not just the 2nd part, but that
shouldn't hurt noticeably.

On the other hand, we could implement such a copying also in
firewire-ohci or in firewire-core.  However, then there is the question
again how the client driver knows how to advance its ring buffer
pointer.  But luckily, above quoted definition of fw_iso_callback_t is
not set in stone;  we have the kernel sources and are allowed to modify
them...  Or we could use a differently defined callback for multichannel
reception.
-- 
Stefan Richter
-=====-==-=- -=== ==--=
http://arcgraph.de/sr/



