Message-ID: <4749825E.6070402@s5r6.in-berlin.de>
Date: Sun, 25 Nov 2007 15:10:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
In-Reply-To: <473B8193.4020503@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
...
> +struct ppb_context {
> +	/* the userspace buffer */
> +	u64 buffer;
> +	/* ofset into userspace buffer to put data, 0 to append */
> +	u32 data_start;
> +};
...
> +static int handle_ir_packet_per_buffer(struct context *context,
> +				       struct descriptor *d,
> +				       struct descriptor *last)
> +{
> +	struct iso_context *ctx =
> +		container_of(context, struct iso_context, context);
> +	struct page **pages = ctx->iso_buffer->pages;
> +	struct device *dev = context->ohci->card.device;
> +	struct ppb_context *ppbc;
> +	void *p;
> +	u32 length, rest, offset;
> +	int i, page, timestamp;
> +
> +	if (d->res_count == d->req_count)
> +		/* This descriptor isn't done yet, stop iteration. */
> +		return 0;
> +
> +	dma_unmap_single(dev, le32_to_cpu(d->data_address),
> +			 le16_to_cpu(d->req_count), DMA_FROM_DEVICE);
> +
> +	ppbc = (struct ppb_context *) (d + 1);
> +	p    = (void *) ppbc->buffer;

This gives the following warning:
drivers/firewire/fw-ohci.c: In function 'handle_ir_packet_per_buffer':
drivers/firewire/fw-ohci.c:1464: warning: cast to pointer from integer
of different size

> +	timestamp = le32_to_cpu(* (__le32 *) p) & 0xffff;

This...

> +	i    = ctx->header_length;
> +
> +	/* Put properly formatted headers where they belong */
> +	*(u32 *) (ctx->header + i) = __swab32(*(u32 *) (p + 4));

...and this is creepy.  Who is supposed to understand what's going on
here?  You are casting back and forth between various kinds of integers
and pointers, and you are byteswapping without having endianess
annotation at the source data types.

What governs the datatypes in struct ppb_context anyway?  Is it
something which is fed directly to the OHCI controller?  Or/and is it
visible in the userspace ABI?

...
>  static int
> +ohci_queue_iso_receive_packet_per_buffer(struct fw_iso_context *base,
> +					 struct fw_iso_packet *packet,
> +					 struct fw_iso_buffer *buffer,
> +					 unsigned long payload)
> +{
> +	struct iso_context *ctx = container_of(base, struct iso_context, base);
> +	struct descriptor *d = NULL;
> +	struct fw_iso_packet *p;
> +	void *tmpbuf;
> +	dma_addr_t d_bus, tmpbuf_bus;
> +	u32 z, length;
> +	int i, packet_count, header_size;
> +
> +	struct context *context = &ctx->context;
> +	struct device *dev = context->ohci->card.device;
> +	struct ppb_context *ppbc;

<nitpicking>No empty line here please.</nitpicking>

...
> +			ppbc->data_start = payload;

Hmm, does this work on 64bit systems?  Also,
ohci_queue_iso_receive_dualbuffer uses this quite differently.
-- 
Stefan Richter
-=====-=-=== =-== ==--=
http://arcgraph.de/sr/



