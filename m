Message-ID: <4C51A88B.3040807@s5r6.in-berlin.de>
Date: Thu, 29 Jul 2010 18:12:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH rfc] firewire: add isochronous multichannel reception
References: <tkrat.c7f7ffc33f9f1ed2@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c7f7ffc33f9f1ed2@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>, linux-kernel@vger.kernel.org

Stefan Richter wrote:
>  static int ohci_queue_iso(struct fw_iso_context *base,
>  			  struct fw_iso_packet *packet,
>  			  struct fw_iso_buffer *buffer,
> @@ -2587,14 +2761,17 @@ static int ohci_queue_iso(struct fw_iso_
>  {
>  	struct iso_context *ctx = container_of(base, struct iso_context, base);
>  	unsigned long flags;
> -	int ret;
> +	int ret = -ENOSYS;
>  
>  	spin_lock_irqsave(&ctx->context.ohci->lock, flags);
> -	if (base->type == FW_ISO_CONTEXT_TRANSMIT)
> -		ret = ohci_queue_iso_transmit(base, packet, buffer, payload);
> -	else
> -		ret = ohci_queue_iso_receive_packet_per_buffer(base, packet,
> -							buffer, payload);
> +	switch (base->type) {
> +	case FW_ISO_CONTEXT_TRANSMIT:
> +		ret = queue_iso_transmit(base, packet, buffer, payload);
> +	case FW_ISO_CONTEXT_RECEIVE:
> +		ret = queue_iso_packet_per_buffer(base, packet, buffer, payload);
> +	case FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
> +		ret = queue_iso_buffer_fill(base, packet, buffer, payload);
> +	}
>  	spin_unlock_irqrestore(&ctx->context.ohci->lock, flags);
>  
>  	return ret;

Where is the brown paper bag...
There should be break; at each case.  Updated patch is at
http://user.in-berlin.de/~s5r6/linux1394/pending/1171-firewire-add-isochronous-multichannel-reception.patch
-- 
Stefan Richter
-=====-==-=- -=== ===-=
http://arcgraph.de/sr/



