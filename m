From: Ben Collins <bcollins@debian.org>
Subject: Re: Kernel oops allocating DMA memory space
Message-ID: <20040223134505.GD4407@phunnypharm.org>
References: <1077529135.476.16.camel@spiff> <20040223123851.GA4407@phunnypharm.org> <1077544611.449.16.camel@spiff>
Mime-Version: 1.0
In-Reply-To: <1077544611.449.16.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 06:13:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

> > Yeah, but this kmalloc shouldn't fail. The struct scatterlist is only
> > less than 32 bytes on the architectures I looked at. So even if n_pages
> > is 8192, that's less than 256k for this kmalloc().
> 
> Sorry, I was confused. You're right, it should not fail here (no 32MB
> issue at this point).
> 
> > Are you sure it isn't the vmalloc_32() that fails?
> > 
> > I'm thinking that dma_region_alloc should memset() the *dma to zero
> > before starting, else dma_region_free() might not work correctly.
> 
> ... but it still fails allocating dma->sglist: dma->sglist is zero after
> the call and a jump is performed to the error section at the end of the
> function. At least that's what my "printk" debug tells me. 

So after the kmalloc(), sglist is NULL, and you get this:

	printk(KERN_ERR "dma_region_alloc: kmalloc(sglist) failed\n");

?

> > > Also, there is no message in the kernel log the DMA region allocation
> > > fails (strange: there is a printk around line 91...). Following the
> > > error procedure of the function, "dma_region_free()" is called and exits
> > > successfully. The kernel seems to hang when the function returns. 
> > 
> > I think you need to redo your tests to make sure you are seeing what you
> > think you are.
> 
> I did some more checks and got some more information: dma_region_alloc()
> returns properly, but free_dma_iso_ctx() fails in video1394.c (around
> line 223). Going into the latter function, I checked that it dies 
> executing "list_del(&d->link);" (+/- line 188). I just don't know what
> this list_del function is.

Ah, this should fix that problem. Not sure about the failure with the
kmalloc though.

===== video1394.c 1.43 vs edited =====
--- 1.43/drivers/ieee1394/video1394.c	Tue Feb 17 07:41:41 2004
+++ edited/video1394.c	Mon Feb 23 08:43:53 2004
@@ -213,6 +213,7 @@
 	d->frame_size = buf_size;
 	d->buf_size = PAGE_ALIGN(buf_size);
 	d->last_buffer = -1;
+	INIT_LIST_HEAD(&d->list);
 	init_waitqueue_head(&d->waitq);
 
 	/* Init the regions for easy cleanup */

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



