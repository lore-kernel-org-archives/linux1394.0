From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <20031112054416.A674@morpheus>
References: <29678.1068465179@www22.gmx.net>
Mime-Version: 1.0
In-Reply-To: <29678.1068465179@www22.gmx.net>; from a.neundorf-work@gmx.net on Mon, Nov 10, 2003 at 12:52:59PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 12 02:45:05 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi Alex - The patch looks good. I'd say go ahead and apply it.

Regards,
Dan

* Alexander Neundorf (a.neundorf-work@gmx.net) wrote:
> Hi,=20
>=20=20
> attached are patches against current libraw1394, kernel 2.6 and 2.4 ieee1=
394
>=20
> branches.=20
>=20=20
> They change the following:=20
>=20=20=20=20=20
> -raw1394_iso_recv_init() has an additional parameter  enum=20
>  raw1394_iso_dma_recv_mode mode.=20=20=20
>  This can be set either to  RAW1394_DMA_DEFAULT,=20=20
> RAW1394_DMA_OHCI_BUFFERFILL or=20=20
>  RAW1394_DMA_OHCI_PACKET_PER_BUFFER.=20=20
> So the dma mode is no longer implicitely determined via=20=20=20
>  irq_interval. I.e. now it is possible to use PACKET_PER_BUFFER mode=20
> together with irq_intervals > 1.=20=20=20
>  In my case this lead to a huge performance improvement, now I always=20
> receive all iso packets in this mode on my PIII/450 128 MB, even under he=
avy
>=20
> system load.=20
>=20=20=20=20=20
> -it fixes the calculation of block_irq_interval.=20=20=20=20
>  Before my change it was always set to 1, no matter which value irq_inter=
val
>=20
>  had. Now block_irq_interval is set to the value corresponding to
> irq_interval or=20
> at most 1/4 of the whole buffer set (e.g. 1000 buffers ->=20=20
> block_irq_interval at=20
> most 250)=20=20=20
>=20=20
> I use these patches since  several months without problems, I posted them
> first=20
> here in june I think.=20
> One backdraw is that the raw1394_iso_recv_init() call now takes an
> additional=20
> parameter, i.e. this change isn't source compatibel.=20
> For me this patch is *really* required, without it I don't receive all iso
> packets=20
> from the camera, the last packets are lost.=20
>=20=20
> Please consider applying the patches (probably except 2.4 branch)=20
>=20=20
> Bye=20
> Alex=20
>=20=20
>=20=20
>=20
> --=20
> NEU F=DCR ALLE - GMX MediaCenter - f=FCr Fotos, Musik, Dateien...
> Fotoalbum, File Sharing, MMS, Multimedia-Gru=DF, GMX FotoService
>=20
> Jetzt kostenlos anmelden unter http://www.gmx.net
>=20
> +++ GMX - die erste Adresse f=FCr Mail, Message, More! +++






