From: Jim Westfall <jwestfall@surrealistic.net>
Subject: Re: cpu usage of dma_region_sync_for_cpu
Message-ID: <20060309045329.GE1055@surrealistic.net>
References: <20060301225011.GX1055@surrealistic.net>
Mime-Version: 1.0
In-Reply-To: <20060301225011.GX1055@surrealistic.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  8 20:54:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On a somewhat related note.  The raw1394_iso_recv_init() docs suggests buffering 
between 2000-16000 for packets, but the maximum you can do is 8185 (atleast on 
i386).  If its greater the following kmalloc in ieee1394/iso.c:hpsb_iso_common_init()
gets denied because it ends up being larger then the max kmalloc size of 131072.

iso = kmalloc(sizeof(*iso) + buf_packets * sizeof(struct hpsb_iso_packet_info), GFP_KERNEL);

jim

Jim Westfall <jwestfall@surrealistic.net> wrote [03.01.06]:
> Hi
> 
> I am using firewire to dump mpeg2 content from an DCT-6200 and notice some 
> very high cpu usage in dma_region_sync_for_cpu().  On my p3 733mhz box its 
> taking 50% of the cpu while dumping content.
> 
> It seem directly related to the number of buf_packets setup with 
> raw1394_iso_recv_init(), which the documentation suggests between 
> 2000-16000.  For my computer for every 1000 buf_packets the cpu time goes 
> up 7%.  I have been testing with 7000 buf_packets which is getting it to 
> 50% on my cpu.
> 
> Profiling through timer interrupt
> samples  %        diff %    app name                 symbol name
> 25273    50.1438        0   vmlinux                  dma_region_sync_for_cpu
> 22056    43.7610        0   vmlinux                  default_idle
> ...
> 
> static inline int dma_region_find(struct dma_region *dma, unsigned long offset, unsigned long *rem)
> {
>         int i;
>         unsigned long off = offset;
> 
>         for (i = 0; i < dma->n_dma_pages; i++) {
>                 if (off < sg_dma_len(&dma->sglist[i])) {
>                         *rem = off;
>                         break;
>                 }
> 
>                 off -= sg_dma_len(&dma->sglist[i]);
>         }
> 
>         BUG_ON(i >= dma->n_dma_pages);
> 
>         return i;
> }
> 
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
> 
> CPU: CPU with timer interrupt, speed 0 MHz (estimated)
> Profiling through timer interrupt
> samples  %        app name                 symbol name
> 79345    70.5722  vmlinux                  default_idle
> 26310    23.4010  vmlinux                  dma_region_sync_for_cpu
> ...
> 
> jim
> 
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
> @@ -160,7 +160,7 @@
>  {
>  	unsigned long rem = 0;
>  
> -	struct scatterlist *sg = &dma->sglist[dma_region_find(dma, offset, &rem)];
> +	struct scatterlist *sg = &dma->sglist[dma_region_find(dma, offset, 0, &rem)];
>  	return sg_dma_address(sg) + rem;
>  }
>  
> @@ -172,8 +172,8 @@
>  	if (!len)
>  		len = 1;
>  
> -	first = dma_region_find(dma, offset, &rem);
> -	last = dma_region_find(dma, offset + len - 1, &rem);
> +	first = dma_region_find(dma, offset, 0, &rem);
> +	last = dma_region_find(dma, rem + len - 1, first, &rem);
>  
>  	pci_dma_sync_sg_for_cpu(dma->dev, &dma->sglist[first], last - first + 1, dma->direction);
>  }
> @@ -186,8 +186,8 @@
>  	if (!len)
>  		len = 1;
>  
> -	first = dma_region_find(dma, offset, &rem);
> -	last = dma_region_find(dma, offset + len - 1, &rem);
> +	first = dma_region_find(dma, offset, 0, &rem);
> +	last = dma_region_find(dma, rem + len - 1, first, &rem);
>  
>  	pci_dma_sync_sg_for_device(dma->dev, &dma->sglist[first], last - first + 1, dma->direction);
>  }
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by xPML, a groundbreaking scripting language
> that extends applications into web and mobile media. Attend the live webcast
> and join the prime developer group breaking into this new coding territory!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=110944&bid=241720&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



