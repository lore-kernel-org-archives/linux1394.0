Message-ID: <4C4D4433.3000604@ladisch.de>
Date: Mon, 26 Jul 2010 10:15:47 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: multichannel isochronous reception
References: <4C4C1FE5.6060107@s5r6.in-berlin.de>
In-Reply-To: <4C4C1FE5.6060107@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> So, in packet-per-buffer mode (as currently used for the usual
> single-channel isochronous reception), header_length / header_size
> directly tells the client how many packets were received at that moment
> and thus how far to advance in the mmap()ed buffer.  In contrast, in
> multichannel = buffer-fill mode as proposed, fw_cdev_event_iso_interrupt
> merely tells the client that /something/ was received and that it shall
> look at the buffer contents for details.
> 
> How does the client know what data in the buffer is valid and what is
> old data or partially DMA'ed data of a currently received packet?

The descriptor's resCount must be converted to a pointer or buffer
offset and passed to the client.

> The other thing which I wonder about is how to handle the wrapping of a
> packet at the end of the mmap()ed buffer.

The buffer-fill mode in the API exposes the hardware interface, so I'd
prefer to follow the hardware design in this aspect, too.

> Now, we could require <linux/firewire-cdev.h> based clients to handle
> packet wrapping at the buffer boundary by themselves.
> [...]
> On the other hand, we could implement such a copying also in
> firewire-ohci or in firewire-core.  However, then there is the question
> again how the client driver knows how to advance its ring buffer
> pointer.

Clients wouldn't be able to predict where a packet ends up in the
buffer, so the driver would have to return a pointer to each packet.

In buffer-fill mode, the client does not submit packets but buffers,
so the iso interrupt event should do the same and just report the
current buffer position.  In other words, packets aren't really part
of the buffer-fill API.


Regards,
Clemens



