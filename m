Subject: Re: [PATCH RFC] firewire: ohci: rewrite AR
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CE0F745.7020706@ladisch.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>
	<1289537394.15161.20.camel@maxim-laptop>
	<4CDCEA10.8000608@s5r6.in-berlin.de>
	<1289626497.30591.19.camel@maxim-laptop>
	<4CDE5B6A.7090609@s5r6.in-berlin.de>
	<1289655590.3030.10.camel@maxim-laptop> <4CE0F745.7020706@ladisch.de>
Date: Tue, 16 Nov 2010 04:25:42 +0200
Message-ID: <1289874342.16486.14.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2010-11-15 at 10:03 +0100, Clemens Ladisch wrote:
> Maxim Levitsky wrote:
> > Maybe just using 2 pages streeses the hardware too much,
> 
> Indeed it does; at least the XIO2200A has a bug where it corrupts the
> DMA data when its AR FIFO is filled with lots of big packets and the
> remaining buffers are too small.  This doesn't happen very often, and
> only in an artificial stress test, and AFAICS only when using two pages.
On my ricoh, the old AR code hoses it hard, and just by using
firewire-net.
Therefore I think that your AR rewrite should be included current
kernel.


> 
> Anyway, the current status of my AR rewrite is below.  The idea is to
> move the descriptors out of the buffer pages so that we have enough
> space to reassemble the entire 4KB payload.
To be honest, I almost did that too, but I somehow assumed that packet
can be > 4K, and only its payload is 4K (that is maximum packet size is
4K + 16.
I am sure you know the spec much better, and therefore my assumption is
wrong, which means that using 4K pages + separate descriptors is very
right thing to do.


> 
> > Since a buffer is slightly larger that payload (firewire header + driver
> > header), it might in rare case be split in 3 parts.
> 
> My patch doesn't handle this case, so I'll have to rewrite it.
Why? Since a packet alway fits in 4K, it always will be split in 2
halves maximum.


> 
> > 8K allocations happen quite often in the kernel, and allocating just few
> > such buffers at module load isn't a big deal.
> 
> 8KB buffers aren't actually needed: the controller handles 4KB buffers
> easily, and as for the driver, I intend to just map the pages linearly
> into the kernel's address space.  If the first pages are then mapped
> _again_ after the last pages, the driver never has to copy the payload
> around.
I didn't really understood what you said here.
I assume you want one big linear buffer of say 64K, and so you will need
to handle splits only between start and end.


> 
> 
> NOT-signed-off-by: Clemens Ladisch <clemens@ladisch.de>
Why so?
>>>From first look at the patch it looks very nice, and very clean.
Much better that mine, really.
Speaking as one that thought about that code for some time, I especially
find the abstraction of access to first and second part using
'split_pointer' function very clever and nice.
I will add this trick to my cheat list :-)

What you think is still missing?

Best regards,
	Maxim Levitsky

> 
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -80,16 +80,20 @@ struct descriptor {
>  #define COMMAND_PTR(regs)	((regs) + 12)
>  #define CONTEXT_MATCH(regs)	((regs) + 16)
>  
> +#define AR_BUFFERS	(PAGE_SIZE < 16384 ? (24*1024 / PAGE_SIZE) : 2)
> +
>  struct ar_buffer {
>  	struct descriptor descriptor;
> -	struct ar_buffer *next;
> -	__le32 data[0];
> +	void *data;
> +	dma_addr_t data_bus;
>  };
>  
>  struct ar_context {
>  	struct fw_ohci *ohci;
> -	struct ar_buffer *current_buffer;
> -	struct ar_buffer *last_buffer;
> +	struct ar_buffer *buffers;
> +	dma_addr_t buffers_bus;
> +	unsigned int current_buffer_index;
> +	unsigned int last_buffer_index;
>  	void *pointer;
>  	u32 regs;
>  	struct tasklet_struct tasklet;
> @@ -239,6 +243,7 @@ static inline struct fw_ohci *fw_ohci(st
>  #define SELF_ID_BUF_SIZE		0x800
>  #define OHCI_TCODE_PHY_PACKET		0x0e
>  #define OHCI_VERSION_1_1		0x010010
> +#define MAX_S800_PAYLOAD		0x1000
>  
>  static char ohci_driver_name[] = KBUILD_MODNAME;
>  
> @@ -573,58 +578,40 @@ static int ohci_update_phy_reg(struct fw
>  	return ret;
>  }
>  
> -static void ar_context_link_page(struct ar_context *ctx,
> -				 struct ar_buffer *ab, dma_addr_t ab_bus)
> +static void ar_context_link_page(struct ar_context *ctx, unsigned int index)
>  {
> -	size_t offset;
> +	struct descriptor *descriptor;
>  
> -	ab->next = NULL;
> -	memset(&ab->descriptor, 0, sizeof(ab->descriptor));
> -	ab->descriptor.control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
> -						    DESCRIPTOR_STATUS |
> -						    DESCRIPTOR_BRANCH_ALWAYS);
> -	offset = offsetof(struct ar_buffer, data);
> -	ab->descriptor.req_count      = cpu_to_le16(PAGE_SIZE - offset);
> -	ab->descriptor.data_address   = cpu_to_le32(ab_bus + offset);
> -	ab->descriptor.res_count      = cpu_to_le16(PAGE_SIZE - offset);
> -	ab->descriptor.branch_address = 0;
> +	descriptor = &ctx->buffers[index].descriptor;
> +	descriptor->branch_address  &= cpu_to_le32(~0xf);
> +	descriptor->res_count       = cpu_to_le16(PAGE_SIZE);
> +	descriptor->transfer_status = 0;
>  
>  	wmb(); /* finish init of new descriptors before branch_address update */
> -	ctx->last_buffer->descriptor.branch_address = cpu_to_le32(ab_bus | 1);
> -	ctx->last_buffer->next = ab;
> -	ctx->last_buffer = ab;
> +	descriptor = &ctx->buffers[ctx->last_buffer_index].descriptor;
> +	descriptor->branch_address  |= cpu_to_le32(1);
> +
> +	ctx->last_buffer_index = index;
>  
>  	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
>  	flush_writes(ctx->ohci);
>  }
>  
> -static int ar_context_add_page(struct ar_context *ctx)
> -{
> -	struct device *dev = ctx->ohci->card.device;
> -	struct ar_buffer *ab;
> -	dma_addr_t uninitialized_var(ab_bus);
> -
> -	ab = dma_alloc_coherent(dev, PAGE_SIZE, &ab_bus, GFP_ATOMIC);
> -	if (ab == NULL)
> -		return -ENOMEM;
> -
> -	ar_context_link_page(ctx, ab, ab_bus);
> -
> -	return 0;
> -}
> -
>  static void ar_context_release(struct ar_context *ctx)
>  {
> -	struct ar_buffer *ab, *ab_next;
> -	size_t offset;
> -	dma_addr_t ab_bus;
> +	unsigned int i;
>  
> -	for (ab = ctx->current_buffer; ab; ab = ab_next) {
> -		ab_next = ab->next;
> -		offset = offsetof(struct ar_buffer, data);
> -		ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
> -		dma_free_coherent(ctx->ohci->card.device, PAGE_SIZE,
> -				  ab, ab_bus);
> +	if (ctx->buffers) {
> +		for (i = 0; i < AR_BUFFERS; i++) {
> +			if (ctx->buffers[i].data)
> +				dma_free_coherent(ctx->ohci->card.device,
> +						  PAGE_SIZE,
> +						  ctx->buffers[i].data,
> +						  ctx->buffers[i].data_bus);
> +		}
> +		dma_free_coherent(ctx->ohci->card.device,
> +				  AR_BUFFERS * sizeof(struct ar_buffer),
> +				  ctx->buffers, ctx->buffers_bus);
>  	}
>  }
>  
> @@ -635,59 +622,139 @@ static void ar_context_release(struct ar
>  #define cond_le32_to_cpu(v) le32_to_cpu(v)
>  #endif
>  
> -static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
> +/*
> + * When @p points into a split packet (the portion that would be stored after
> + * @end is actually stored at @split), returns a pointer to the actual position.
> + */
> +static inline void *split_pointer(void *p, void *end, void *split)
>  {
> -	struct fw_ohci *ohci = ctx->ohci;
> -	struct fw_packet p;
> -	u32 status, length, tcode;
> -	int evt;
> +	return p < end ? p : split + (p - end);
> +}
>  
> -	p.header[0] = cond_le32_to_cpu(buffer[0]);
> -	p.header[1] = cond_le32_to_cpu(buffer[1]);
> -	p.header[2] = cond_le32_to_cpu(buffer[2]);
> +static u32 cond_le32_quadlet(void *p, void *end, void *split)
> +{
> +	return cond_le32_to_cpu(*(__le32 *)split_pointer(p, end, split));
> +}
>  
> -	tcode = (p.header[0] >> 4) & 0x0f;
> +static bool is_valid_ar_tcode(unsigned int tcode)
> +{
>  	switch (tcode) {
>  	case TCODE_WRITE_QUADLET_REQUEST:
> +	case TCODE_WRITE_BLOCK_REQUEST:
> +	case TCODE_WRITE_RESPONSE:
> +	case TCODE_READ_QUADLET_REQUEST:
> +	case TCODE_READ_BLOCK_REQUEST:
>  	case TCODE_READ_QUADLET_RESPONSE:
> -		p.header[3] = (__force __u32) buffer[3];
> -		p.header_length = 16;
> -		p.payload_length = 0;
> -		break;
> +	case TCODE_READ_BLOCK_RESPONSE:
> +	case TCODE_LOCK_REQUEST:
> +	case TCODE_LOCK_RESPONSE:
> +	case OHCI_TCODE_PHY_PACKET:
> +		return true;
>  
> -	case TCODE_READ_BLOCK_REQUEST :
> -		p.header[3] = cond_le32_to_cpu(buffer[3]);
> -		p.header_length = 16;
> -		p.payload_length = 0;
> -		break;
> +	default:
> +		return false;
> +	}
> +}
>  
> +static unsigned int ar_packet_header_quadlets(unsigned int tcode)
> +{
> +	switch (tcode) {
> +	case TCODE_WRITE_QUADLET_REQUEST:
>  	case TCODE_WRITE_BLOCK_REQUEST:
> +	case TCODE_READ_BLOCK_REQUEST:
> +	case TCODE_READ_QUADLET_RESPONSE:
>  	case TCODE_READ_BLOCK_RESPONSE:
>  	case TCODE_LOCK_REQUEST:
>  	case TCODE_LOCK_RESPONSE:
> -		p.header[3] = cond_le32_to_cpu(buffer[3]);
> -		p.header_length = 16;
> -		p.payload_length = p.header[3] >> 16;
> -		break;
> +		return 4;
>  
>  	case TCODE_WRITE_RESPONSE:
>  	case TCODE_READ_QUADLET_REQUEST:
>  	case OHCI_TCODE_PHY_PACKET:
> -		p.header_length = 12;
> -		p.payload_length = 0;
> -		break;
> +	default:
> +		return 3;
> +	}
> +}
> +
> +static bool ar_packet_has_payload(unsigned int tcode)
> +{
> +	switch (tcode) {
> +	case TCODE_WRITE_BLOCK_REQUEST:
> +	case TCODE_READ_BLOCK_RESPONSE:
> +	case TCODE_LOCK_REQUEST:
> +	case TCODE_LOCK_RESPONSE:
> +		return true;
>  
>  	default:
> -		/* FIXME: Stop context, discard everything, and restart? */
> -		p.header_length = 0;
> +		return false;
> +	}
> +}
> +
> +static void ar_context_abort(struct ar_context *ctx, const char *msg)
> +{
> +	reg_write(ctx->ohci, CONTROL_CLEAR(ctx->regs), CONTEXT_RUN);
> +	flush_writes(ctx->ohci);
> +	fw_error("AR: %s; context has been stopped\n", msg);
> +	/* FIXME: restart? */
> +}
> +
> +static void *handle_ar_packet(struct ar_context *ctx, void *ptr,
> +			      void *end, void *next_data)
> +{
> +	struct fw_ohci *ohci = ctx->ohci;
> +	unsigned int tcode, split_size, status, evt;
> +	void *payload_end, *moved_packet;
> +	struct fw_packet p;
> +
> +	p.header[0] = cond_le32_quadlet(ptr, end, next_data);
> +	tcode = (p.header[0] >> 4) & 0xf;
> +	if (!is_valid_ar_tcode(tcode)) {
> +		ar_context_abort(ctx, "invalid tcode\n");
> +		return NULL;
> +	}
> +	p.header_length = 4 * ar_packet_header_quadlets(tcode);
> +
> +	p.header[1] = cond_le32_quadlet(ptr + 4, end, next_data);
> +	p.header[2] = cond_le32_quadlet(ptr + 8, end, next_data);
> +
> +	if (p.header_length == 16) {
> +		if (tcode == TCODE_WRITE_QUADLET_REQUEST ||
> +		    tcode == TCODE_READ_QUADLET_RESPONSE)
> +			p.header[3] =
> +				*(u32 *)split_pointer(ptr + 12, end, next_data);
> +		else
> +			p.header[3] =
> +				cond_le32_quadlet(ptr + 12, end, next_data);
> +	}
> +
> +	if (ar_packet_has_payload(tcode)) {
> +		p.payload_length = p.header[3] >> 16;
> +		if (p.payload_length > MAX_S800_PAYLOAD) {
> +			ar_context_abort(ctx, "invalid payload length\n");
> +			return NULL;
> +		}
> +	} else {
>  		p.payload_length = 0;
>  	}
>  
> -	p.payload = (void *) buffer + p.header_length;
> +	p.payload = ptr + p.header_length;
> +	payload_end = p.payload + ALIGN(p.payload_length, 4);
> +	if (payload_end <= end) {
> +		/* payload is entirely in this buffer */
> +	} else if (p.payload >= end) {
> +		/* payload is entirely in the next buffer */
> +		p.payload = split_pointer(p.payload, end, next_data);
> +	} else {
> +		/* reuse this buffer to reassemble the split payload */
> +		moved_packet = end - (payload_end - p.payload);
> +		split_size = p.payload - moved_packet;
> +		memmove(moved_packet, p.payload, end - p.payload);
> +		memcpy(end - split_size, next_data, split_size);
> +		p.payload = moved_packet;
> +	}
>  
>  	/* FIXME: What to do about evt_* errors? */
> -	length = (p.header_length + p.payload_length + 3) / 4;
> -	status = cond_le32_to_cpu(buffer[length]);
> +	status = cond_le32_quadlet(payload_end, end, next_data);
>  	evt    = (status >> 16) & 0x1f;
>  
>  	p.ack        = evt - 16;
> @@ -727,124 +794,108 @@ static __le32 *handle_ar_packet(struct a
>  		fw_core_handle_response(&ohci->card, &p);
>  	}
>  
> -	return buffer + length + 1;
> +	return payload_end + 4;
>  }
>  
>  static void ar_context_tasklet(unsigned long data)
>  {
>  	struct ar_context *ctx = (struct ar_context *)data;
> -	struct ar_buffer *ab;
> -	struct descriptor *d;
> -	void *buffer, *end;
> -	__le16 res_count;
> -
> -	ab = ctx->current_buffer;
> -	d = &ab->descriptor;
> -
> -	res_count = ACCESS_ONCE(d->res_count);
> -	if (res_count == 0) {
> -		size_t size, size2, rest, pktsize, size3, offset;
> -		dma_addr_t start_bus;
> -		void *start;
> -
> -		/*
> -		 * This descriptor is finished and we may have a
> -		 * packet split across this and the next buffer. We
> -		 * reuse the page for reassembling the split packet.
> -		 */
> +	struct ar_buffer *ab, *ab_next;
> +	unsigned int buffer_index, res_count, next_buffer_index;
> +	void *p, *end;
>  
> -		offset = offsetof(struct ar_buffer, data);
> -		start = ab;
> -		start_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
> -		buffer = ab->data;
> -
> -		ab = ab->next;
> -		d = &ab->descriptor;
> -		size = start + PAGE_SIZE - ctx->pointer;
> -		/* valid buffer data in the next page */
> -		rest = le16_to_cpu(d->req_count) - le16_to_cpu(d->res_count);
> -		/* what actually fits in this page */
> -		size2 = min(rest, (size_t)PAGE_SIZE - offset - size);
> -		memmove(buffer, ctx->pointer, size);
> -		memcpy(buffer + size, ab->data, size2);
> -
> -		while (size > 0) {
> -			void *next = handle_ar_packet(ctx, buffer);
> -			pktsize = next - buffer;
> -			if (pktsize >= size) {
> -				/*
> -				 * We have handled all the data that was
> -				 * originally in this page, so we can now
> -				 * continue in the next page.
> -				 */
> -				buffer = next;
> -				break;
> -			}
> -			/* move the next packet to the start of the buffer */
> -			memmove(buffer, next, size + size2 - pktsize);
> -			size -= pktsize;
> -			/* fill up this page again */
> -			size3 = min(rest - size2,
> -				    (size_t)PAGE_SIZE - offset - size - size2);
> -			memcpy(buffer + size + size2,
> -			       (void *) ab->data + size2, size3);
> -			size2 += size3;
> +	buffer_index = ctx->current_buffer_index;
> +	ab = &ctx->buffers[buffer_index];
> +	p = ctx->pointer;
> +
> +	for (;;) {
> +		res_count = le16_to_cpu(ACCESS_ONCE(ab->descriptor.res_count));
> +		rmb(); /* read res_count before DMA data */
> +		if (res_count > PAGE_SIZE) {
> +			ar_context_abort(ctx, "corrupted descriptor\n");
> +			p = NULL;
> +			break;
>  		}
> -
> -		if (rest > 0) {
> -			/* handle the packets that are fully in the next page */
> -			buffer = (void *) ab->data +
> -					(buffer - (start + offset + size));
> -			end = (void *) ab->data + rest;
> -
> -			while (buffer < end)
> -				buffer = handle_ar_packet(ctx, buffer);
> -
> -			ctx->current_buffer = ab;
> -			ctx->pointer = end;
> -
> -			ar_context_link_page(ctx, start, start_bus);
> -		} else {
> -			ctx->pointer = start + PAGE_SIZE;
> +		end = ab->data + PAGE_SIZE - res_count;
> +		next_buffer_index = (buffer_index + 1) % AR_BUFFERS;
> +		ab_next = &ctx->buffers[next_buffer_index];
> +
> +		while (p && p < end)
> +			p = handle_ar_packet(ctx, p, end, ab_next->data);
> +
> +		if (p && p > end &&
> +		    (res_count > 0 || buffer_index == ctx->last_buffer_index)) {
> +			ar_context_abort(ctx, "split packet buffer overflow\n");
> +			p = NULL;
> +			break;
>  		}
> -	} else {
> -		buffer = ctx->pointer;
> -		ctx->pointer = end =
> -			(void *) ab + PAGE_SIZE - le16_to_cpu(res_count);
>  
> -		while (buffer < end)
> -			buffer = handle_ar_packet(ctx, buffer);
> +		if (p && res_count == 0 &&
> +		    buffer_index != ctx->last_buffer_index &&
> +		    ACCESS_ONCE(ab_next->descriptor.transfer_status) != 0) {
> +			ar_context_link_page(ctx, buffer_index);
> +
> +			buffer_index = next_buffer_index;
> +			ab = ab_next;
> +			p = ab->data + (p - end);
> +		} else
> +			break;
>  	}
> +
> +	ctx->current_buffer_index = buffer_index;
> +	ctx->pointer = p;
>  }
>  
>  static int ar_context_init(struct ar_context *ctx,
>  			   struct fw_ohci *ohci, u32 regs)
>  {
> -	struct ar_buffer ab;
> +	unsigned int i, next;
> +	struct descriptor *desc;
>  
> -	ctx->regs        = regs;
> -	ctx->ohci        = ohci;
> -	ctx->last_buffer = &ab;
> +	ctx->regs    = regs;
> +	ctx->ohci    = ohci;
>  	tasklet_init(&ctx->tasklet, ar_context_tasklet, (unsigned long)ctx);
>  
> -	ar_context_add_page(ctx);
> -	ar_context_add_page(ctx);
> -	ctx->current_buffer = ab.next;
> -	ctx->pointer = ctx->current_buffer->data;
> +	ctx->buffers = dma_alloc_coherent(ohci->card.device,
> +					  AR_BUFFERS * sizeof(struct ar_buffer),
> +					  &ctx->buffers_bus, GFP_ATOMIC);
> +	if (!ctx->buffers)
> +		return -ENOMEM;
> +
> +	for (i = 0; i < AR_BUFFERS; i++) {
> +		ctx->buffers[i].data =
> +			dma_alloc_coherent(ohci->card.device, PAGE_SIZE,
> +					   &ctx->buffers[i].data_bus,
> +					   GFP_ATOMIC);
> +		if (!ctx->buffers[i].data) {
> +			ar_context_release(ctx);
> +			return -ENOMEM;
> +		}
> +	}
> +
> +	for (i = 0; i < AR_BUFFERS; i++) {
> +		desc = &ctx->buffers[i].descriptor;
> +		next = (i + 1) % AR_BUFFERS;
> +		desc->req_count      = cpu_to_le16(PAGE_SIZE);
> +		desc->control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
> +						   DESCRIPTOR_STATUS |
> +						   DESCRIPTOR_BRANCH_ALWAYS);
> +		desc->data_address   = cpu_to_le32(ctx->buffers[i].data_bus);
> +		desc->branch_address = cpu_to_le32(
> +			ctx->buffers_bus + next * sizeof(struct ar_buffer));
> +
> +		ar_context_link_page(ctx, i);
> +	}
> +
> +	ctx->current_buffer_index = 0;
> +	ctx->pointer = ctx->buffers[0].data;
>  
>  	return 0;
>  }
>  
>  static void ar_context_run(struct ar_context *ctx)
>  {
> -	struct ar_buffer *ab = ctx->current_buffer;
> -	dma_addr_t ab_bus;
> -	size_t offset;
> -
> -	offset = offsetof(struct ar_buffer, data);
> -	ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
> -
> -	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ab_bus | 1);
> +	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ctx->buffers_bus | 1);
>  	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN);
>  	flush_writes(ctx->ohci);
>  }





