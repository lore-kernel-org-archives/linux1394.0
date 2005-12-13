From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ohci1394: log number of implemented isochronous contexts
Message-ID: <20051213160534.GX19441@conscoop.ottawa.on.ca>
References: <439C097A.6030403@s5r6.in-berlin.de> <200512111122.jBBBMTU6009560@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200512111122.jBBBMTU6009560@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 13 08:07:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <damien@douxchamps.net>, Travis Griggs <tgriggs@key.net>

On Sun, Dec 11, 2005 at 12:22:12PM +0100, Stefan Richter wrote:
> ohci1394: log number of implemented isochronous contexts
> 
> Print the number of IR and IT contexts which a hardware implements
> as an informational log message when ohci1394 initializes.

Applied, thanks.

Jody


> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> ---
> Example output of cards with TSB82AA2 and VT6306:
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e7004000-e70047ff]  Max Packet=[4096]  IR/IT contexts=[4/8]
> ohci1394: fw-host1: OHCI-1394 1.0 (PCI): IRQ=[5]  MMIO=[e7006000-e70067ff]  Max Packet=[2048]  IR/IT contexts=[8/8]
> 
>  drivers/ieee1394/ohci1394.c |   10 +++-------
>  1 files changed, 3 insertions(+), 7 deletions(-)
> 
> diff -uprN -X linux/Documentation/dontdiff linux/drivers/ieee1394-15/ohci1394.c linux/drivers/ieee1394/ohci1394.c
> --- linux/drivers/ieee1394-15/ohci1394.c	2005-12-10 13:17:13.000000000 +0100
> +++ linux/drivers/ieee1394/ohci1394.c	2005-12-11 11:57:44.000000000 +0100
> @@ -584,12 +584,13 @@ static void ohci_initialize(struct ti_oh
>  	sprintf (irq_buf, "%s", __irq_itoa(ohci->dev->irq));
>  #endif
>  	PRINT(KERN_INFO, "OHCI-1394 %d.%d (PCI): IRQ=[%s]  "
> -	      "MMIO=[%lx-%lx]  Max Packet=[%d]",
> +	      "MMIO=[%lx-%lx]  Max Packet=[%d]  IR/IT contexts=[%d/%d]",
>  	      ((((buf) >> 16) & 0xf) + (((buf) >> 20) & 0xf) * 10),
>  	      ((((buf) >> 4) & 0xf) + ((buf) & 0xf) * 10), irq_buf,
>  	      pci_resource_start(ohci->dev, 0),
>  	      pci_resource_start(ohci->dev, 0) + OHCI1394_REGISTER_SIZE - 1,
> -	      ohci->max_packet_size);
> +	      ohci->max_packet_size,
> +	      ohci->nb_iso_rcv_ctx, ohci->nb_iso_xmit_ctx);
>  
>  	/* Check all of our ports to make sure that if anything is
>  	 * connected, we enable that port. */
> @@ -3351,13 +3352,8 @@ static int __devinit ohci1394_pci_probe(
>  	/* Determine the number of available IR and IT contexts. */
>  	ohci->nb_iso_rcv_ctx =
>  		get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
> -	DBGMSG("%d iso receive contexts available",
> -	       ohci->nb_iso_rcv_ctx);
> -
>  	ohci->nb_iso_xmit_ctx =
>  		get_nb_iso_ctx(ohci, OHCI1394_IsoXmitIntMaskSet);
> -	DBGMSG("%d iso transmit contexts available",
> -	       ohci->nb_iso_xmit_ctx);
>  
>  	/* Set the usage bits for non-existent contexts so they can't
>  	 * be allocated */
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



