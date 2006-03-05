Message-ID: <440AC78A.4090509@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: cpu usage of dma_region_sync_for_cpu
References: <20060301225011.GX1055@surrealistic.net>
In-Reply-To: <20060301225011.GX1055@surrealistic.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 16:34:38 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Westfall <jwestfall@surrealistic.net>
Cc: linux1394-devel@lists.sourceforge.net

Jim Westfall wrote:
[...]
> void dma_region_sync_for_cpu(struct dma_region *dma, unsigned long offset, unsigned long len)
> {
>         int first, last;
>         unsigned long rem;
> 
>         if (!len)
>                 len = 1;
> 
>         first = dma_region_find(dma, offset, &rem);
>         last = dma_region_find(dma, offset + len - 1, &rem);
> 
>         pci_dma_sync_sg_for_cpu(dma->dev, &dma->sglist[first], last - first + 1, dma->direction);
> }
> 
> That 2nd dma_region_find call is wasteful.  Since we know 'last' will be 
> after 'first', there is no reason to start the search from the beginning.
> I would like to suggest the following patch, which cuts the cpu usage on 
> the function by 50+%.  Even with the reduction it still seems very high?
[...]
> --- linux-orig/drivers/ieee1394/dma.c	2005-10-27 17:02:08.000000000 -0700
> +++ linux/drivers/ieee1394/dma.c	2006-03-01 14:32:16.000000000 -0800
> @@ -137,12 +137,12 @@
>  
>  /* find the scatterlist index and remaining offset corresponding to a
>     given offset from the beginning of the buffer */
> -static inline int dma_region_find(struct dma_region *dma, unsigned long offset, unsigned long *rem)
> +static inline int dma_region_find(struct dma_region *dma, unsigned long offset, unsigned int start, unsigned long *rem)
>  {
>  	int i;
>  	unsigned long off = offset;
>  
> -	for (i = 0; i < dma->n_dma_pages; i++) {
> +	for (i = start; i < dma->n_dma_pages; i++) {
>  		if (off < sg_dma_len(&dma->sglist[i])) {
>  			*rem = off;
>  			break;
[...and update all calls of dma_region_find...]

Looks sensible to me. Could you repost the patch in standard patch 
submission format? (Documentation/SubmittingPatches)

BTW, is it possible (and sensible) to convert dma_region_find to a 
binary search?
-- 
Stefan Richter
-=====-=-==- --== --=-=
http://arcgraph.de/sr/



