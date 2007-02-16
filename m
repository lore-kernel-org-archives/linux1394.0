Message-ID: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
Date: Fri, 16 Feb 2007 17:32:33 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Juju isochronous receive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hello,

Here's comes another patch bomb.  I'm about to send out a series of 17
patches (2890 lines total) implementing isochronous receive in the new
firewire stack.  I had some problems with the dual buffer receive
feature, and it turns out that only OHCI 1.1 and later supports this,
but in the end I'm pretty happy with the result.  All the details are
in the patches, but I figured I'd describe the isochronous interface
as it looks now.

The juju userspace interface is based on a /dev device file per
firewire device.  This includes the device correspoding to the local
node.  We were discussing this a couple of months back and Stefan had
a good analysis of different ways to structure this here:

  http://article.gmane.org/gmane.linux.kernel.firewire.devel/8442

I'll start doing the last few kernel side bits required to port
libraw1394 soon and let's discuss the different approaches when I have
something more tangible there.  Also, keep in mind that the discussion
below describes the raw kernel ioctl interface, which we'll want to
wrap in a library.

For now, to talk to a device, you need to open a device file for the
device you want to talk to.  This file descriptor is useful for doing
asynchronous IO to the device and for transmitting and receiving
isochronous data.  The isochronous interface consists of four ioctls:

  FW_CDEV_IOC_CREATE_ISO_CONTEXT,
  FW_CDEV_IOC_QUEUE_ISO,
  FW_CDEV_IOC_START_ISO,
  FW_CDEV_IOC_STOP_ISO

To get started we need to create an isochronous context.  Contexts are
bound to a channel specified on creation and for reception it's
possible to specify how many header bytes to strip, which tag bits to
match and what sync value to look for in the headers.  Next step is to
optionally mmap the device file.  This isn't required, but if we wan't
zero copy IO we need to do that.  As mentioned earlier, this doesn't
use vmalloc intenally and should be able to use really big buffers.
With the context and the mmapped buffer we can start queueing up
packets.  Both receive and transmit use the same packet descriptor
format:

  struct fw_cdev_iso_packet {
          __u16 payload_length;    /* Length of indirect payload. */
          __u32 interrupt : 1;     /* Generate interrupt on this packet */
          __u32 skip : 1;          /* Set to not send packet at all. */
          __u32 tag : 2;
          __u32 sy : 4;
          __u32 header_length : 8; /* Length of immediate header. */
          __u32 header[0];
  };

The ioctl to queue isochronous packets let's us specify a pointer into
the mmapped buffer where the payload start and we can queue up a array
of these with on ioctl.  For transmission, the packet descriptor maps
directly to a packet.  The payload is taken from the mmapped buffer
with the specified length, and it's possible to specify header
quadlets to prepend to the payload after the packet descriptor.
Setting the interrupt bit generates a readable event on the fd when
this packet is sent, skip will cause the controller to not send
anything in this cycle and tag and sy are just copied to the
isochronous header.

Reception is a little more tricky.  For some streaming protocols it's
not possible to reliably predict how many bytes will be in the next
packet.  For this reason, the packet descriptor doesn't map directly
to a isochronous packet in this case.  Instead, the payload_length
field specifies how much buffer space this descriptor should receive.
The payload_length field specifies how much payload data we expect to
receive for that amount of payload data, and it should always be a bit
higher than what we expect to allow for empty packages or similar.  In
the receive case, the skip bit indicates that the DMA engine should
wait for a packet that has the sy field set to the configured value.
When a descriptor with the interrupt bit set has been filled, a user
space even is readable on the fd, which carries the headers that was
stripped.

For both receive and transmission, the IO has to be started explictly.
 When the application has queued up enough incoming or outgoing
packets, the
FW_CDEV_IOC_START_ISO ioctl is used to start the DMA engine.

All in all it's pretty flexible and efficient.  Applications control
how much they want to pre-buffer and how often and when they want
interrupts.  Data is DMA'ed directly into or out from the mmapped
buffer without the CPU touching the data.  For reception, we can strip
off a user define number of quadlets allowing applications to assemble
IIDC and DV frames and audio stream in memory without CPU
intervention.

And yes, I do believe the implmentation works with packet sizes larger
than 4k.  The DMA code splits the DMA programs over multiple pages
when necessary, and generally doesn't assume that the payload is page
aligned or fits in a page.  I haven't actually tested that yet, but
there is nothing in the design that limits this.

I've implemented a libdc1394 backend for this interface, but I'm still
just getting garbage, so I think I got something wrong there.  I do
believe it's a userspace problem though, since I've been testing the
receive functionality as I've implemented it.  I'll send out an update
once I get this working.

I'm attaching two examples, recv-iso and send-iso, which are somewhat
hacky examples of using the ioctl interface.

Ok, brace yourselves, here come the patches.
Kristian



