Message-ID: <459A8511.10601@s5r6.in-berlin.de>
Date: Tue, 02 Jan 2007 17:15:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.20-rc2: kernel BUG at include/asm/dma-mapping.h:110!
References: <je7iwa1l8a.fsf@sykes.suse.de>	<1167550089.12593.11.camel@melchior>
	<jey7oowgdo.fsf@sykes.suse.de> <1167708109.12382.26.camel@melchior>
	<459A800E.3010604@s5r6.in-berlin.de>
In-Reply-To: <459A800E.3010604@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux Kernel ML <linux-kernel-owner@vger.kernel.org>
Cc: Andreas Schwab <schwab@suse.de>, Linux1394-devel ML <linux1394-devel@lists.sourceforge.net>

I wrote:
> The DMA mapping patch did only change behavior because it was just
> faulty. After its correction in 2.6.20-rc3, it really is a trivial 1:1
> conversion from the pci_dma_ API to the generic dma_ API. I neither
> added nor removed anything from the mapping operations and they should
> behave exactly the same as before with PCI FireWire controllers.
> 
> Or could there have been some hidden mistake in sbp2's old pci_dma_
> usage which now turns into real problems after 1:1 conversion to the
> dma_API?
> 
> Or are there any DMA related properties of hardware that the DMA mapping
> infrastructure cannot figure out from the generic device (contained in a
> pci_device) compared to the pci_device?

Or are there some restrictions implicit in mappings via pci_dma_ API
which are lifted when using mappings via dma_ API?
-- 
Stefan Richter
-=====-=-=== ---= ---=-
http://arcgraph.de/sr/



