Subject: Re: Kernel oops allocating DMA memory space
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20040223134505.GD4407@phunnypharm.org>
References: <1077529135.476.16.camel@spiff>
	 <20040223123851.GA4407@phunnypharm.org> <1077544611.449.16.camel@spiff>
	 <20040223134505.GD4407@phunnypharm.org>
Message-Id: <1077547293.355.8.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 06:50:04 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-23 at 14:45, Ben Collins wrote:=20
> > > Yeah, but this kmalloc shouldn't fail. The struct scatterlist is only
> > > less than 32 bytes on the architectures I looked at. So even if n_pag=
es
> > > is 8192, that's less than 256k for this kmalloc().
> >=20
> > Sorry, I was confused. You're right, it should not fail here (no 32MB
> > issue at this point).
> >=20
> > > Are you sure it isn't the vmalloc_32() that fails?
> > >=20
> > > I'm thinking that dma_region_alloc should memset() the *dma to zero
> > > before starting, else dma_region_free() might not work correctly.
> >=20
> > ... but it still fails allocating dma->sglist: dma->sglist is zero after
> > the call and a jump is performed to the error section at the end of the
> > function. At least that's what my "printk" debug tells me.=20
>=20
> So after the kmalloc(), sglist is NULL, and you get this:
>=20
> 	printk(KERN_ERR "dma_region_alloc: kmalloc(sglist) failed\n");
>=20
> ?

Here's the code fragment:


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
/* allocate scatter/gather list */
	printk("requested size: %d, dma_pages: %d\n",dma->n_pages * sizeof(struct =
scatterlist), dma->n_pages);
	dma->sglist =3D kmalloc(dma->n_pages * sizeof(struct scatterlist), GFP_KER=
NEL);
	printk("dma->sglist=3D0x%x\n",dma->sglist);
	if (!dma->sglist) {
	        printk("failure\n");
		printk(KERN_ERR "dma_region_alloc: kmalloc(sglist) failed\n");
		goto err;
	}

[snip]

err:
	printk("dma error\n");
	dma_region_free(dma);
	return -ENOMEM;
}
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

and the output:

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Feb 23 15:32:12 spiff kernel: requested size: 139984, dma_pages: 8749
Feb 23 15:32:12 spiff kernel: dma->sglist=3D0x0
Feb 23 15:32:12 spiff kernel: failure
Feb 23 15:32:12 spiff kernel: dma error
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

I think it's clearer now :-) Going back to the memory limit, this
allocation fails when the requested size is over 128k (131072 bytes).

> > > > Also, there is no message in the kernel log the DMA region allocati=
on
> > > > fails (strange: there is a printk around line 91...). Following the
> > > > error procedure of the function, "dma_region_free()" is called and =
exits
> > > > successfully. The kernel seems to hang when the function returns.=20
> > >=20
> > > I think you need to redo your tests to make sure you are seeing what =
you
> > > think you are.
> >=20
> > I did some more checks and got some more information: dma_region_alloc()
> > returns properly, but free_dma_iso_ctx() fails in video1394.c (around
> > line 223). Going into the latter function, I checked that it dies=20
> > executing "list_del(&d->link);" (+/- line 188). I just don't know what
> > this list_del function is.
>=20
> Ah, this should fix that problem. Not sure about the failure with the
> kmalloc though.
>=20
> =3D=3D=3D=3D=3D video1394.c 1.43 vs edited =3D=3D=3D=3D=3D
> -- 1.43/drivers/ieee1394/video1394.c	Tue Feb 17 07:41:41 2004
> +++ edited/video1394.c	Mon Feb 23 08:43:53 2004
> @@ -213,6 +213,7 @@
>  	d->frame_size =3D buf_size;
>  	d->buf_size =3D PAGE_ALIGN(buf_size);
>  	d->last_buffer =3D -1;
> +	INIT_LIST_HEAD(&d->list);
>  	init_waitqueue_head(&d->waitq);
>=20=20
>  	/* Init the regions for easy cleanup */

This solved the kernel module crash: errors now go up to the
application. BTW in the additional line above you should change
"d->list" to "d->link" ;-)

Damien


--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




