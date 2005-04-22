From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [patch] rawiso buffer leak
Message-ID: <20050422153605.GE1111@conscoop.ottawa.on.ca>
References: <EDA0386667E99A4CAC673109B023D2B65E1275@exnswn2-syd.nexus.csiro.au>
Mime-Version: 1.0
In-Reply-To: <EDA0386667E99A4CAC673109B023D2B65E1275@exnswn2-syd.nexus.csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 22 08:38:27 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 06, 2005 at 03:03:32PM +1000, Keith.Bengston@csiro.au wrote:
> [...]

> The approach taken in the patch is to accumulate the number of bytes
> in the dropped packets, then when the receive packet queue is empty,
> which at some point it must be, to release the memory by pretending it
> is one big packet. This releases the memory later than a more involved
> scheme might, but it avoids lists or queues to track the dropped

I like this approach.  A more involved approach would require more
memory and CPU to deal with what is hopefully a fairly rare situation.

> packets. A complication with the implementation is that the current
> OHCI routines know about the ISO packet header/status quadlet sizes,
> and only tells the iso layer about the payload size. With the approach
> described above it is necessary for the iso layer to know the real
> packet size, as well as the payload size. So the patch is bigger than
> it would otherwise be. There is probably a better way.

I'm not convinced you've got this part right.
ohci_iso_recv_bufferfill_release computes the total length (in the local
variable len) as:

total_len =3D len + (4 - (len % 4)) + 8;

You compute it in ohci_iso_recv_bufferfill_parse as:

total_len =3D len + 8;

and use it as-is in ohci_iso_recv_bufferfill_release, among other
places.  Is this correct?  What happened to the padding?


Sorry for taking so long to review this patch...

Jody

>=20
> To test this patch by generating overflow on your system quickly, define =
the buffer size small in your application's call to libraw1394/raw1394_iso_=
recv_init(), and disconnect the video to your capture card while capturing.=
 If the card is like mine, it will generate about 1 second's worth of empty=
 ISO packets before realising the video feed is gone, and the multitude of =
short packets, packed into a single kernel memory block, will be processed =
all at once and will overflow the receive buffer. If you reconnect the vide=
o feed, you will get no more captured video, because the buffers have leake=
d their entire memory allocation. Sometimes you need to disconnect the vide=
o a couple of times to leak enough memory to stop the capture.
>=20
> -Keith
>
> diff -Naur ieee1394orig/iso.c ieee1394/iso.c
> --- ieee1394orig/iso.c  2005-03-17 15:49:42.000000000 +1100
> +++ ieee1394/iso.c      2005-03-17 16:19:20.000000000 +1100
> @@ -106,6 +106,7 @@
>         }
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>         atomic_set(&iso->overflows, 0);
> +       iso->bytes_discarded =3D 0;
>         iso->flags =3D 0;
>         iso->prebuffer =3D 0;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
> @@ -395,7 +396,7 @@
>  }
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>  void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16 len,
> -                             u16 cycle, u8 channel, u8 tag, u8 sy)
> +                             u16 total_len, u16 cycle, u8 channel, u8 ta=
g, u8 sy)
>  {
>         unsigned long flags;
>         spin_lock_irqsave(&iso->lock, flags);
> @@ -403,10 +404,13 @@
>         if (iso->n_ready_packets =3D=3D iso->buf_packets) {
>                 /* overflow! */
>                 atomic_inc(&iso->overflows);
> +               /* Record size of this discarded packet */
> +               iso->bytes_discarded +=3D total_len;
>         } else {
>                 struct hpsb_iso_packet_info *info =3D &iso->infos[iso->pk=
t_dma];
>                 info->offset =3D offset;
>                 info->len =3D len;
> +               info->total_len =3D total_len;
>                 info->cycle =3D cycle;
>                 info->channel =3D channel;
>                 info->tag =3D tag;
> @@ -437,6 +441,17 @@
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>                 iso->first_packet =3D (iso->first_packet+1) % iso->buf_pa=
ckets;
>                 iso->n_ready_packets--;
> +
> +               /* release memory from packets discarded when queue was f=
ull  */
> +               if(iso->n_ready_packets =3D=3D 0){ /* Release only after =
all prior packets handled */
> +                       if(iso->bytes_discarded !=3D 0){
> +                               struct hpsb_iso_packet_info inf;
> +                               inf.total_len =3D iso->bytes_discarded;
> +                               iso->host->driver->isoctl(iso, RECV_RELEA=
SE
> +                                                       , (unsigned long)=
 &inf);
> +                               iso->bytes_discarded =3D 0;
> +                       }
> +               }
>         }
>         spin_unlock_irqrestore(&iso->lock, flags);
>         return rv;
> diff -Naur ieee1394orig/iso.h ieee1394/iso.h
> --- ieee1394orig/iso.h  2005-03-17 15:49:42.000000000 +1100
> +++ ieee1394/iso.h      2005-03-17 15:49:55.000000000 +1100
> @@ -38,6 +38,9 @@
>         /* length of the data payload, in bytes (not including the isochr=
onous header) */
>         __u16 len;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
> +       /* length in bytes of the packet including header/trailer */
> +       __u16 total_len;
> +
>         /* (recv only) the cycle number (mod 8000) on which the packet wa=
s received */
>         __u16 cycle;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
> @@ -111,6 +114,9 @@
>         /* how many times the buffer has overflowed or underflowed */
>         atomic_t overflows;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
> +       /* Current number of bytes lost in discarded packets */
> +       int bytes_discarded;
> +
>         /* private flags to track initialization progress */
>  #define HPSB_ISO_DRIVER_INIT     (1<<0)
>  #define HPSB_ISO_DRIVER_STARTED  (1<<1)
> @@ -193,7 +199,7 @@
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>  /* call after a packet has been received (interrupt context OK) */
>  void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16 len,
> -                             u16 cycle, u8 channel, u8 tag, u8 sy);
> +                             u16 total_len, u16 cycle, u8 channel, u8 ta=
g, u8 sy);
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>  /* call to wake waiting processes after buffer space has opened up. */
>  void hpsb_iso_wake(struct hpsb_iso *iso);
> diff -Naur ieee1394orig/ohci1394.c ieee1394/ohci1394.c
> --- ieee1394orig/ohci1394.c     2005-03-17 15:49:42.000000000 +1100
> +++ ieee1394/ohci1394.c 2005-03-17 16:52:32.514559150 +1100
> @@ -1549,6 +1549,9 @@
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>         struct dma_cmd *next =3D &recv->block[next_i];
>         struct dma_cmd *prev =3D &recv->block[prev_i];
> +
> +       if( (block < 0) || (block > recv->nblocks)) /* ignore out-of-rang=
e requests */
> +               return;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>         /* 'next' becomes the new end of the DMA chain,
>            so disable branch and enable interrupt */
> @@ -1576,19 +1579,8 @@
>  static void ohci_iso_recv_bufferfill_release(struct ohci_iso_recv *recv,
>                                              struct hpsb_iso_packet_info =
*info)
>  {
> -       int len;
> -
>         /* release the memory where the packet was */
> -       len =3D info->len;
> -
> -       /* add the wasted space for padding to 4 bytes */
> -       if (len % 4)
> -               len +=3D 4 - (len % 4);
> -
> -       /* add 8 bytes for the OHCI DMA data format overhead */
> -       len +=3D 8;
> -
> -       recv->released_bytes +=3D len;
> +       recv->released_bytes +=3D info->total_len;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>         /* have we released enough memory for one block? */
>         while (recv->released_bytes > recv->buf_stride) {
> @@ -1620,7 +1612,7 @@
>                 /* note: packet layout is as shown in section 10.6.1.1 of=
 the OHCI spec */
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>                 unsigned int offset;
> -               unsigned short len, cycle;
> +               unsigned short len, cycle, total_len;
>                 unsigned char channel, tag, sy;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>                 unsigned char *p =3D iso->data_buf.kvirt;
> @@ -1675,6 +1667,7 @@
>                 if (len % 4) {
>                         recv->dma_offset +=3D 4 - (len%4);
>                 }
> +               total_len =3D len + 8; /* 8 bytes header+trailer in OHCI =
packet */
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>                 /* check for wrap-around */
>                 if (recv->dma_offset >=3D recv->buf_stride*recv->nblocks)=
 {
> @@ -1707,7 +1700,7 @@
>                         recv->dma_offset -=3D recv->buf_stride*recv->nblo=
cks;
>                 }
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
> -               hpsb_iso_packet_received(iso, offset, len, cycle, channel=
, tag, sy);
> +               hpsb_iso_packet_received(iso, offset, len, total_len, cyc=
le, channel, tag, sy);
>         }
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>         if (wake)
> @@ -1833,7 +1826,8 @@
>                         tag =3D hdr[5] >> 6;
>                         sy =3D hdr[4] & 0xF;
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
> -                       hpsb_iso_packet_received(iso, offset, packet_len,=
 cycle, channel, tag, sy);
> +                       hpsb_iso_packet_received(iso, offset, packet_len,
> +                                       recv->buf_stride, cycle, channel,=
 tag, sy);
>                 }
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
>                 /* reset the DMA descriptor */
>=20
> Signed-off-by: Keith Bengston<keith.bengston@csiro.au>
>=20
>=20
>=20
>=20
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_ide95&alloc_id=14396&op=3Dclick
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

--=20



