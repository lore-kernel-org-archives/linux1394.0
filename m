From: Ben Collins <bcollins@debian.org>
Subject: Re: [patch 1/1] drivers/ieee1394/hosts.c : Use of time_before macro
Message-ID: <20050714224646.GH13229@phunnypharm.org>
References: <20050714222118.777191000@homer>
Mime-Version: 1.0
In-Reply-To: <20050714222118.777191000@homer>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 14 15:53:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: domen@coderock.org
Cc: linux1394-devel@lists.sourceforge.net, Marcelo Feitoza Parisi <marcelo@feitoza.com.br>

Thanks, applied.

On Fri, Jul 15, 2005 at 12:21:19AM +0200, domen@coderock.org wrote:
> From: Marcelo Feitoza Parisi <marcelo@feitoza.com.br>
> 
> 
> Use of time_before() macro, defined at linux/jiffies.h, which deal with
> wrapping correctly and are nicer to read.
> 
> Signed-off-by: Marcelo Feitoza Parisi <marcelo@feitoza.com.br>
> Signed-off-by: Domen Puncer <domen@coderock.org>
> 
> ---
>  hosts.c |    3 ++-
>  1 files changed, 2 insertions(+), 1 deletion(-)
> 
> Index: quilt/drivers/ieee1394/hosts.c
> ===================================================================
> --- quilt.orig/drivers/ieee1394/hosts.c
> +++ quilt/drivers/ieee1394/hosts.c
> @@ -18,6 +18,7 @@
>  #include <linux/slab.h>
>  #include <linux/pci.h>
>  #include <linux/timer.h>
> +#include <linux/jiffies.h>
>  
>  #include "csr1212.h"
>  #include "ieee1394.h"
> @@ -217,7 +218,7 @@ int hpsb_update_config_rom_image(struct 
>  
>  	/* IEEE 1394a-2000 prohibits using the same generation number
>  	 * twice in a 60 second period. */
> -	if (jiffies - host->csr.gen_timestamp[next_gen] < 60 * HZ)
> +	if (time_before(jiffies, host->csr.gen_timestamp[next_gen] + 60 * HZ))
>  		/* Wait 60 seconds from the last time this generation number was
>  		 * used. */
>  		reset_delay = (60 * HZ) + host->csr.gen_timestamp[next_gen] - jiffies;
> 
> --
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



