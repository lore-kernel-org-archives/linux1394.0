Date: Sat, 17 Mar 2012 11:22:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/2] firewire: ohci: fix too-early completion of IR
	multichannel buffers
Message-ID: <20120317112224.68de1303@stein>
In-Reply-To: <4F5E607B.1010109@ladisch.de>
References: <4F5E607B.1010109@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 12 Clemens Ladisch wrote:
> handle_ir_buffer_fill() assumed that a completed descriptor would be
> indicated by a non-zero transfer_status (as in most other descriptors).
> However, this field is written by the controller as soon as (the end of)
> the first packet has been written into the buffer.  As a consequence, if
> we happen to run into such a descriptor when the interrupt handler is
> executed after such a packet has completed, the descriptor would be
> taken out of the list of active descriptors as soon as the buffer had
> been partially filled, so the event for the buffer being completely
> filled would never be sent.
> 
> To fix this, handle descriptors only when they have been completely
> filled, i.e., when res_count == 0.  (This also matches the condition
> that is reported by the controller with an interrupt.)
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> Cc: 2.6.36+ <stable@vger.kernel.org>

Patch 1 and 2 have been committed to linux1394.git.

I wonder though, what about packets at the end of a paused or stopped
stream?  In case of a pause, handling latency of the last one or few
packets is going to be huge.  (They will sit in the buffer until traffic
resumes.)  In case of end of traffic, packets in the last buffer segment
will be dropped.

> ---
>  drivers/firewire/ohci.c |    5 ++---
>  1 files changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index 313d2fd..d39382c 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2806,7 +2806,7 @@ static int handle_ir_buffer_fill(struct context *context,
>  		container_of(context, struct iso_context, context);
>  	u32 buffer_dma;
> 
> -	if (!last->transfer_status)
> +	if (last->res_count != 0)
>  		/* Descriptor(s) not done yet, stop iteration */
>  		return 0;
> 
> @@ -2820,8 +2820,7 @@ static int handle_ir_buffer_fill(struct context *context,
>  	if (le16_to_cpu(last->control) & DESCRIPTOR_IRQ_ALWAYS)
>  		ctx->base.callback.mc(&ctx->base,
>  				      le32_to_cpu(last->data_address) +
> -				      le16_to_cpu(last->req_count) -
> -				      le16_to_cpu(last->res_count),
> +				      le16_to_cpu(last->req_count),
>  				      ctx->base.callback_data);
> 
>  	return 1;



-- 
Stefan Richter
-=====-===-- --== =---=
http://arcgraph.de/sr/



