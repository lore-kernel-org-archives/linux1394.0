Date: Mon, 26 Jul 2010 17:06:28 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: multichannel isochronous reception
In-Reply-To: <tkrat.eacf53701807c008@s5r6.in-berlin.de>
Message-ID: <tkrat.bf87856caae845a6@s5r6.in-berlin.de>
References: <4C4C1FE5.6060107@s5r6.in-berlin.de> <4C4D4433.3000604@ladisch.de>
	<tkrat.eacf53701807c008@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
>  /**
> + * struct fw_cdev_event_iso_interrupt_mc - An iso buffer chunk was completed
> + * @closure:	See &fw_cdev_event_common;
> + *		set by %FW_CDEV_CREATE_ISO_CONTEXT ioctl
> + * @type:	%FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL
> + * @tail:	Tail offset relative to the start of the mmap()'ed buffer
> + *
> + * This event is sent in multichannel contexts (context type
> + * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) when the controller has completed
> + * an &fw_cdev_iso_packet buffer chunk whose %FW_CDEV_ISO_INTERRUPT bit was set.
> + * If chunks without interrupt bit were queued before it, then those chunks have
> + * been completed too.  @tail is an offset right behind the interrupting chunk.
> + *
> + * The buffer is continuously filled with the following data, per packet:
> + *  - the 1394 iso packet header as described at &fw_cdev_event_iso_interrupt,
> + *    but in little endian byte order,
> + *  - packet payload (as many bytes as specified in the data_length field of
> + *    the 1394 iso packet header) in big endian byte order,
> + *  - 0...3 padding bytes as needed to align the following trailer quadlet,
> + *  - trailer quadlet, containing the reception timestamp as described at
> + *    &fw_cdev_event_iso_interrupt, but in little endian byte order.
> + *
> + * Hence the per-packet size is data_length (rounded up to a multiple of 4) + 8.
> + * When processing the data, stop before a packet that would cross the @tail
> + * offset.
> + *
> + * A packet near the end of a buffer chunk will typically spill over into the
> + * next queued buffer chunk.  It is the responsibility of the client to check
> + * for this condition, assemble a broken-up packet from its parts, and not to
> + * re-queue any buffer chunks in which as yet unread packet parts reside.
> + */
> +struct fw_cdev_event_iso_interrupt_mc {
> +	__u64 closure;
> +	__u32 type;
> +	__u32 tail;
> +};

Instead of a tail offset, it could also be a tail pointer.  But then it
would have to be __u64 and would require an __u32 padding member between
@type and @tail for 32/64 bit compatibility.

The difference in byte order of the iso header and timestamp compared to
the existing fw_cdev_event_iso_interrupt is awkward.  But that way we
avoid having to access the DMA buffer contents in the core driver or
ohci driver, with associated bookkeeping.
-- 
Stefan Richter
-=====-==-=- -=== ==-=-
http://arcgraph.de/sr/




