Message-ID: <4CDE5B6A.7090609@s5r6.in-berlin.de>
Date: Sat, 13 Nov 2010 10:33:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFC] firewire: ohci: rewrite AR
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>	
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>	
	<1289537394.15161.20.camel@maxim-laptop>	
	<4CDCEA10.8000608@s5r6.in-berlin.de>
	<1289626497.30591.19.camel@maxim-laptop>
In-Reply-To: <1289626497.30591.19.camel@maxim-laptop>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> Since I was so worried  about having yet another issue of 'device dies
> under the load' (I had this with my wireless card, and only by a chance
> one very smart guy discovered that it was due to PCIE ASPM...) Today, I
> just bit the bullet and rewrote the AR code.
> 
> Problem disappeared!
> 
> firewire-net also doesn't show any errors.

Well, that's good news of course.  I have not read your code yet, only had a
quick glance at the diff.  Some preliminary thoughts below.

> I don't mind at all to see your version merged instead, nether do I
> think that mine version is very good. But it works.
> It isn't tested with packets > PAGE_SIZE too.

1394-2008 has two maximum size specifications for primary asynchronous
packets:  The link layer spec, table 6-4 (excerpt):

	-------------------------------------------------------------
	 Data rate	Max. payload (bytes)	Comment
	-------------------------------------------------------------
	   S100		   512			Alpha or Beta mode
	   S200		  1024
	   S400		  2048
	-------------------------------------------------------------
	   S800		  4096			Beta Mode only (see
	  S1600		  8192			Table 16-18)
	  S3200		 16384
	-------------------------------------------------------------

And the data routing/ arbitration/ control spec, table 16-18 (excerpt):

	-------------------------------------------------------------
	 Data rate	Max. async. payload size (bytes)
	-------------------------------------------------------------
	   S100		   512
	   S200		  1024
	   S400		  2048
	-------------------------------------------------------------
	   S800		  4096
	  S1600		  4096
	  S3200		  4096
	-------------------------------------------------------------

The overall block payload packet size is of course 4 header quadlets, header
CRC quadlet, payload, 0...3 padding bytes for quadlet alignment, payload CRC
quadlet.  The OHCI-1394 DMA writes this as 4 header quadlets, payload,
padding, OHCI trailer quadlet.

Since only Alpha mode and Beta mode exist in current and foreseeable practice,
we only have to deal with up to 4096 bytes payload (plus headers and trailer).
If we want to keep our current firewire-core API which hands the payload
unfragmented to upper layers (which makes sense), we need a 4096 bytes sized
packet assembly buffer for all packets whose payload crossed DMA buffer
segment boundaries.

> +#define AR_BUFFER_SIZE (PAGE_SIZE - offsetof(struct ar_buffer, data))
> +#define AR_MAX_BUFFERS 16
> +#define AR_ASSEMBLY_BUFFER_LEN (AR_BUFFER_SIZE * (AR_MAX_BUFFERS + 2))
[...]
>  static int ar_context_init(struct ar_context *ctx,
>  			   struct fw_ohci *ohci, u32 regs)
>  {
>  	struct ar_buffer ab;
> +	int i;
>  
>  	ctx->regs        = regs;
>  	ctx->ohci        = ohci;
>  	ctx->last_buffer = &ab;
>  	tasklet_init(&ctx->tasklet, ar_context_tasklet, (unsigned long)ctx);
>  
> -	ar_context_add_page(ctx);
> -	ar_context_add_page(ctx);
> +	ctx->buffer = kzalloc(AR_ASSEMBLY_BUFFER_LEN, GFP_KERNEL);
> +
> +	if (!ctx->buffer)
> +		return -ENOMEM;
> +
> +	for (i = 0 ; i < AR_MAX_BUFFERS ; i++)
> +		ar_context_add_page(ctx);
> +
>  	ctx->current_buffer = ab.next;
> -	ctx->pointer = ctx->current_buffer->data;
> +	ctx->read_pointer = ctx->current_buffer->data;
>  
>  	return 0;
>  }

So, I don't entirely concur with AR_ASSEMBLY_BUFFER_LEN. :-)

Besides, slab allocations much larger (or jsut larger) than PAGE_SIZE should
be avoided.  They are more likely to fail than <= PAGE_SIZE sized allocations
--- of course not after boot when most people run firewire-ohci's pci_probe,
but later when memory was fragmented after some serious use.

Furthermore, the number of pages of coherent memory that is allocated for data
buffer segments (and descriptors) should depend on PAGE_SIZE.  Most
architectures have 4k PAGE_SIZE, but there are some, including ones that
support PCI or PCIe and thus OHCI-1394, with e.g. 16k PAGE_SIZE.
-- 
Stefan Richter
-=====-==-=- =-== -==-=
http://arcgraph.de/sr/



