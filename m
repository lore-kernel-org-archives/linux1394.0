Date: Fri, 24 Sep 2021 05:47:47 -0700
From: Kees Cook <keescook@chromium.org>
Subject: Re: [PATCH][next] firewire: cdev: Fix function cast error
In-Reply-To: <20210924105733.GA78013@embeddedor>
References: <20210924105733.GA78013@embeddedor>
Message-ID: <5BB921B7-9D3C-460F-98D1-F277D31DC849@chromium.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org



On=20September=2024,=202021=203:57:33=20AM=20PDT,=20"Gustavo=20A.=20R.=20Si=
lva"=20<gustavoars@kernel.org>=20wrote:
>Fix=20the=20following=20function=20cast=20error=20when=20building=20with
>-Wcast-function-type:
>
>drivers/firewire/core-cdev.c:=20In=20function=20=E2=80=98ioctl_create_iso_=
context=E2=80=99:
>drivers/firewire/core-cdev.c:985:8:=20error:=20cast=20between=20incompatib=
le=20function=20types=20from=20=E2=80=98void=20(*)(struct=20fw_iso_context=
=20*,=20dma_addr_t,=20=20void=20*)=E2=80=99=20{aka=20=E2=80=98void=20(*)(st=
ruct=20fw_iso_context=20*,=20long=20long=20unsigned=20int,=20=20void=20*)=
=E2=80=99}=20to=20=E2=80=98void=20(*)(struct=20fw_iso_context=20*,=20u32,=
=20=20size_t,=20=20void=20*,=20void=20*)=E2=80=99=20{aka=20=E2=80=98void=20=
(*)(struct=20fw_iso_context=20*,=20unsigned=20int,=20=20long=20unsigned=20i=
nt,=20=20void=20*,=20void=20*)=E2=80=99}=20[-Werror=3Dcast-function-type]
>=20=20985=20|=20=20=20cb=20=3D=20(fw_iso_callback_t)iso_mc_callback;
>=20=20=20=20=20=20|=20=20=20=20=20=20=20=20^
>cc1:=20all=20warnings=20being=20treated=20as=20errors
>
>This=20helps=20with=20the=20ongoing=20efforts=20to=20globally=20enable=20-=
Wcast-function-type,
>so=20when=20Control=20Flow=20Integrity=20checking=20lands=20in=20the=20ker=
nel,=20incompatible
>function=20type=20casting=20doesn't=20interfere=20with=20it.
>
>Link:=20https://github.com/KSPP/linux/issues/20
>Link:=20https://github.com/KSPP/linux/issues/102
>Signed-off-by:=20Gustavo=20A.=20R.=20Silva=20<gustavoars@kernel.org>

I=20thought=20this=20looked=20familiar...

https://lore.kernel.org/lkml/20200530090839.7895-1-oscar.carter@gmx.com/

I=20think=20someone=20just=20needs=20to=20pick=20this=20up=20since=20it=20g=
ot=20past=20review,=20etc.

-Kees


>---
>=20drivers/firewire/core-cdev.c=20|=2013=20++++++++-----
>=201=20file=20changed,=208=20insertions(+),=205=20deletions(-)
>
>diff=20--git=20a/drivers/firewire/core-cdev.c=20b/drivers/firewire/core-cd=
ev.c
>index=20fb6c651214f3..fd2923599667=20100644
>---=20a/drivers/firewire/core-cdev.c
>+++=20b/drivers/firewire/core-cdev.c
>@@=20-957,7=20+957,10=20@@=20static=20int=20ioctl_create_iso_context(struc=
t=20client=20*client,=20union=20ioctl_arg=20*arg)
>=20{
>=20=09struct=20fw_cdev_create_iso_context=20*a=20=3D=20&arg->create_iso_co=
ntext;
>=20=09struct=20fw_iso_context=20*context;
>-=09fw_iso_callback_t=20cb;
>+=09union=20callback=20{
>+=09=09fw_iso_callback_t=20sc;
>+=09=09fw_iso_mc_callback_t=20mc;
>+=09}=20cb;
>=20=09int=20ret;
>=20
>=20=09BUILD_BUG_ON(FW_CDEV_ISO_CONTEXT_TRANSMIT=20!=3D=20FW_ISO_CONTEXT_TR=
ANSMIT=20||
>@@=20-970,7=20+973,7=20@@=20static=20int=20ioctl_create_iso_context(struct=
=20client=20*client,=20union=20ioctl_arg=20*arg)
>=20=09=09if=20(a->speed=20>=20SCODE_3200=20||=20a->channel=20>=2063)
>=20=09=09=09return=20-EINVAL;
>=20
>-=09=09cb=20=3D=20iso_callback;
>+=09=09cb.sc=20=3D=20iso_callback;
>=20=09=09break;
>=20
>=20=09case=20FW_ISO_CONTEXT_RECEIVE:
>@@=20-978,11=20+981,11=20@@=20static=20int=20ioctl_create_iso_context(stru=
ct=20client=20*client,=20union=20ioctl_arg=20*arg)
>=20=09=09=20=20=20=20a->channel=20>=2063)
>=20=09=09=09return=20-EINVAL;
>=20
>-=09=09cb=20=3D=20iso_callback;
>+=09=09cb.sc=20=3D=20iso_callback;
>=20=09=09break;
>=20
>=20=09case=20FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
>-=09=09cb=20=3D=20(fw_iso_callback_t)iso_mc_callback;
>+=09=09cb.mc=20=3D=20iso_mc_callback;
>=20=09=09break;
>=20
>=20=09default:
>@@=20-990,7=20+993,7=20@@=20static=20int=20ioctl_create_iso_context(struct=
=20client=20*client,=20union=20ioctl_arg=20*arg)
>=20=09}
>=20
>=20=09context=20=3D=20fw_iso_context_create(client->device->card,=20a->typ=
e,
>-=09=09=09a->channel,=20a->speed,=20a->header_size,=20cb,=20client);
>+=09=09=09a->channel,=20a->speed,=20a->header_size,=20cb.sc,=20client);
>=20=09if=20(IS_ERR(context))
>=20=09=09return=20PTR_ERR(context);
>=20=09if=20(client->version=20<=20FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW)



