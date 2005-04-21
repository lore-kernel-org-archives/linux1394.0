From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ohci1394: tlabels misprinted in DBGMSG
Message-ID: <20050421203838.GV1111@conscoop.ottawa.on.ca>
References: <42558B72.5040408@s5r6.in-berlin.de> <4260D53F.4000007@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4260D53F.4000007@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 21 13:39:46 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Apr 16, 2005 at 11:05:03AM +0200, Stefan Richter wrote:
> - Print the correct value in the DBGMSG in dma_rcv_tasklet().
>   See OHCI 1.1 section 8.7, page 103 ff.
> - Print tlabels as %d everywhere.

Applied and sent in for 2.6.12.  Thanks!

Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

> Index: trunk/ohci1394.c
> ===================================================================
> --- trunk/ohci1394.c	(Revision 1273)
> +++ trunk/ohci1394.c	(Arbeitskopie)
> @@ -2691,7 +2691,7 @@
>  				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f,
>  				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>21)&0x3,
>  				tcode, length, d->ctx,
> -				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>10)&0x3f);
> +				(cond_le32_to_cpu(d->spb[0], ohci->no_swap_incoming)>>10)&0x3f);
>  
>  			ack = (((cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f)
>  				== 0x11) ? 1 : 0;
> @@ -2754,7 +2754,7 @@
>  				       d->ctx);
>  			else
>  				DBGMSG("Packet sent to node %d tcode=0x%X tLabel="
> -				       "0x%02X ack=0x%X spd=%d dataLength=%d ctx=%d",
> +				       "%d ack=0x%X spd=%d dataLength=%d ctx=%d",
>  				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])>>16)&0x3f,
>  				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>4)&0xf,
>  				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>10)&0x3f,
> @@ -2763,7 +2763,7 @@
>  				       d->ctx);
>  		else
>  			DBGMSG("Packet sent to node %d tcode=0x%X tLabel="
> -			       "0x%02X ack=0x%X spd=%d data=0x%08X ctx=%d",
> +			       "%d ack=0x%X spd=%d data=0x%08X ctx=%d",
>                                  (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])
>                                          >>16)&0x3f,
>                                  (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])
> Index: branches/linux-2.4/ohci1394.c
> ===================================================================
> --- branches/linux-2.4/ohci1394.c	(Revision 1273)
> +++ branches/linux-2.4/ohci1394.c	(Arbeitskopie)
> @@ -2657,7 +2657,7 @@
>  				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f,
>  				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>21)&0x3,
>  				tcode, length, d->ctx,
> -				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>10)&0x3f);
> +				(cond_le32_to_cpu(d->spb[0], ohci->no_swap_incoming)>>10)&0x3f);
>  
>  			ack = (((cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f)
>  				== 0x11) ? 1 : 0;
> @@ -2737,7 +2737,7 @@
>  		else 
>  			DBGMSG(ohci->id,
>  			       "Packet sent to node %d tcode=0x%X tLabel="
> -			       "0x%02X ack=0x%X spd=%d data=0x%08X ctx=%d", 
> +			       "%d ack=0x%X spd=%d data=0x%08X ctx=%d", 
>                                  (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])
>                                          >>16)&0x3f,
>                                  (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])


-- 



