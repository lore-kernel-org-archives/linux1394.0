Message-ID: <45C8FBCE.3010404@s5r6.in-berlin.de>
Date: Tue, 06 Feb 2007 23:06:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] ieee1394: video1394: DMA fix
References: <20070202183848640.00000003564@rodal>	
	<1170490150.19711.3.camel@PISCES.MIT.EDU>	
	<1170573008.26464.11.camel@PISCES.MIT.EDU>	
	<45C5A5C2.3000703@s5r6.in-berlin.de>	
	<1170606585.26464.24.camel@PISCES.MIT.EDU>	
	<tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>
	<1170724466.4212.6.camel@PISCES.MIT.EDU>
In-Reply-To: <1170724466.4212.6.camel@PISCES.MIT.EDU>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

David Moore wrote:
> On Mon, 2007-02-05 at 18:57 +0100, Stefan Richter wrote:
>> BTW, I noticed a major drawback with dma_region_sync_for_cpu()/
>> _device():  While the actual work done by pci_dma_sync_sg_for_cpu()/
>> _device() is a no-op on several architectures, especially popular 32bit
>> ones, they still call dma_region_find() twice each.
>>
>> So this bugfix for > 3GB RAM adds wasted CPU overhead for machines whose
>> entire RAM is PCI-DMA-able. Any ideas? --- Ideally, the isochronous 1394
>> drivers should be made to work with standard DMA mapping functions
>> instead of ieee1394's dma part.
>>
> 
> Yes, you're right.  I agree that getting rid of the dma.c middle layer
> is probably the right way to solve the performance issue.

As a quick and dirty hack, these and similar functions could be
redefined to empty macros in dma.h for architectures which don't need
them. I.e. in dma.h:

/* FIXME properly optimize the ieee1394-dma layer */
#define IEEE1394_DMA_PERFORMANCE_HACK \
        (defined(CONFIG_X86_32) || defined(CONFIG_PPC_32) || ......)

#if IEEE1394_DMA_PERFORMANCE_HACK
#define dma_region_sync_for_cpu(d,o,l) ((void)0)
.....
#else
void dma_region_sync_for_cpu(struct dma_region *dma, unsigned long
                             offset, unsigned long len);
.....
#endif

In dma.c:

#if !IEEE1394_DMA_PERFORMANCE_HACK
void dma_region_sync_for_cpu(struct dma_region *dma, unsigned long
                             offset, unsigned long len)
{
.....
#endif

In ieee1394_core.c:

#if !IEEE1394_DMA_PERFORMANCE_HACK
EXPORT_SYMBOL(dma_region_sync_for_cpu);
.....
#endif

This is gross but lazy. However /I/ won't write this or something else
because I don't have the means (yet) to test if such a hack is viable at
all, performance wise.


> Perhaps Kristian's new stack already does that.

His drivers don't have an own DMA housekeeping library in the first
place. Of course he is still adding features but his approach is to keep
things lean.
-- 
Stefan Richter
-=====-=-=== --=- --==-
http://arcgraph.de/sr/



