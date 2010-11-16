Message-ID: <4CE23763.3010106@ladisch.de>
Date: Tue, 16 Nov 2010 08:48:51 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFC] firewire: ohci: rewrite AR
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>	
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>	
	<1289537394.15161.20.camel@maxim-laptop>	
	<4CDCEA10.8000608@s5r6.in-berlin.de>	
	<1289626497.30591.19.camel@maxim-laptop>	
	<4CDE5B6A.7090609@s5r6.in-berlin.de>	
	<1289655590.3030.10.camel@maxim-laptop>
	<4CE0F745.7020706@ladisch.de>
	<1289874342.16486.14.camel@maxim-laptop>
In-Reply-To: <1289874342.16486.14.camel@maxim-laptop>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> On Mon, 2010-11-15 at 10:03 +0100, Clemens Ladisch wrote:
> > Anyway, the current status of my AR rewrite is below.  The idea is to
> > move the descriptors out of the buffer pages so that we have enough
> > space to reassemble the entire 4KB payload.
> 
> To be honest, I almost did that too, but I somehow assumed that packet
> can be > 4K, and only its payload is 4K (that is maximum packet size is
> 4K + 16.

My patch reassembles _only_ the payload; the header and trailer are read
directly from the buffer.

> > > Since a buffer is slightly larger that payload (firewire header + driver
> > > header), it might in rare case be split in 3 parts.
> > 
> > My patch doesn't handle this case, so I'll have to rewrite it.
> 
> Why? Since a packet alway fits in 4K, it always will be split in 2
> halves maximum.

The payload will fit on one page, but if, e.g., the payload happens to
be exactly aligned with a page, the header will be in the previous page
and the trailer in the next page.  The payload reassembly is not the
problem, header and trailer are.

> > I intend to just map the pages linearly
> > into the kernel's address space.  If the first pages are then mapped
> > _again_ after the last pages, the driver never has to copy the payload
> > around.
> 
> I didn't really understood what you said here.
> I assume you want one big linear buffer of say 64K,

Yes, it appears linearly in the kernel's address space:

  struct page *pages[5 + 2];
  for (i in 0..4)
    pages[i] = alloc_page(...);
  pages[5+0] = pages[0];
  pages[5+1] = pages[1];
  void *linear_buffer = vm_map_ram(pages, ...);

> and so you will need to handle splits only between start and end.

With the duplicate mappings at the end, a packet whose header
starts somewhere inside pages[4] will be contiguous in the part
of linear_buffer that was mapped from pages[4..6].

> > NOT-signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> 
> Why so?

Because this patch doesn't handle the case where a packet is split over
three buffers.

> Speaking as one that thought about that code for some time, I especially
> find the abstraction of access to first and second part using
> 'split_pointer' function very clever and nice.

This function would need to be extended to handle a third part.

However, what this function actually does is mapping a linear address
(its first parameter) to a physical address, and this happens to be
exactly the thing that the CPU's MMU already can do, so why bother.


Regards,
Clemens



