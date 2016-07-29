Message-ID: <1469793779.31541.4.camel@moe>
Subject: Re: [libdc] isochronous bandwidth
From: Damien Douxchamps <ddsf@douxchamps.net>
Date: Fri, 29 Jul 2016 21:02:59 +0900
In-Reply-To: <nnfe87$kt0$1@ger.gmane.org>
References: <nnfe87$kt0$1@ger.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel@lists.sourceforge.net
Cc: "Matwey V. Kornilov" <matwey.kornilov@gmail.com>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Matwey,

On Fri, 2016-07-29 at 14:21 +0300, Matwey V. Kornilov wrote:
> Hello,
>=20
> Could you recall me what happens when an application crashes after=20
> ieee1394 video stream is started?
> As far as I remember, bandwidth remains allocated and there is=20
> dc1394_reset_bus application to cope with it. Right?

IIRC with anything but a really old kernel the bandwidth is freed when
the application exits/dies/crashes. I do remember using dc1394_reset_bus
but it seems to be in previous life...

Could linux1394-devel confirm this?

--=20
Damien =E9=AB=98=E5=8E=9F Douxchamps    http://damien.douxchamps.net/




