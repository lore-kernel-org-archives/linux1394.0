Subject: Re: [PATCH RFC] firewire: ohci: rewrite AR
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CDE5B6A.7090609@s5r6.in-berlin.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>
	<1289537394.15161.20.camel@maxim-laptop>
	<4CDCEA10.8000608@s5r6.in-berlin.de>
	<1289626497.30591.19.camel@maxim-laptop>
	<4CDE5B6A.7090609@s5r6.in-berlin.de>
Date: Sat, 13 Nov 2010 15:39:50 +0200
Message-ID: <1289655590.3030.10.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2010-11-13 at 10:33 +0100, Stefan Richter wrote:
> Maxim Levitsky wrote:
> > Since I was so worried  about having yet another issue of 'device dies
> > under the load' (I had this with my wireless card, and only by a chance
> > one very smart guy discovered that it was due to PCIE ASPM...) Today, I
> > just bit the bullet and rewrote the AR code.
> > 
> > Problem disappeared!
> > 
> > firewire-net also doesn't show any errors.
> 
> Well, that's good news of course.  I have not read your code yet, only had a
> quick glance at the diff.  Some preliminary thoughts below.
> 
> > I don't mind at all to see your version merged instead, nether do I
> > think that mine version is very good. But it works.
> > It isn't tested with packets > PAGE_SIZE too.
> 
> 1394-2008 has two maximum size specifications for primary asynchronous
> packets:  The link layer spec, table 6-4 (excerpt):
> 
> 	-------------------------------------------------------------
> 	 Data rate	Max. payload (bytes)	Comment
> 	-------------------------------------------------------------
> 	   S100		   512			Alpha or Beta mode
> 	   S200		  1024
> 	   S400		  2048
> 	-------------------------------------------------------------
> 	   S800		  4096			Beta Mode only (see
> 	  S1600		  8192			Table 16-18)
> 	  S3200		 16384
> 	-------------------------------------------------------------
> 
> And the data routing/ arbitration/ control spec, table 16-18 (excerpt):
> 
> 	-------------------------------------------------------------
> 	 Data rate	Max. async. payload size (bytes)
> 	-------------------------------------------------------------
> 	   S100		   512
> 	   S200		  1024
> 	   S400		  2048
> 	-------------------------------------------------------------
> 	   S800		  4096
> 	  S1600		  4096
> 	  S3200		  4096
> 	-------------------------------------------------------------
> 
> The overall block payload packet size is of course 4 header quadlets, header
> CRC quadlet, payload, 0...3 padding bytes for quadlet alignment, payload CRC
> quadlet.  The OHCI-1394 DMA writes this as 4 header quadlets, payload,
> padding, OHCI trailer quadlet.
> 
> Since only Alpha mode and Beta mode exist in current and foreseeable practice,
> we only have to deal with up to 4096 bytes payload (plus headers and trailer).
> If we want to keep our current firewire-core API which hands the payload
> unfragmented to upper layers (which makes sense), we need a 4096 bytes sized
> packet assembly buffer for all packets whose payload crossed DMA buffer
> segment boundaries.
I was too lazy to look at the spec for this one.
I do know that payload increases with speed, but din't know that async
payload is capped to 4K.

Besides, like I said here, I don 't really want this patch merged, I
don't want to hijack the Clemens Ladisch's work, this patch is just a
prof of concept that something is wrong with AR code.
(I suspect it sometimes doesn't add back a page in the end of the buffer
to start. Maybe just using 2 pages streeses the hardware too much, I
test things soon.


> 
> > +#define AR_BUFFER_SIZE (PAGE_SIZE - offsetof(struct ar_buffer, data))
> > +#define AR_MAX_BUFFERS 16
> > +#define AR_ASSEMBLY_BUFFER_LEN (AR_BUFFER_SIZE * (AR_MAX_BUFFERS + 2))
> [...]
> >  static int ar_context_init(struct ar_context *ctx,
> >  			   struct fw_ohci *ohci, u32 regs)
> >  {
> >  	struct ar_buffer ab;
> > +	int i;
> >  
> >  	ctx->regs        = regs;
> >  	ctx->ohci        = ohci;
> >  	ctx->last_buffer = &ab;
> >  	tasklet_init(&ctx->tasklet, ar_context_tasklet, (unsigned long)ctx);
> >  
> > -	ar_context_add_page(ctx);
> > -	ar_context_add_page(ctx);
> > +	ctx->buffer = kzalloc(AR_ASSEMBLY_BUFFER_LEN, GFP_KERNEL);
> > +
> > +	if (!ctx->buffer)
> > +		return -ENOMEM;
> > +
> > +	for (i = 0 ; i < AR_MAX_BUFFERS ; i++)
> > +		ar_context_add_page(ctx);
> > +
> >  	ctx->current_buffer = ab.next;
> > -	ctx->pointer = ctx->current_buffer->data;
> > +	ctx->read_pointer = ctx->current_buffer->data;
> >  
> >  	return 0;
> >  }
> 
> So, I don't entirely concur with AR_ASSEMBLY_BUFFER_LEN. :-)
I agree fully.

> 
> Besides, slab allocations much larger (or jsut larger) than PAGE_SIZE should
> be avoided.  They are more likely to fail than <= PAGE_SIZE sized allocations
> --- of course not after boot when most people run firewire-ohci's pci_probe,
> but later when memory was fragmented after some serious use.
Speaking of this, how about making each buffer 8K?
Since a buffer is slightly larger that payload (firewire header + driver
header), it might in rare case be split in 3 parts.
8K allocations happen quite often in the kernel, and allocating just few
such buffers at module load isn't a big deal. What do you think?


> 
> Furthermore, the number of pages of coherent memory that is allocated for data
> buffer segments (and descriptors) should depend on PAGE_SIZE.  Most
> architectures have 4k PAGE_SIZE, but there are some, including ones that
> support PCI or PCIe and thus OHCI-1394, with e.g. 16k PAGE_SIZE.
Agree with that too.

Best regards,
	Maxim Levitsky




