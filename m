Subject: Re: Kernel oops allocating DMA memory space
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20040223145903.GE4407@phunnypharm.org>
References: <1077529135.476.16.camel@spiff>
	 <20040223123851.GA4407@phunnypharm.org> <1077544611.449.16.camel@spiff>
	 <20040223134505.GD4407@phunnypharm.org> <1077547293.355.8.camel@spiff>
	 <20040223145903.GE4407@phunnypharm.org>
Message-Id: <1077552682.355.32.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 08:20:01 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-23 at 15:59, Ben Collins wrote:
> Ok, try the attached patch. I did a lot of cleanup here, but the main
> change is to use vmalloc instead of kmalloc.

This patch fixes the problem. The kernel still fails (nicely) when DMA
buffer size is between 66130560 and 68886000 bytes, but maybe I just
don't have enough RAM... ;-)

Just a little thought: maybe it could be safer to add some "if
(d!=3DNULL)" around the code of the functions free_dma_iso_ctx() in
video1394.c and dma_region_free() in dma.c

Damien

> =3D=3D=3D=3D=3D dma.c 1.6 vs edited =3D=3D=3D=3D=3D
> --- 1.6/drivers/ieee1394/dma.c	Mon Dec 29 17:04:51 2003
> +++ edited/dma.c	Mon Feb 23 09:57:17 2004
> @@ -26,11 +26,11 @@
>  int  dma_prog_region_alloc(struct dma_prog_region *prog, unsigned long n=
_bytes, struct pci_dev *dev)
>  {
>  	/* round up to page size */
> -	n_bytes =3D round_up_to_page(n_bytes);
> +	n_bytes =3D PAGE_ALIGN(n_bytes);
>=20=20
> -	prog->n_pages =3D n_bytes / PAGE_SIZE;
> +	prog->n_pages =3D n_bytes >> PAGE_SHIFT;
>=20=20
> -	prog->kvirt =3D pci_alloc_consistent(dev, prog->n_pages * PAGE_SIZE, &p=
rog->bus_addr);
> +	prog->kvirt =3D pci_alloc_consistent(dev, n_bytes, &prog->bus_addr);
>  	if (!prog->kvirt) {
>  		printk(KERN_ERR "dma_prog_region_alloc: pci_alloc_consistent() failed\=
n");
>  		dma_prog_region_free(prog);
> @@ -45,7 +45,7 @@
>  void dma_prog_region_free(struct dma_prog_region *prog)
>  {
>  	if (prog->kvirt) {
> -		pci_free_consistent(prog->dev, prog->n_pages * PAGE_SIZE, prog->kvirt,=
 prog->bus_addr);
> +		pci_free_consistent(prog->dev, prog->n_pages << PAGE_SHIFT, prog->kvir=
t, prog->bus_addr);
>  	}
>=20=20
>  	prog->kvirt =3D NULL;
> @@ -67,44 +67,42 @@
>=20=20
>  int dma_region_alloc(struct dma_region *dma, unsigned long n_bytes, stru=
ct pci_dev *dev, int direction)
>  {
> -	unsigned int i, n_pages;
> +	unsigned int i;
>=20=20
>  	/* round up to page size */
> -	n_bytes =3D round_up_to_page(n_bytes);
> +	n_bytes =3D PAGE_ALIGN(n_bytes);
>=20=20
> -	n_pages =3D n_bytes / PAGE_SIZE;
> +	dma->n_pages =3D n_bytes >> PAGE_SHIFT;
>=20=20
> -	dma->kvirt =3D vmalloc_32(n_pages * PAGE_SIZE);
> +	dma->kvirt =3D vmalloc_32(n_bytes);
>  	if (!dma->kvirt) {
>  		printk(KERN_ERR "dma_region_alloc: vmalloc_32() failed\n");
>  		goto err;
>  	}
>=20=20
> -	dma->n_pages =3D n_pages;
> -
>  	/* Clear the ram out, no junk to the user */
> -	memset(dma->kvirt, 0, n_pages * PAGE_SIZE);
> +	memset(dma->kvirt, 0, n_bytes);
>=20=20
>  	/* allocate scatter/gather list */
> -	dma->sglist =3D kmalloc(dma->n_pages * sizeof(struct scatterlist), GFP_=
KERNEL);
> +	dma->sglist =3D vmalloc(dma->n_pages * sizeof(*dma->sglist));
>  	if (!dma->sglist) {
> -		printk(KERN_ERR "dma_region_alloc: kmalloc(sglist) failed\n");
> +		printk(KERN_ERR "dma_region_alloc: vmalloc(sglist) failed\n");
>  		goto err;
>  	}
>=20=20
>  	/* just to be safe - this will become unnecessary once sglist->address =
goes away */
> -	memset(dma->sglist, 0, dma->n_pages * sizeof(struct scatterlist));
> +	memset(dma->sglist, 0, dma->n_pages * sizeof(*dma->sglist));
>=20=20
>  	/* fill scatter/gather list with pages */
>  	for (i =3D 0; i < dma->n_pages; i++) {
> -		unsigned long va =3D (unsigned long) dma->kvirt + i * PAGE_SIZE;
> +		unsigned long va =3D (unsigned long) dma->kvirt + (i << PAGE_SHIFT);
>=20=20=09=09=09
>  		dma->sglist[i].page =3D vmalloc_to_page((void *)va);
>  		dma->sglist[i].length =3D PAGE_SIZE;
>  	}
>=20=20
>  	/* map sglist to the IOMMU */
> -	dma->n_dma_pages =3D pci_map_sg(dev, &dma->sglist[0], dma->n_pages, dir=
ection);
> +	dma->n_dma_pages =3D pci_map_sg(dev, dma->sglist, dma->n_pages, directi=
on);
>=20=20
>  	if (dma->n_dma_pages =3D=3D 0) {
>  		printk(KERN_ERR "dma_region_alloc: pci_map_sg() failed\n");
> @@ -130,7 +128,7 @@
>  	}
>=20=20
>  	if (dma->sglist) {
> -		kfree(dma->sglist);
> +		vfree(dma->sglist);
>  		dma->sglist =3D NULL;
>  	}
>=20=20
> @@ -199,7 +197,7 @@
>  		goto out;
>=20=20
>  	if ( (address < (unsigned long) area->vm_start) ||
> -	    (address > (unsigned long) area->vm_start + (PAGE_SIZE * dma->n_pag=
es)) )
> +	    (address > (unsigned long) area->vm_start + (dma->n_pages << PAGE_S=
HIFT)) )
>  		goto out;
>=20=20
>  	if (type)
> @@ -229,7 +227,7 @@
>=20=20
>  	/* check the length */
>  	size =3D vma->vm_end - vma->vm_start;
> -	if (size > (PAGE_SIZE * dma->n_pages))
> +	if (size > (dma->n_pages << PAGE_SHIFT))
>  		return -EINVAL;
>=20=20
>  	vma->vm_ops =3D &dma_region_vm_ops;
> =3D=3D=3D=3D=3D dma.h 1.3 vs edited =3D=3D=3D=3D=3D
> --- 1.3/drivers/ieee1394/dma.h	Sat Jun 14 08:57:26 2003
> +++ edited/dma.h	Mon Feb 23 07:54:37 2004
> @@ -73,12 +73,4 @@
>     relative to the beginning of the dma_region */
>  dma_addr_t dma_region_offset_to_bus(struct dma_region *dma, unsigned lon=
g offset);
>=20=20
> -/* round up a number of bytes to be a multiple of the PAGE_SIZE */
> -static inline unsigned long round_up_to_page(unsigned long len)
> -{
> -	if (len % PAGE_SIZE)
> -		len +=3D PAGE_SIZE - (len % PAGE_SIZE);
> -	return len;
> -}
> -
>  #endif /* IEEE1394_DMA_H */
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





