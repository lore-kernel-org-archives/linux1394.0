Subject: Re: [PATCH] firewire: optimize fw_core_add_address_handler
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <tkrat.7fb20d4d0f814795@s5r6.in-berlin.de>
References: <tkrat.7fb20d4d0f814795@s5r6.in-berlin.de>
Date: Wed, 18 Jul 2007 10:22:16 -0400
Message-Id: <1184768536.26967.2.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2007-07-17 at 02:10 +0200, Stefan Richter wrote:
> Potentially avoids unnecessary loop runs.
> Guarantee quadlet-aligned starts of address regions.
> Document the return values.

Sure, alignment is important... we should probably add an 'alignment'
field to the address handler struct though... or maybe pass it in as a
parameter, since it's not used after the initial allocation.

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/fw-transaction.c |   12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> Index: linux/drivers/firewire/fw-transaction.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-transaction.c
> +++ linux/drivers/firewire/fw-transaction.c
> @@ -410,7 +410,12 @@ EXPORT_SYMBOL(fw_unit_space_region);
>   * controller.  When a request is received that falls within the
>   * specified address range, the specified callback is invoked.  The
>   * parameters passed to the callback give the details of the
> - * particular request
> + * particular request.
> + *
> + * Return value:  0 on success, non-zero otherwise.
> + * The start offset of the handler's address region is determined by
> + * fw_core_add_address_handler() and is returned in handler->offset.
> + * The offset is quadlet-aligned.
>   */
>  int
>  fw_core_add_address_handler(struct fw_address_handler *handler,
> @@ -422,14 +427,15 @@ fw_core_add_address_handler(struct fw_ad
>  
>  	spin_lock_irqsave(&address_handler_lock, flags);
>  
> -	handler->offset = region->start;
> +	handler->offset = roundup(region->start, 4);
>  	while (handler->offset + handler->length <= region->end) {
>  		other =
>  		    lookup_overlapping_address_handler(&address_handler_list,
>  						       handler->offset,
>  						       handler->length);
>  		if (other != NULL) {
> -			handler->offset += other->length;
> +			handler->offset =
> +			    roundup(other->offset + other->length, 4);
>  		} else {
>  			list_add_tail(&handler->link, &address_handler_list);
>  			ret = 0;
> 




