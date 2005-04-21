From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [UPDATE PATCH] drivers/ieee1394/pcilynx.c: Use the DMA_32BIT_MASK constant
Message-ID: <20050421204859.GZ1111@conscoop.ottawa.on.ca>
References: <20050308134328.GB5311@localhost.localdomain> <20050318171424.GD3356@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <20050318171424.GD3356@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 21 13:50:41 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tobias Klauser <tklauser@nuerscht.ch>
Cc: kernel-janitors@lists.osdl.org, linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

On Fri, Mar 18, 2005 at 06:14:24PM +0100, Tobias Klauser wrote:
> The previous patch did not compile cleanly on all architectures so
> here's a fixed one.
> 
> Use the DMA_32BIT_MASK constant from dma-mapping.h when calling
> pci_set_dma_mask() or pci_set_consistent_dma_mask()
> These patches include dma-mapping.h explicitly because it caused errors
> on some architectures otherwise.
> See http://marc.theaimsgroup.com/?t=108001993000001&r=1&w=2 for details

Applied to our SVN and queued for 2.6.13.  Thanks!

Jody

> 
> Signed-off-by: Tobias Klauser <tklauser@nuerscht.ch>
> 
> --- linux-2.6.11.orig/drivers/ieee1394/pcilynx.c	2005-03-02 12:50:39.000000000 +0100
> +++ linux-2.6.11/drivers/ieee1394/pcilynx.c	2005-03-18 16:00:11.000000000 +0100
> @@ -43,6 +43,7 @@
>  #include <linux/fs.h>
>  #include <linux/poll.h>
>  #include <linux/kdev_t.h>
> +#include <linux/dma-mapping.h>
>  #include <asm/byteorder.h>
>  #include <asm/atomic.h>
>  #include <asm/io.h>
> @@ -1527,7 +1528,7 @@ static int __devinit add_card(struct pci
>  
>          error = -ENXIO;
>  
> -        if (pci_set_dma_mask(dev, 0xffffffff))
> +        if (pci_set_dma_mask(dev, DMA_32BIT_MASK))
>                  FAIL("DMA address limits not supported for PCILynx hardware");
>          if (pci_enable_device(dev))
>                  FAIL("failed to enable PCILynx hardware");
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



