Subject: Re: Kernel oops allocating DMA memory space
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20040223123851.GA4407@phunnypharm.org>
References: <1077529135.476.16.camel@spiff>
	 <20040223123851.GA4407@phunnypharm.org>
Message-Id: <1077544611.449.16.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 06:05:10 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Ben,

On Mon, 2004-02-23 at 13:38, Ben Collins wrote:=20
> On Mon, Feb 23, 2004 at 10:38:56AM +0100, Damien Douxchamps wrote:
> > Hi all,
> >=20
> > As recently reported by Johann Schoonees, the kernel crashes when trying
> > to allocate large DMA regions. This typically happens with high-res
> > cameras and can be reproduced.
> >=20
> > So far I've narrowed the problem to dma.c, dma_region_alloc, around line
> > 88: the allocation
> >=20
> > dma->sglist =3D kmalloc(dma->n_pages * sizeof(struct scatterlist),
> > GFP_KERNEL);
> >=20
> > fails when the number of DMA pages "dma->n_pages" is over 8192. On my
> > machine the DMA page size is 4KB, which means the DMA buffer size limit
> > is 33.554.432 bytes =3D=3D 32768 KB =3D=3D 32 MB. Does this limit sounds
> > familiar to anyone?
>=20
> Yeah, but this kmalloc shouldn't fail. The struct scatterlist is only
> less than 32 bytes on the architectures I looked at. So even if n_pages
> is 8192, that's less than 256k for this kmalloc().

Sorry, I was confused. You're right, it should not fail here (no 32MB
issue at this point).

> Are you sure it isn't the vmalloc_32() that fails?
>=20
> I'm thinking that dma_region_alloc should memset() the *dma to zero
> before starting, else dma_region_free() might not work correctly.

... but it still fails allocating dma->sglist: dma->sglist is zero after
the call and a jump is performed to the error section at the end of the
function. At least that's what my "printk" debug tells me.=20

> > Also, there is no message in the kernel log the DMA region allocation
> > fails (strange: there is a printk around line 91...). Following the
> > error procedure of the function, "dma_region_free()" is called and exits
> > successfully. The kernel seems to hang when the function returns.=20
>=20
> I think you need to redo your tests to make sure you are seeing what you
> think you are.

I did some more checks and got some more information: dma_region_alloc()
returns properly, but free_dma_iso_ctx() fails in video1394.c (around
line 223). Going into the latter function, I checked that it dies=20
executing "list_del(&d->link);" (+/- line 188). I just don't know what
this list_del function is.

Damien


--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




