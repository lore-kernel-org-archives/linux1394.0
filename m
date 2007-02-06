Subject: Re: [PATCH update] ieee1394: video1394: DMA fix
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
	<1170573008.26464.11.camel@PISCES.MIT.EDU>
	<45C5A5C2.3000703@s5r6.in-berlin.de>
	<1170606585.26464.24.camel@PISCES.MIT.EDU>
	<tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>
Date: Mon, 05 Feb 2007 20:14:26 -0500
Message-Id: <1170724466.4212.6.camel@PISCES.MIT.EDU>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

On Mon, 2007-02-05 at 18:57 +0100, Stefan Richter wrote:
> Update: description, whitespace
> David, is this OK for submission? Would you sign off on it?
> 

Yes, looks good to me.

Signed-off-by: David Moore <dcm@acm.org>

> 
> BTW, I noticed a major drawback with dma_region_sync_for_cpu()/
> _device():  While the actual work done by pci_dma_sync_sg_for_cpu()/
> _device() is a no-op on several architectures, especially popular 32bit
> ones, they still call dma_region_find() twice each.
> 
> So this bugfix for > 3GB RAM adds wasted CPU overhead for machines whose
> entire RAM is PCI-DMA-able. Any ideas? --- Ideally, the isochronous 1394
> drivers should be made to work with standard DMA mapping functions
> instead of ieee1394's dma part.
> 

Yes, you're right.  I agree that getting rid of the dma.c middle layer
is probably the right way to solve the performance issue.  Perhaps
Kristian's new stack already does that.

-David




