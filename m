Message-ID: <4B9E38B5.2060603@s5r6.in-berlin.de>
Date: Mon, 15 Mar 2010 14:40:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: fw_iso_resource_manage: fix error handling
References: <4B9E2610.7050500@ladisch.de>
In-Reply-To: <4B9E2610.7050500@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> If the bandwidth allocation fails, the error must be returned in
> *channel regardless of whether the channel allocation succeeded.
> Checking for c >= 0 is not correct if no channel allocation was
> requested, in which case this part of the code is reached with
> c == -EINVAL.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> 
> --- a/drivers/firewire/core-iso.c
> +++ b/drivers/firewire/core-iso.c
> @@ -331,8 +331,9 @@ void fw_iso_resource_manage(struct fw_ca
>  	if (ret < 0)
>  		*bandwidth = 0;
>  
> -	if (allocate && ret < 0 && c >= 0) {
> -		deallocate_channel(card, irm_id, generation, c, buffer);
> +	if (allocate && ret < 0) {
> +		if (c >= 0)
> +			deallocate_channel(card, irm_id, generation, c, buffer);
>  		*channel = ret;
>  	}
>  }

Indeed; my own in-kernel user core-cdev.c::iso_resource_work already is
affected by this.  The check for generation change didn't work if
bandwidth but no channel was to be allocated.  It would then give up
instead of a retry in the next generation.

Good catch, applied.
-- 
Stefan Richter
-=====-==-=- --== -====
http://arcgraph.de/sr/



