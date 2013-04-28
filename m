Date: Sun, 28 Apr 2013 19:43:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2] firewire: Enable physical DMA above 4GB
Message-ID: <20130428194336.739897dc@stein>
In-Reply-To: <1364381588-5801-1-git-send-email-peter@hurleysoftware.com>
References: <1364307734-27709-1-git-send-email-peter@hurleysoftware.com>
	<1364381588-5801-1-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 27 Peter Hurley wrote:
> Quadlet reads to memory above 4GB is painfully slow when serviced
> by the AR DMA context. In addition, the CPU(s) may be locked-up,
> preventing any transfer at all.
> 
> Write the PhyUpperBound register with the end-of-memory value. If
> end-of-memory is beyond 128TB (0x0000800000000000) clamp to that value.
> Separate phys DMA from AR DMA at this same fixed boundary,
> 
> Cc: Clemens Ladisch <clemens@ladisch.de>
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> ---
>  drivers/firewire/core-transaction.c | 8 +++++---
>  drivers/firewire/ohci.c             | 6 +++++-
>  2 files changed, 10 insertions(+), 4 deletions(-)
[...]
> @@ -2323,7 +2324,10 @@ static int ohci_enable(struct fw_card *card,
>  	reg_write(ohci, OHCI1394_FairnessControl, 0);
>  	card->priority_budget_implemented = ohci->pri_req_max != 0;
>  
> -	reg_write(ohci, OHCI1394_PhyUpperBound, 0x00010000);
> +	phys_upper = min(fw_high_memory_region.start >> 16,
> +			 (dma_get_required_mask(card->device) >> 16) + 1);
> +	reg_write(ohci, OHCI1394_PhyUpperBound, max(phys_upper, 0x00010000U));
> +
>  	reg_write(ohci, OHCI1394_IntEventClear, ~0);
>  	reg_write(ohci, OHCI1394_IntMaskClear, ~0);
>  

I finally checked and found that Agere/LSI FW643E (alias FW643 rev 7) does
indeed implement the PhysicalUpperBound register.  The only other native
PCIe controller to which I have access to, JMicron JMB381, does not.

(Neither do the PCI controllers Agere/LSI FW323, NEC OrangeLink, TI
TSB43AB22A, TI XIO2213A, VIA VT6306.  If I remember correctly, there was a
laptop onboard PCI controller from Fujitsu or another Japanese make which
had a writable PhysicalUpperBound register for no apparent reason.)

Question to the 1st paragraph of your changelog:  Aren't both reasons that
you give purely theoretical at the moment?  I can see only a single
practical reason for adding your patch:  It expands the memory range that
the "Kernel Hacking"/ "Remote debugging over FireWire with firewire-ohci"
facility can expose.  Is there any other actual effect of this patch?

Questions to the 2nd paragraph:  dma_get_required_mask(dev)+1 is not
exactly end-of-memory; it is the smallest power-of-two which is greater or
equal to end-of-memory.  For example, on a PC equipped with 2 GB RAMand
running a x86-32 kernel I get 0x8000'0000 (2 G), but on a PC with 16 GB
RAM and x86-64 kernel I get 0x8'0000'0000 (32 G).  So, shouldn't the
changelog say perhaps "Write the PhyUpperBound register to cover all
available memory (up to 128 TB of it)."?  But why are you reading
dma_get_required_mask in the first place rather than just setting it to
128 TB straight away?
-- 
Stefan Richter
-=====-===-= -=-- ===--
http://arcgraph.de/sr/



