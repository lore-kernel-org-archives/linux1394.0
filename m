Message-ID: <59ad55d30702090830r25561867i5403f5cc44a2f85b@mail.gmail.com>
Date: Fri, 9 Feb 2007 11:30:56 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH update] ieee1394: video1394: DMA fix
In-Reply-To: <45C8FBCE.3010404@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
	<1170573008.26464.11.camel@PISCES.MIT.EDU>
	<45C5A5C2.3000703@s5r6.in-berlin.de>
	<1170606585.26464.24.camel@PISCES.MIT.EDU>
	<tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>
	<1170724466.4212.6.camel@PISCES.MIT.EDU>
	<45C8FBCE.3010404@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, David Moore <dcm@mit.edu>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

On 2/6/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > Perhaps Kristian's new stack already does that.
>
> His drivers don't have an own DMA housekeeping library in the first
> place. Of course he is still adding features but his approach is to keep
> things lean.

I just finished up the DMA code for ISO transfer and receive.  There
is a couple of helper functions for dealing with DMA and mapping
memory, but it's small stuff.  At the core of the iso code is struct
fw_iso_buffer:

  struct fw_iso_buffer {
          enum dma_data_direction direction;
          struct page **pages;
          int page_count;
  };

This is basically just an array of pages, mapped for DMA in the
direction indicated.  Inside the kernel, when you queue up iso
packets, the packets can specify that part or all of the payload comes
from an fw_iso_buffer.  When queueing a packet you pass an iso buffer
and an offset into this buffer where the payload starts, and the
packet struct specifies the payload length.

The pages are allocated using alloc_page() which doesn't set up a
kernel side virtual mapping for the page, se we're not exhausting the
kernel virtual memory space with these buffers.  What you can do,
though, is map the buffer into contiguous process virtual memory,
which is what the mmap implementation for the cdev interface does now.
 This interface lets you mmap the cdev device file, which gives user
space a view into the iso buffer.  For transmission, the user space
application can then load data into this area and queue up iso
packages to send it out.  For reception, the application queues up
packages that describe where in this buffer the received data should
be placed.  The application receive callbacks when the DMA finshes
processing the packets that user space indicated should generate an
interrupt.

As for DMA syncing, I expect to only sync the pages that I actually
need to touch.  For example, in the callback to handle receive
packets, I sync the area that hold new data just before notifying user
space.

Let me just test this stuff a little more and then I'll send out a few patches.

cheers,
Kristian



