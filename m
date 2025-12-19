MIME-Version: 1.0
Date: Fri, 19 Dec 2025 23:16:37 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
Message-Id: <f62dc6e5-12e0-414f-8a7b-0675d95938cb@app.fastmail.com>
In-Reply-To: <7ffdcfff-0f2f-4563-9051-d398f3c5c6a7@wanadoo.fr>
References: <20251216165420.38355-2-fourier.thomas@gmail.com>
 <7ffdcfff-0f2f-4563-9051-d398f3c5c6a7@wanadoo.fr>
Subject: Re: [PATCH] firewire: nosy: Fix dma_free_coherent() size
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>, Thomas Fourier <fourier.thomas@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hi,

I'm=20sorry=20to=20be=20late=20for=20reply,=20but=20I'm=20in=20travel=20and=
=20could=20not=20process=20the
reviewed=20patches=20for=20my=20tree.=20Please=20wait=20for=20the=20next=20=
weekend.

It's=20our=20misfortune=20that=20Christophe's=20first=20proposal=20has=20be=
en=20overlooked.
(The=20patch=20was=20posted=20before=202023,=20when=20I=20took=20over=20the=
=20role...)
Let=20us=20put=20it=20for=20next=20merge=20window=20to=20v6.20=20kernel.

On=20Wed,=20Dec=2017,=202025,=20at=2002:47,=20Christophe=20JAILLET=20wrote:
>=20Le=2016/12/2025=20=C3=A0=2017:54,=20Thomas=20Fourier=20a=20=C3=A9crit=
=C2=A0:
>>=20It=20looks=20like=20the=20buffer=20allocated=20and=20mapped=20in=20add=
_card()=20is=20done
>>=20with=20size=20RCV_BUFFER_SIZE=20which=20is=2016=20KB=20and=204KB.
>>=20
>>=20Fixes:=20286468210d83=20("firewire:=20new=20driver:=20nosy=20-=20IEEE=
=201394=20traffic=20sniffer")
>>=20Signed-off-by:=20Thomas=20Fourier=20<fourier.thomas@gmail.com>
>
>=20Reviewed-by:=20Christophe=20JAILLET=20<christophe.jaillet@wanadoo.fr>
>
>=20And=20for=20the=20records,=20see=20[1].
>
>=20CJ
>
>=20[1]:=20
>=20https://lore.kernel.org/lkml/20200625191554.941614-1-christophe.jaillet=
@wanadoo.fr/
>
>>=20---
>>=20=20=20drivers/firewire/nosy.c=20|=2010=20+++++-----
>>=20=20=201=20file=20changed,=205=20insertions(+),=205=20deletions(-)
>>=20
>>=20diff=20--git=20a/drivers/firewire/nosy.c=20b/drivers/firewire/nosy.c
>>=20index=20ea31ac7ac1ca..f562e82e5438=20100644
>>=20---=20a/drivers/firewire/nosy.c
>>=20+++=20b/drivers/firewire/nosy.c
>>=20@@=20-494,6=20+494,8=20@@=20irq_handler(int=20irq,=20void=20*device)
>>=20=20=20=09return=20IRQ_HANDLED;
>>=20=20=20}
>>=20=20=20
>>=20+#define=20RCV_BUFFER_SIZE=20(16=20*=201024)
>
>=20Maybe=20this=20could=20be=20moved=20at=20the=20top=20of=20the=20file=20=
when=20#define=20are=20
>=20usually=20placed.
>
>>=20+
>>=20=20=20static=20void
>>=20=20=20remove_card(struct=20pci_dev=20*dev)
>>=20=20=20{
>>=20@@=20-517,16=20+519,14=20@@=20remove_card(struct=20pci_dev=20*dev)
>>=20=20=20=09=09=09=20=20lynx->rcv_start_pcl,=20lynx->rcv_start_pcl_bus);
>>=20=20=20=09dma_free_coherent(&lynx->pci_device->dev,=20sizeof(struct=20p=
cl),
>>=20=20=20=09=09=09=20=20lynx->rcv_pcl,=20lynx->rcv_pcl_bus);
>>=20-=09dma_free_coherent(&lynx->pci_device->dev,=20PAGE_SIZE,=20lynx->rcv=
_buffer,
>>=20-=09=09=09=20=20lynx->rcv_buffer_bus);
>>=20+=09dma_free_coherent(&lynx->pci_device->dev,=20RCV_BUFFER_SIZE,
>>=20+=09=09=09=20=20lynx->rcv_buffer,=20lynx->rcv_buffer_bus);
>>=20=20=20
>>=20=20=20=09iounmap(lynx->registers);
>>=20=20=20=09pci_disable_device(dev);
>>=20=20=20=09lynx_put(lynx);
>>=20=20=20}
>>=20=20=20
>>=20-#define=20RCV_BUFFER_SIZE=20(16=20*=201024)
>>=20-
>>=20=20=20static=20int
>>=20=20=20add_card(struct=20pci_dev=20*dev,=20const=20struct=20pci_device_=
id=20*unused)
>>=20=20=20{
>>=20@@=20-680,7=20+680,7=20@@=20add_card(struct=20pci_dev=20*dev,=20const=
=20struct=20pci_device_id=20*unused)
>>=20=20=20=09=09dma_free_coherent(&lynx->pci_device->dev,=20sizeof(struct=
=20pcl),
>>=20=20=20=09=09=09=09=20=20lynx->rcv_pcl,=20lynx->rcv_pcl_bus);
>>=20=20=20=09if=20(lynx->rcv_buffer)
>>=20-=09=09dma_free_coherent(&lynx->pci_device->dev,=20PAGE_SIZE,
>>=20+=09=09dma_free_coherent(&lynx->pci_device->dev,=20RCV_BUFFER_SIZE,
>>=20=20=20=09=09=09=09=20=20lynx->rcv_buffer,=20lynx->rcv_buffer_bus);
>>=20=20=20=09iounmap(lynx->registers);


Cheers

Takashi=20Sakamoto



