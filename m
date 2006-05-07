Message-ID: <445DBB35.2020003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.17-rc2] ohci1394, sbp2: fix "scsi_add_device failed"
 with PL-3507 based devices
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
In-Reply-To: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  7 02:20:08 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Re-enable posted writes for status FIFO.
> Besides bringing back a very minor bandwidth tweak from Linux 2.6.15.x
> and older, this also fixes an interoperability regression since 2.6.16:
> http://bugzilla.kernel.org/show_bug.cgi?id=6356
> (sbp2: scsi_add_device failed. IEEE1394 HD is not working anymore.)
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
Bug and fix were also confirmed by 
http://marc.theaimsgroup.com/?l=linux1394-user&t=114516418900002

> The ugly hardwired PhyUpperBound which this patch (re-)introduces into
> sbp2 will be eliminated by a subsequent patchset (which has already been
> sent to linux1394-devel).

Jody, if you have no objections to this patch, could you push it to 
Linus soon? I already addressed it to him when I posted it the first 
time but it isn't merged yet. I have a variant of the patch for -stable 
which I would like to submit as soon as Linus has the patch. It is not 
an extremely critical fix, but PL-3507 is quite common.

> Index: linux-2.6.17-rc2/drivers/ieee1394/ohci1394.c
> ===================================================================
> --- linux-2.6.17-rc2.orig/drivers/ieee1394/ohci1394.c	2006-04-22 19:23:46.000000000 +0200
> +++ linux-2.6.17-rc2/drivers/ieee1394/ohci1394.c	2006-04-22 19:24:49.000000000 +0200
> @@ -553,7 +553,7 @@ static void ohci_initialize(struct ti_oh
>  	 * register content.
>  	 * To actually enable physical responses is the job of our interrupt
>  	 * handler which programs the physical request filter. */
> -	reg_write(ohci, OHCI1394_PhyUpperBound, 0xffff0000);
> +	reg_write(ohci, OHCI1394_PhyUpperBound, 0x01000000);
>  
>  	DBGMSG("physUpperBoundOffset=%08x",
>  	       reg_read(ohci, OHCI1394_PhyUpperBound));
> Index: linux-2.6.17-rc2/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.17-rc2.orig/drivers/ieee1394/sbp2.c	2006-04-22 19:23:46.000000000 +0200
> +++ linux-2.6.17-rc2/drivers/ieee1394/sbp2.c	2006-04-22 19:24:50.000000000 +0200
> @@ -765,11 +765,16 @@ static struct scsi_id_instance_data *sbp
>  
>  	/* Register the status FIFO address range. We could use the same FIFO
>  	 * for targets at different nodes. However we need different FIFOs per
> -	 * target in order to support multi-unit devices. */
> +	 * target in order to support multi-unit devices.
> +	 * The FIFO is located out of the local host controller's physical range
> +	 * but, if possible, within the posted write area. Status writes will
> +	 * then be performed as unified transactions. This slightly reduces
> +	 * bandwidth usage, and some Prolific based devices seem to require it.
> +	 */
>  	scsi_id->status_fifo_addr = hpsb_allocate_and_register_addrspace(
>  			&sbp2_highlevel, ud->ne->host, &sbp2_ops,
>  			sizeof(struct sbp2_status_block), sizeof(quadlet_t),
> -			~0ULL, ~0ULL);
> +			0x010000000000ULL, CSR1212_ALL_SPACE_END);
>  	if (!scsi_id->status_fifo_addr) {
>  		SBP2_ERR("failed to allocate status FIFO address range");
>  		goto failed_alloc;
> 

I should have bumped the OHCI1394_PhyUpperBound down already in the 
patch which switched sbp2 to hpsb_allocate_and_register_addrspace(), 
i.e. "sbp2: variable status FIFO address (fix login timeout)". But who 
would have guessed that some SBP-2 bridges rely on unified transactions?

(If I counted correctly, it is now the second time that a bugfix of mine 
introduced a regression into a released kernel. In both occasions, 
non-conforming devices reacted in unexpected manner on changed behaviour 
of the drivers.)
-- 
Stefan Richter
-=====-=-==- -=-= --===
http://arcgraph.de/sr/



