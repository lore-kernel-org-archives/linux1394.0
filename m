From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] [UPDATE] remove trailing whitespace (trivial patch, taken from 2.6.13-rc2)
Message-ID: <20050709175333.GE29099@phunnypharm.org>
References: <200507091256.j69Cu162004866@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507091256.j69Cu162004866@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 10:54:09 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Applied.

On Sat, Jul 09, 2005 at 02:56:01PM +0200, Stefan Richter wrote:
> Sorry, I missed two blank lines in the first attempt.
> It's less trivial than I thought. ;-)
> 
> - - - - - - - - - - - - 8< - - - - - - - - - - - -
> 
> Patch removes a few trailing spaces. Brings linux1394.org's trunk
> on par with linux-2.6.13-rc2, whitespace-wise.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: trunk/ohci1394.h
> ===================================================================
> --- trunk/ohci1394.h	(revision 1297)
> +++ trunk/ohci1394.h	(working copy)
> @@ -236,7 +236,7 @@
>  
>  static inline int cross_bound(unsigned long addr, unsigned int size)
>  {
> -	if (size == 0) 
> +	if (size == 0)
>  		return 0;
>  
>  	if (size > PAGE_SIZE)
> Index: trunk/video1394.c
> ===================================================================
> --- trunk/video1394.c	(revision 1297)
> +++ trunk/video1394.c	(working copy)
> @@ -35,7 +35,7 @@
>   *
>   */
>  
> -/* Markus Tavenrath <speedygoo@speedygoo.de> : 
> +/* Markus Tavenrath <speedygoo@speedygoo.de> :
>     - fixed checks for valid buffer-numbers in video1394_icotl
>     - changed the ways the dma prg's are used, now it's possible to use
>       even a single dma buffer
> @@ -193,9 +193,7 @@
>  	kfree(d->buffer_time);
>  	kfree(d->last_used_cmd);
>  	kfree(d->next_buffer);
> -
>  	list_del(&d->link);
> -
>  	kfree(d);
>  
>  	return 0;
> @@ -401,7 +399,7 @@
>  	d->ir_prg[n][i].status = cpu_to_le32(d->left_size);
>  }
>  
> -static void reprogram_dma_ir_prg(struct dma_iso_ctx *d, int n, int buffer, int flags) 
> +static void reprogram_dma_ir_prg(struct dma_iso_ctx *d, int n, int buffer, int flags)
>  {
>  	struct dma_cmd *ir_prg = d->ir_prg[n];
>  	unsigned long buf = (unsigned long)d->dma.kvirt + buffer * d->buf_size;
> @@ -411,7 +409,7 @@
>  
>  	ir_prg[0].address = cpu_to_le32(dma_region_offset_to_bus(&d->dma, buf -
>    	                        (unsigned long)d->dma.kvirt));
> -	ir_prg[1].address = cpu_to_le32(dma_region_offset_to_bus(&d->dma, 
> +	ir_prg[1].address = cpu_to_le32(dma_region_offset_to_bus(&d->dma,
>  				(buf + 4) - (unsigned long)d->dma.kvirt));
>  
>  	for (i=2;i<d->nb_cmd-1;i++) {
> @@ -636,7 +634,7 @@
>  	d->buffer_prg_assignment[n] = buffer;
>  	for (i=0;i<d->nb_cmd;i++) {
>  	  it_prg[i].end.address =
> -		cpu_to_le32(dma_region_offset_to_bus(&d->dma, 
> +		cpu_to_le32(dma_region_offset_to_bus(&d->dma,
>  			(buf+i*d->packet_size) - (unsigned long)d->dma.kvirt));
>  	}
>  }
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



