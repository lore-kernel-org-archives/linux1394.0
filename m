Message-ID: <44061835.2010600@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] video1394: be quiet
References: <43FEE4C1.8020909@gentoo.org>
In-Reply-To: <43FEE4C1.8020909@gentoo.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  1 13:57:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Drake <dsd@gentoo.org>
Cc: scjody@modernduck.com, linux1394-devel@lists.sourceforge.net

Daniel Drake wrote on 2006-02-24:
> When working with multiple cameras and intensive applications, our logs 
> get flooded with video1394 information which isn't of much interest.
> 
> Any objections to demoting these messages to debug messages?
...
> +	DBGMSG(ohci->host->id, "Iso %s DMA: %d buffers "
>  	      "of size %d allocated for a frame size %d, each with %d prgs",
...
> +		DBGMSG(ohci->host->id, "mask: %08X%08X usage: %08X%08X\n",
...
> +			DBGMSG(ohci->host->id,
>  			      "iso context %d listen on channel %d",
...
> +			DBGMSG(ohci->host->id,
>  			      "Iso context %d talk on channel %d", d->ctx,
...
> +		DBGMSG(ohci->host->id, "Iso context %d "
>  		      "stop talking on channel %d", d->ctx, channel);
...
> +				DBGMSG(ohci->host->id,
>  				      "Waking up iso dma ctx=%d", d->ctx);
...
> +				DBGMSG(ohci->host->id,
>  				      "Waking up iso transmit dma ctx=%d",
...
> +		DBGMSG(ohci->host->id, "On release: Iso %s context "
>  		      "%d stop listening on channel %d",
...

I can't voice an opinion here because I don't know the usage patterns of 
video1394. However while supporting sbp2 users I am sometimes needing 
more verbose debug logs from them (usually from layers below or above 
sbp2, not sbp2 itself). If these people are not in a position to compile 
their own kernel, they can't generate such logs. It'd be nice in such 
situations if log verbosity could be raised via module load parameter or 
sysfs.

Note however that I (a) don't know if above messages from video1394 fall 
into a similar category and (b) don't advocate to bloat stock kernels 
with dormant debug logging capability, let alone always-on debug logging.
-- 
Stefan Richter
-=====-=-==- --== ----=
http://arcgraph.de/sr/



