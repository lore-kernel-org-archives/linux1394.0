Subject: Kernel oops allocating DMA memory space
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Message-Id: <1077529135.476.16.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 01:47:03 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi all,

As recently reported by Johann Schoonees, the kernel crashes when trying
to allocate large DMA regions. This typically happens with high-res
cameras and can be reproduced.

So far I've narrowed the problem to dma.c, dma_region_alloc, around line
88: the allocation

dma->sglist =3D kmalloc(dma->n_pages * sizeof(struct scatterlist),
GFP_KERNEL);

fails when the number of DMA pages "dma->n_pages" is over 8192. On my
machine the DMA page size is 4KB, which means the DMA buffer size limit
is 33.554.432 bytes =3D=3D 32768 KB =3D=3D 32 MB. Does this limit sounds
familiar to anyone?

Also, there is no message in the kernel log the DMA region allocation
fails (strange: there is a printk around line 91...). Following the
error procedure of the function, "dma_region_free()" is called and exits
successfully. The kernel seems to hang when the function returns.=20

I'm stuck at this point, let me know if you have some ideas...

Cheers,

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





