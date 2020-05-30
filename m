From: Oscar Carter <oscar.carter@gmx.com>
Subject: [PATCH v3] firewire: Remove function callback casts
Date: Sat, 30 May 2020 11:08:39 +0200
Message-Id: <20200530090839.7895-1-oscar.carter@gmx.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kees Cook <keescook@chromium.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: kernel-hardening@lists.openwall.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Oscar Carter <oscar.carter@gmx.com>

In=201394=20OHCI=20specification,=20Isochronous=20Receive=20DMA=20context=
=20has=20several
modes.=20One=20of=20mode=20is=20'BufferFill'=20and=20Linux=20FireWire=20sta=
ck=20uses=20it=20to
receive=20isochronous=20packets=20for=20multiple=20isochronous=20channel=20=
as
FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL.

The=20mode=20is=20not=20used=20by=20in-kernel=20driver,=20while=20it's=20av=
ailable=20for
userspace.=20The=20character=20device=20driver=20in=20firewire-core=20inclu=
des
cast=20of=20function=20callback=20for=20the=20mode=20since=20the=20type=20o=
f=20callback
function=20is=20different=20from=20the=20other=20modes.=20The=20case=20is=
=20inconvenient
to=20effort=20of=20Control=20Flow=20Integrity=20builds=20due=20to
-Wcast-function-type=20warning.

This=20commit=20removes=20the=20cast.=20A=20static=20helper=20function=20is=
=20newly=20added
to=20initialize=20isochronous=20context=20for=20the=20mode.=20The=20helper=
=20function
arranges=20isochronous=20context=20to=20assign=20specific=20callback=20func=
tion
after=20call=20of=20existent=20kernel=20API.=20It's=20noticeable=20that=20t=
he=20number=20of
isochronous=20channel,=20speed,=20and=20the=20size=20of=20header=20are=20no=
t=20required=20for
the=20mode.=20The=20helper=20function=20is=20used=20for=20the=20mode=20by=
=20character=20device
driver=20instead=20of=20direct=20call=20of=20existent=20kernel=20API.

The=20same=20goal=20can=20be=20achieved=20(in=20the=20ioctl_create_iso_cont=
ext=20function)
without=20this=20helper=20function=20as=20follows:
-=20Call=20the=20fw_iso_context_create=20function=20passing=20NULL=20to=20t=
he=20callback
=20=20parameter.
-=20Then=20setting=20the=20context->callback.sc=20or=20context->callback.mc
=20=20variables=20based=20on=20the=20a->type=20value.

However=20using=20the=20helper=20function=20created=20in=20this=20patch=20m=
akes=20code=20more
clear=20and=20declarative.=20This=20way=20avoid=20the=20call=20to=20a=20fun=
ction=20with=20one
purpose=20to=20achieved=20another=20one.

Co-developed-by:=20Takashi=20Sakamoto=20<o-takashi@sakamocchi.jp>
Signed-off-by:=20Takashi=20Sakamoto=20<o-takashi@sakamocchi.jp>
Co-developed-by:=20Stefan=20Richter=20<stefanr@s5r6.in-berlin.de>
Signed-off-by:=20Stefan=20Richter=20<stefanr@s5r6.in-berlin.de>
Signed-off-by:=20Oscar=20Carter=20<oscar.carter@gmx.com>
---
Hi,

this=20is=20another=20proposal=20to=20achieved=20the=20goal=20of=20remove=
=20function=20callback
cast=20start=20by=20me=20with=20the=20first=20[1]=20and=20second=20[2]=20ve=
rsions,=20and=20followed
by=20the=20work=20of=20Takashi=20Sakamoto=20with=20his=20first=20[3]=20and=
=20second=20[4]=20versions,
and=20the=20code=20of=20Stefan=20Richter=20[5].

The=20purpose=20of=20this=20third=20version=20is=20to=20put=20together=20al=
l=20the=20work=20done
until=20now=20following=20the=20comments=20of=20all=20reviewed=20patches.

I've=20added=20the=20"Co-developed-by"=20and=20"Signed-off-by"=20tags=20to=
=20give=20credit=20to
Takashi=20Sakamoto=20and=20Stefan=20Richter=20if=20there=20are=20no=20objec=
tions.

Changelog=20v1->v2
-Set=20explicity=20to=20NULL=20the=20"ctx->callback.sc"=20variable=20and=20=
return=20an=20error
=20code=20in=20"fw_iso_context_create"=20function=20if=20both=20callback=20=
parameters=20are
=20NULL=20as=20Lev=20R.=20Oshvang=20suggested.
-Modify=20the=20commit=20changelog=20accordingly.

Changelog=20v2->v3
-Put=20togeher=20all=20the=20work=20done=20in=20different=20patches=20by=20=
different=20authors.
-Modify=20the=20previous=20work=20following=20the=20comments=20in=20the=20r=
eviewed=20patches.

[1]=20https://lore.kernel.org/lkml/20200516173934.31527-1-oscar.carter@gmx.=
com/
[2]=20https://lore.kernel.org/lkml/20200519173425.4724-1-oscar.carter@gmx.c=
om/
[3]=20https://lore.kernel.org/lkml/20200520064726.31838-1-o-takashi@sakamoc=
chi.jp/
[4]=20https://lore.kernel.org/lkml/20200524132048.243223-1-o-takashi@sakamo=
cchi.jp/
[5]=20https://lore.kernel.org/lkml/20200525015532.0055f9df@kant/

=20drivers/firewire/core-cdev.c=20|=2032=20++++++++++++++++++++++++++------
=20include/linux/firewire.h=20=20=20=20=20|=2011=20+++++++----
=202=20files=20changed,=2033=20insertions(+),=2010=20deletions(-)

diff=20--git=20a/drivers/firewire/core-cdev.c=20b/drivers/firewire/core-cde=
v.c
index=206e291d8f3a27..f7212331f245=20100644
---=20a/drivers/firewire/core-cdev.c
+++=20b/drivers/firewire/core-cdev.c
@@=20-10,6=20+10,7=20@@
=20#include=20<linux/delay.h>
=20#include=20<linux/device.h>
=20#include=20<linux/dma-mapping.h>
+#include=20<linux/err.h>
=20#include=20<linux/errno.h>
=20#include=20<linux/firewire.h>
=20#include=20<linux/firewire-cdev.h>
@@=20-953,11=20+954,25=20@@=20static=20enum=20dma_data_direction=20iso_dma_=
direction(struct=20fw_iso_context=20*context)
=20=09=09=09return=20DMA_FROM_DEVICE;
=20}

+static=20struct=20fw_iso_context=20*fw_iso_mc_context_create(struct=20fw_c=
ard=20*card,
+=09=09=09=09=09=09fw_iso_mc_callback_t=20callback,
+=09=09=09=09=09=09void=20*callback_data)
+{
+=09struct=20fw_iso_context=20*ctx;
+
+=09ctx=20=3D=20fw_iso_context_create(card,=20FW_ISO_CONTEXT_RECEIVE_MULTIC=
HANNEL,
+=09=09=09=09=20=20=20=200,=200,=200,=20NULL,=20callback_data);
+=09if=20(!IS_ERR(ctx))
+=09=09ctx->callback.mc=20=3D=20callback;
+
+=09return=20ctx;
+}
+
=20static=20int=20ioctl_create_iso_context(struct=20client=20*client,=20uni=
on=20ioctl_arg=20*arg)
=20{
=20=09struct=20fw_cdev_create_iso_context=20*a=20=3D=20&arg->create_iso_con=
text;
=20=09struct=20fw_iso_context=20*context;
-=09fw_iso_callback_t=20cb;
+=09union=20fw_iso_callback=20cb;
=20=09int=20ret;

=20=09BUILD_BUG_ON(FW_CDEV_ISO_CONTEXT_TRANSMIT=20!=3D=20FW_ISO_CONTEXT_TRA=
NSMIT=20||
@@=20-970,7=20+985,7=20@@=20static=20int=20ioctl_create_iso_context(struct=
=20client=20*client,=20union=20ioctl_arg=20*arg)
=20=09=09if=20(a->speed=20>=20SCODE_3200=20||=20a->channel=20>=2063)
=20=09=09=09return=20-EINVAL;

-=09=09cb=20=3D=20iso_callback;
+=09=09cb.sc=20=3D=20iso_callback;
=20=09=09break;

=20=09case=20FW_ISO_CONTEXT_RECEIVE:
@@=20-978,19=20+993,24=20@@=20static=20int=20ioctl_create_iso_context(struc=
t=20client=20*client,=20union=20ioctl_arg=20*arg)
=20=09=09=20=20=20=20a->channel=20>=2063)
=20=09=09=09return=20-EINVAL;

-=09=09cb=20=3D=20iso_callback;
+=09=09cb.sc=20=3D=20iso_callback;
=20=09=09break;

=20=09case=20FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
-=09=09cb=20=3D=20(fw_iso_callback_t)iso_mc_callback;
+=09=09cb.mc=20=3D=20iso_mc_callback;
=20=09=09break;

=20=09default:
=20=09=09return=20-EINVAL;
=20=09}

-=09context=20=3D=20fw_iso_context_create(client->device->card,=20a->type,
-=09=09=09a->channel,=20a->speed,=20a->header_size,=20cb,=20client);
+=09if=20(a->type=20=3D=3D=20FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL)
+=09=09context=20=3D=20fw_iso_mc_context_create(client->device->card,=20cb.=
mc,
+=09=09=09=09=09=09=20=20=20client);
+=09else
+=09=09context=20=3D=20fw_iso_context_create(client->device->card,=20a->typ=
e,
+=09=09=09=09=09=09a->channel,=20a->speed,
+=09=09=09=09=09=09a->header_size,=20cb.sc,=20client);
=20=09if=20(IS_ERR(context))
=20=09=09return=20PTR_ERR(context);
=20=09if=20(client->version=20<=20FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW)
diff=20--git=20a/include/linux/firewire.h=20b/include/linux/firewire.h
index=20aec8f30ab200..07967a450eaa=20100644
---=20a/include/linux/firewire.h
+++=20b/include/linux/firewire.h
@@=20-436,6=20+436,12=20@@=20typedef=20void=20(*fw_iso_callback_t)(struct=
=20fw_iso_context=20*context,
=20=09=09=09=09=20=20void=20*header,=20void=20*data);
=20typedef=20void=20(*fw_iso_mc_callback_t)(struct=20fw_iso_context=20*cont=
ext,
=20=09=09=09=09=20=20=20=20=20dma_addr_t=20completed,=20void=20*data);
+
+union=20fw_iso_callback=20{
+=09fw_iso_callback_t=20sc;
+=09fw_iso_mc_callback_t=20mc;
+};
+
=20struct=20fw_iso_context=20{
=20=09struct=20fw_card=20*card;
=20=09int=20type;
@@=20-443,10=20+449,7=20@@=20struct=20fw_iso_context=20{
=20=09int=20speed;
=20=09bool=20drop_overflow_headers;
=20=09size_t=20header_size;
-=09union=20{
-=09=09fw_iso_callback_t=20sc;
-=09=09fw_iso_mc_callback_t=20mc;
-=09}=20callback;
+=09union=20fw_iso_callback=20callback;
=20=09void=20*callback_data;
=20};

--
2.20.1




