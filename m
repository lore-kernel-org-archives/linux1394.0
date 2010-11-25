Subject: Re: [PATCH v2] firewire: ohci: AR rewrite
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CECBDCA.4000208@ladisch.de>
References: <4CE4E5AD.6060100@ladisch.de>
	<1290396143.24787.1.camel@maxim-laptop>	<4CEA73BF.6060400@ladisch.de>
	<1290485181.6743.12.camel@MAIN> <4CEB96D1.6010102@ladisch.de>
	<4CECBDCA.4000208@ladisch.de>
Date: Thu, 25 Nov 2010 11:17:36 +0200
Message-ID: <1290676656.4130.14.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Wed, 2010-11-24 at 08:24 +0100, Clemens Ladisch wrote:
> Move the AR DMA descriptors out of the buffer pages, and map the buffer
> pages linearly into the kernel's address space.  This allows the driver
> to ignore any page boundaries in the DMA data and thus to avoid any
> copying around of packet payloads.
> 
> This fixes the bug where S800 packets that are so big (> 4080 bytes)
> that they can be split over three pages were not handled correctly.
> 
> Due to the changed algorithm, we can now use arbitrarily many buffer
> pages, which improves performance because the controller can more easily
> unload its DMA FIFO.
> 
> Furthermore, using streaming DMA mappings should improve perfomance on
> architectures where coherent DMA mappings are not cacheable.  Even on
> other architectures, the caching behaviour should be improved slightly
> because the CPU no longer writes to the buffer pages.
> 
> v2: Detect the last filled buffer page by searching the descriptor's
>     residual count value fields in order (like in the old code), instead
>     of going backwards through the transfer status fields; it looks as
>     if some controllers do not set the latter correctly.
This patch is *much* better, no crashes during stress test now.

However there are still few issues:

* According to OHCI spec 8.4.2, it explicitly prohibits the 3 buffer
split for AR request receive.
Maybe use 8K buffers after all?

* Code hits the same BUG_ON on resume from ram on my TI.
It happens because as I already explained, on context start it ignores
the res_count and uses req_count instead.
It is more or less correct according to the spec, because it says (from
8.4.2) that

"Software must initialize resCount to the value of reqCount. Upon the
first packet arrival into a buffer, the Host Controller
must write the appropriate residual count, based on (resCount -
(packetHeaderLen + dataLength + statusquadlet)). Note
that neither the header CRC nor data CRC quadlets are inserted into the
buffer."

On resume from ram the res_count is most likely be smaller that
req_count, and in addition to that the read pointer points to it.
As soon as packet is received, we find ourself in condition that read
pointer is advanced father that hardware write pointer.

My ricoh on the other hand does read res_count, thus it doesn't hit that
problem.


* The 16K buffer isn't enough.
I get the RCODE_BUSY error on the sending node as soon as the receiving
node is put under some load, in addition to 100% load that netcat
produces.

Even scrolling in terminal is enough.
Bumping the buffer size to 64K (as was in my patch) fixes this issue.

Other than that code looks just fine.
Thanks for your work.

Best regards,
	Maxim Levitsky



> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/Kconfig |    2
>  drivers/firewire/ohci.c  |  376 ++++++++++++++++++++++++---------------
>  2 files changed, 241 insertions(+), 137 deletions(-)
> 
> --- a/drivers/firewire/Kconfig
> +++ b/drivers/firewire/Kconfig
> @@ -19,7 +19,7 @@ config FIREWIRE
>  
>  config FIREWIRE_OHCI
>  	tristate "OHCI-1394 controllers"
> -	depends on PCI && FIREWIRE
> +	depends on PCI && FIREWIRE && MMU
>  	help
>  	  Enable this driver if you have a FireWire controller based
>  	  on the OHCI specification.  For all practical purposes, this
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -80,17 +80,25 @@ struct descriptor {
>  #define COMMAND_PTR(regs)	((regs) + 12)
>  #define CONTEXT_MATCH(regs)	((regs) + 16)
>  
> -struct ar_buffer {
> -	struct descriptor descriptor;
> -	struct ar_buffer *next;
> -	__le32 data[0];
> -};
> +/*
> + * Some controllers (e.g. TI XIO2200A) sometimes drop some posted write
> + * packets unless the overall buffer size is larger than 16 KB.
> + * Also, we need at least two pages for proper list management.
> + */
> +#define AR_BUFFERS		(DIV_ROUND_UP(16*1024, PAGE_SIZE) + 1)
> +
> +#define MAX_ASYNC_PAYLOAD	4096
> +#define MAX_AR_PACKET_SIZE	(16 + MAX_ASYNC_PAYLOAD + 4)
> +#define AR_WRAPAROUND_PAGES	DIV_ROUND_UP(MAX_AR_PACKET_SIZE, PAGE_SIZE)
>  
>  struct ar_context {
>  	struct fw_ohci *ohci;
> -	struct ar_buffer *current_buffer;
> -	struct ar_buffer *last_buffer;
> +	struct page *pages[AR_BUFFERS];
> +	void *buffer;
> +	struct descriptor *descriptors;
> +	dma_addr_t descriptors_bus;
>  	void *pointer;
> +	unsigned int last_buffer_index;
>  	u32 regs;
>  	struct tasklet_struct tasklet;
>  };
> @@ -577,59 +585,137 @@ static int ohci_update_phy_reg(struct fw
>  	return ret;
>  }
>  
> -static void ar_context_link_page(struct ar_context *ctx,
> -				 struct ar_buffer *ab, dma_addr_t ab_bus)
> +static inline dma_addr_t ar_buffer_bus(struct ar_context *ctx, unsigned int i)
>  {
> -	size_t offset;
> +	return page_private(ctx->pages[i]);
> +}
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
> +static void ar_context_link_page(struct ar_context *ctx, unsigned int index)
> +{
> +	struct descriptor *d;
> +
> +	d = &ctx->descriptors[index];
> +	d->branch_address  &= cpu_to_le32(~0xf);
> +	d->res_count       =  cpu_to_le16(PAGE_SIZE);
> +	d->transfer_status =  0;
>  
>  	wmb(); /* finish init of new descriptors before branch_address update */
> -	ctx->last_buffer->descriptor.branch_address = cpu_to_le32(ab_bus | 1);
> -	ctx->last_buffer->next = ab;
> -	ctx->last_buffer = ab;
> +	d = &ctx->descriptors[ctx->last_buffer_index];
> +	d->branch_address  |= cpu_to_le32(1);
> +
> +	ctx->last_buffer_index = index;
>  
>  	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
>  	flush_writes(ctx->ohci);
>  }
>  
> -static int ar_context_add_page(struct ar_context *ctx)
> +static void ar_context_release(struct ar_context *ctx)
>  {
> -	struct device *dev = ctx->ohci->card.device;
> -	struct ar_buffer *ab;
> -	dma_addr_t uninitialized_var(ab_bus);
> +	unsigned int i;
>  
> -	ab = dma_alloc_coherent(dev, PAGE_SIZE, &ab_bus, GFP_ATOMIC);
> -	if (ab == NULL)
> -		return -ENOMEM;
> +	if (ctx->descriptors)
> +		dma_free_coherent(ctx->ohci->card.device,
> +				  AR_BUFFERS * sizeof(struct descriptor),
> +				  ctx->descriptors, ctx->descriptors_bus);
> +
> +	if (ctx->buffer)
> +		vm_unmap_ram(ctx->buffer, AR_BUFFERS + AR_WRAPAROUND_PAGES);
> +
> +	for (i = 0; i < AR_BUFFERS; i++)
> +		if (ctx->pages[i]) {
> +			dma_unmap_page(ctx->ohci->card.device,
> +				       ar_buffer_bus(ctx, i),
> +				       PAGE_SIZE, DMA_FROM_DEVICE);
> +			__free_page(ctx->pages[i]);
> +		}
> +}
>  
> -	ar_context_link_page(ctx, ab, ab_bus);
> +static inline unsigned int ar_next_buffer_index(unsigned int index)
> +{
> +	return index < AR_BUFFERS - 1 ? index + 1 : 0;
> +}
>  
> -	return 0;
> +static inline unsigned int ar_prev_buffer_index(unsigned int index)
> +{
> +	return index > 0 ? index - 1 : AR_BUFFERS - 1;
>  }
>  
> -static void ar_context_release(struct ar_context *ctx)
> +static inline unsigned int ar_first_buffer_index(struct ar_context *ctx)
>  {
> -	struct ar_buffer *ab, *ab_next;
> -	size_t offset;
> -	dma_addr_t ab_bus;
> -
> -	for (ab = ctx->current_buffer; ab; ab = ab_next) {
> -		ab_next = ab->next;
> -		offset = offsetof(struct ar_buffer, data);
> -		ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
> -		dma_free_coherent(ctx->ohci->card.device, PAGE_SIZE,
> -				  ab, ab_bus);
> +	return ar_next_buffer_index(ctx->last_buffer_index);
> +}
> +
> +/*
> + * We search for the buffer that contains the last AR packet DMA data written
> + * by the controller.
> + */
> +static unsigned int ar_search_last_active_buffer(struct ar_context *ctx,
> +						 unsigned int *buffer_offset)
> +{
> +	unsigned int i, next_i, last = ctx->last_buffer_index;
> +	__le16 res_count, next_res_count;
> +
> +	i = ar_first_buffer_index(ctx);
> +	res_count = ACCESS_ONCE(ctx->descriptors[i].res_count);
> +
> +	/* A buffer that is not yet completely filled must be the last one. */
> +	while (i != last && res_count == 0) {
> +
> +		/* Peek at the next descriptor. */
> +		next_i = ar_next_buffer_index(i);
> +		rmb(); /* read descriptors in order */
> +		next_res_count = ACCESS_ONCE(
> +				ctx->descriptors[next_i].res_count);
> +		/*
> +		 * If the next descriptor is still empty, we must stop at this
> +		 * descriptor.
> +		 */
> +		if (next_res_count == cpu_to_le16(PAGE_SIZE)) {
> +			/*
> +			 * The exception is when the DMA data for one packet is
> +			 * split over three buffers; in this case, the middle
> +			 * buffer's descriptor might be never updated by the
> +			 * controller and look still empty, and we have to peek
> +			 * at the third one.
> +			 */
> +			if (MAX_AR_PACKET_SIZE > PAGE_SIZE && i != last) {
> +				next_i = ar_next_buffer_index(next_i);
> +				rmb();
> +				next_res_count = ACCESS_ONCE(
> +					ctx->descriptors[next_i].res_count);
> +				if (next_res_count != cpu_to_le16(PAGE_SIZE))
> +					goto next_buffer_is_active;
> +			}
> +
> +			break;
> +		}
> +
> +next_buffer_is_active:
> +		i = next_i;
> +		res_count = next_res_count;
>  	}
> +
> +	*buffer_offset = PAGE_SIZE - le16_to_cpu(res_count);
> +	return i;
> +}
> +
> +static void ar_sync_buffers_for_cpu(struct ar_context *ctx,
> +				    unsigned int end_buffer_index,
> +				    unsigned int end_buffer_offset)
> +{
> +	unsigned int i;
> +
> +	i = ar_first_buffer_index(ctx);
> +	while (i != end_buffer_index) {
> +		dma_sync_single_for_cpu(ctx->ohci->card.device,
> +					ar_buffer_bus(ctx, i),
> +					PAGE_SIZE, DMA_FROM_DEVICE);
> +		i = ar_next_buffer_index(i);
> +	}
> +	if (end_buffer_offset > 0)
> +		dma_sync_single_for_cpu(ctx->ohci->card.device,
> +					ar_buffer_bus(ctx, i),
> +					end_buffer_offset, DMA_FROM_DEVICE);
>  }
>  
>  #if defined(CONFIG_PPC_PMAC) && defined(CONFIG_PPC32)
> @@ -734,121 +820,133 @@ static __le32 *handle_ar_packet(struct a
>  	return buffer + length + 1;
>  }
>  
> +static void *handle_ar_packets(struct ar_context *ctx, void *p, void *end)
> +{
> +	while (p < end)
> +		p = handle_ar_packet(ctx, p);
> +
> +	return p;
> +}
> +
> +static void ar_recycle_buffers(struct ar_context *ctx, unsigned int end_buffer)
> +{
> +	unsigned int i;
> +
> +	i = ar_first_buffer_index(ctx);
> +	while (i != end_buffer) {
> +		dma_sync_single_for_device(ctx->ohci->card.device,
> +					   ar_buffer_bus(ctx, i),
> +					   PAGE_SIZE, DMA_FROM_DEVICE);
> +		ar_context_link_page(ctx, i);
> +		i = ar_next_buffer_index(i);
> +	}
> +}
> +
>  static void ar_context_tasklet(unsigned long data)
>  {
>  	struct ar_context *ctx = (struct ar_context *)data;
> -	struct ar_buffer *ab;
> -	struct descriptor *d;
> -	void *buffer, *end;
> -	__le16 res_count;
> +	unsigned int end_buffer_index, end_buffer_offset;
> +	void *p, *end;
>  
> -	ab = ctx->current_buffer;
> -	d = &ab->descriptor;
> +	end_buffer_index = ar_search_last_active_buffer(ctx,
> +							&end_buffer_offset);
>  
> -	res_count = ACCESS_ONCE(d->res_count);
> -	if (res_count == 0) {
> -		size_t size, size2, rest, pktsize, size3, offset;
> -		dma_addr_t start_bus;
> -		void *start;
> +	ar_sync_buffers_for_cpu(ctx, end_buffer_index, end_buffer_offset);
>  
> +	rmb(); /* XXX read res_count before the DMA data */
> +	p = ctx->pointer;
> +	end = ctx->buffer + end_buffer_index * PAGE_SIZE + end_buffer_offset;
> +
> +	if (end_buffer_index < ar_first_buffer_index(ctx)) {
>  		/*
> -		 * This descriptor is finished and we may have a
> -		 * packet split across this and the next buffer. We
> -		 * reuse the page for reassembling the split packet.
> +		 * The filled part of the overall buffer wraps around; handle
> +		 * all packets up to the buffer end here.  If the last packet
> +		 * wraps around, its tail will be visible after the buffer end
> +		 * because the buffer start pages are mapped there again.
>  		 */
> +		void *buffer_end = ctx->buffer + AR_BUFFERS * PAGE_SIZE;
> +		p = handle_ar_packets(ctx, p, buffer_end);
> +		/* adjust p to point back into the actual buffer */
> +		p -= AR_BUFFERS * PAGE_SIZE;
> +	}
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
> -		}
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
> +	BUG_ON(p > end);
> +	p = handle_ar_packets(ctx, p, end);
>  
> -			ar_context_link_page(ctx, start, start_bus);
> -		} else {
> -			ctx->pointer = start + PAGE_SIZE;
> -		}
> -	} else {
> -		buffer = ctx->pointer;
> -		ctx->pointer = end =
> -			(void *) ab + PAGE_SIZE - le16_to_cpu(res_count);
> +	ctx->pointer = p;
>  
> -		while (buffer < end)
> -			buffer = handle_ar_packet(ctx, buffer);
> -	}
> +	ar_recycle_buffers(ctx, end_buffer_index);
>  }
>  
>  static int ar_context_init(struct ar_context *ctx,
>  			   struct fw_ohci *ohci, u32 regs)
>  {
> -	struct ar_buffer ab;
> +	unsigned int i;
> +	dma_addr_t dma_addr;
> +	struct page *pages[AR_BUFFERS + AR_WRAPAROUND_PAGES];
> +	struct descriptor *d;
>  
>  	ctx->regs        = regs;
>  	ctx->ohci        = ohci;
> -	ctx->last_buffer = &ab;
>  	tasklet_init(&ctx->tasklet, ar_context_tasklet, (unsigned long)ctx);
>  
> -	ar_context_add_page(ctx);
> -	ar_context_add_page(ctx);
> -	ctx->current_buffer = ab.next;
> -	ctx->pointer = ctx->current_buffer->data;
> +	for (i = 0; i < AR_BUFFERS; i++) {
> +		ctx->pages[i] = alloc_page(GFP_KERNEL | GFP_DMA32);
> +		if (!ctx->pages[i])
> +			goto out_of_memory;
> +		dma_addr = dma_map_page(ohci->card.device, ctx->pages[i],
> +					0, PAGE_SIZE, DMA_FROM_DEVICE);
> +		if (dma_mapping_error(ohci->card.device, dma_addr)) {
> +			__free_page(ctx->pages[i]);
> +			ctx->pages[i] = NULL;
> +			goto out_of_memory;
> +		}
> +		set_page_private(ctx->pages[i], dma_addr);
> +	}
> +
> +	for (i = 0; i < AR_BUFFERS; i++)
> +		pages[i]              = ctx->pages[i];
> +	for (i = 0; i < AR_WRAPAROUND_PAGES; i++)
> +		pages[AR_BUFFERS + i] = ctx->pages[i];
> +	ctx->buffer = vm_map_ram(pages, AR_BUFFERS + AR_WRAPAROUND_PAGES,
> +				 -1, PAGE_KERNEL_RO);
> +	if (!ctx->buffer)
> +		goto out_of_memory;
> +
> +	ctx->descriptors =
> +		dma_alloc_coherent(ohci->card.device,
> +				   AR_BUFFERS * sizeof(struct descriptor),
> +				   &ctx->descriptors_bus,
> +				   GFP_KERNEL);
> +	if (!ctx->descriptors)
> +		goto out_of_memory;
> +
> +	for (i = 0; i < AR_BUFFERS; i++) {
> +		d = &ctx->descriptors[i];
> +		d->req_count      = cpu_to_le16(PAGE_SIZE);
> +		d->control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
> +						DESCRIPTOR_STATUS |
> +						DESCRIPTOR_BRANCH_ALWAYS);
> +		d->data_address   = cpu_to_le32(ar_buffer_bus(ctx, i));
> +		d->branch_address = cpu_to_le32(ctx->descriptors_bus +
> +			ar_next_buffer_index(i) * sizeof(struct descriptor));
> +
> +		ar_context_link_page(ctx, i);
> +	}
> +
> +	ctx->pointer = ctx->buffer;
>  
>  	return 0;
> +
> +out_of_memory:
> +	ar_context_release(ctx);
> +
> +	return -ENOMEM;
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
> +	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ctx->descriptors_bus | 1);
>  	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN);
>  	flush_writes(ctx->ohci);
>  }
> @@ -2936,11 +3034,15 @@ static int __devinit pci_probe(struct pc
>  	if (param_quirks)
>  		ohci->quirks = param_quirks;
>  
> -	ar_context_init(&ohci->ar_request_ctx, ohci,
> -			OHCI1394_AsReqRcvContextControlSet);
> -
> -	ar_context_init(&ohci->ar_response_ctx, ohci,
> -			OHCI1394_AsRspRcvContextControlSet);
> +	err = ar_context_init(&ohci->ar_request_ctx, ohci,
> +			      OHCI1394_AsReqRcvContextControlSet);
> +	if (err < 0)
> +		goto fail_iounmap;
> +
> +	err = ar_context_init(&ohci->ar_response_ctx, ohci,
> +			      OHCI1394_AsRspRcvContextControlSet);
> +	if (err < 0)
> +		goto fail_arreq_ctx;
>  
>  	context_init(&ohci->at_request_ctx, ohci,
>  		     OHCI1394_AsReqTrContextControlSet, handle_at_packet);
> @@ -3005,7 +3107,9 @@ static int __devinit pci_probe(struct pc
>  	context_release(&ohci->at_response_ctx);
>  	context_release(&ohci->at_request_ctx);
>  	ar_context_release(&ohci->ar_response_ctx);
> + fail_arreq_ctx:
>  	ar_context_release(&ohci->ar_request_ctx);
> + fail_iounmap:
>  	pci_iounmap(dev, ohci->registers);
>   fail_iomem:
>  	pci_release_region(dev, 0);





