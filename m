MIME-Version: 1.0
In-Reply-To: <tkrat.f46f5cba7bb5dd9f@s5r6.in-berlin.de>
References: <3e03d4060902231447r1df9f8d0pe65a50773af7fa67@mail.gmail.com>
	<tkrat.8a312fdd39ad20b6@s5r6.in-berlin.de>
	<tkrat.f46f5cba7bb5dd9f@s5r6.in-berlin.de>
Date: Tue, 24 Feb 2009 18:50:40 +0100
Message-ID: <3e03d4060902240950i15b5b02cy966faaf3596e3295@mail.gmail.com>
Subject: Re: [PATCH update] firedtv: dvb_frontend_info for FireDTV S2, fix 
	"frequency limits undefined" error
From: Beat Michel Liechti <bml303@gmail.com>
Content-Type: multipart/alternative; boundary=0015174be030ef8c450463adc134
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Henrik Kurelid <henrik@kurelid.se>, Ben Backx <ben@bbackx.com>, linux-media@vger.kernel.org

--0015174be030ef8c450463adc134
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi Stefan,

Sure, that's fine, it does not make a difference. I got it wrong about the
FEC_AUTO... Thanks!

Cheerio,

Beat

On Tue, Feb 24, 2009 at 3:52 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de>wrote:

> From: Beat Michel Liechti <bml303@gmail.com>
>
> I found that the function fdtv_frontend_init in the file firedtv-fe.c was
> missing a case for FIREDTV_DVB_S2 which resulted in "frequency limits
> undefined" errors in syslog.
>
> Signed-off-by: Beat Michel Liechti <bml303@gmail.com>
>
> Change by Stefan R: combine it with case case FIREDTV_DVB_S as
> originally suggested by Beat Michel.  This enables FE_CAN_FEC_AUTO also
> for FireDTV-S2 devices which is possible as long as only DVB-S channels
> are used.  FE_CAN_FEC_AUTO would be wrong for DVB-S2 channels, but those
> cannot be used yet since the driver is not yet converted to S2API.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> If you don't mind, I commit this for now (want to send a mainline pull
> request later today) and we work out any remaining loose DVB-S2 ends
> from there.
>
>  drivers/media/dvb/firewire/firedtv-fe.c |    1 +
>  1 file changed, 1 insertion(+)
>
> Index: linux/drivers/media/dvb/firewire/firedtv-fe.c
> ===================================================================
> --- linux.orig/drivers/media/dvb/firewire/firedtv-fe.c
> +++ linux/drivers/media/dvb/firewire/firedtv-fe.c
> @@ -185,6 +185,7 @@ void fdtv_frontend_init(struct firedtv *
>
>        switch (fdtv->type) {
>        case FIREDTV_DVB_S:
> +       case FIREDTV_DVB_S2:
>                fi->type                = FE_QPSK;
>
>                fi->frequency_min       = 950000;
>
> --
> Stefan Richter
> -=====-==--= --=- ==---
> http://arcgraph.de/sr/
>
>

--0015174be030ef8c450463adc134
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

Hi=20Stefan,=20<br><br>Sure,=20that&#39;s=20fine,=20it=20does=20not=20make=
=20a=20difference.=20I=20got=20it=20wrong=20about=20the=20FEC_AUTO...=20Tha=
nks!<br><br>Cheerio,=20<br><br>Beat<br><br><div=20class=3D"gmail_quote">On=
=20Tue,=20Feb=2024,=202009=20at=203:52=20PM,=20Stefan=20Richter=20<span=20d=
ir=3D"ltr">&lt;<a=20href=3D"mailto:stefanr@s5r6.in-berlin.de">stefanr@s5r6.=
in-berlin.de</a>&gt;</span>=20wrote:<br>
<blockquote=20class=3D"gmail_quote"=20style=3D"border-left:=201px=20solid=
=20rgb(204,=20204,=20204);=20margin:=200pt=200pt=200pt=200.8ex;=20padding-l=
eft:=201ex;">From:=20Beat=20Michel=20Liechti=20&lt;<a=20href=3D"mailto:bml3=
03@gmail.com">bml303@gmail.com</a>&gt;<br>

<br>
I=20found=20that=20the=20function=20fdtv_frontend_init=20in=20the=20file=20=
firedtv-fe.c=20was<br>
missing=20a=20case=20for=20FIREDTV_DVB_S2=20which=20resulted=20in=20&quot;f=
requency=20limits<br>
undefined&quot;=20errors=20in=20syslog.<br>
<br>
Signed-off-by:=20Beat=20Michel=20Liechti=20&lt;<a=20href=3D"mailto:bml303@g=
mail.com">bml303@gmail.com</a>&gt;<br>
<br>
Change=20by=20Stefan=20R:=20combine=20it=20with=20case=20case=20FIREDTV_DVB=
_S=20as<br>
originally=20suggested=20by=20Beat=20Michel.=20=A0This=20enables=20FE_CAN_F=
EC_AUTO=20also<br>
for=20FireDTV-S2=20devices=20which=20is=20possible=20as=20long=20as=20only=
=20DVB-S=20channels<br>
are=20used.=20=A0FE_CAN_FEC_AUTO=20would=20be=20wrong=20for=20DVB-S2=20chan=
nels,=20but=20those<br>
cannot=20be=20used=20yet=20since=20the=20driver=20is=20not=20yet=20converte=
d=20to=20S2API.<br>
<br>
Signed-off-by:=20Stefan=20Richter=20&lt;<a=20href=3D"mailto:stefanr@s5r6.in=
-berlin.de">stefanr@s5r6.in-berlin.de</a>&gt;<br>
---<br>
<br>
If=20you=20don&#39;t=20mind,=20I=20commit=20this=20for=20now=20(want=20to=
=20send=20a=20mainline=20pull<br>
request=20later=20today)=20and=20we=20work=20out=20any=20remaining=20loose=
=20DVB-S2=20ends<br>
from=20there.<br>
<br>
=A0drivers/media/dvb/firewire/firedtv-fe.c=20|=20=A0=20=A01=20+<br>
=A01=20file=20changed,=201=20insertion(+)<br>
<br>
Index:=20linux/drivers/media/dvb/firewire/firedtv-fe.c<br>
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
---=20linux.orig/drivers/media/dvb/firewire/firedtv-fe.c<br>
+++=20linux/drivers/media/dvb/firewire/firedtv-fe.c<br>
@@=20-185,6=20+185,7=20@@=20void=20fdtv_frontend_init(struct=20firedtv=20*<=
br>
<br>
=20=A0=20=A0=20=A0=20=A0switch=20(fdtv-&gt;type)=20{<br>
=20=A0=20=A0=20=A0=20=A0case=20FIREDTV_DVB_S:<br>
+=20=A0=20=A0=20=A0=20case=20FIREDTV_DVB_S2:<br>
=20=A0=20=A0=20=A0=20=A0=20=A0=20=A0=20=A0=20=A0fi-&gt;type=20=A0=20=A0=20=
=A0=20=A0=20=A0=20=A0=20=A0=20=A0=3D=20FE_QPSK;<br>
<br>
=20=A0=20=A0=20=A0=20=A0=20=A0=20=A0=20=A0=20=A0fi-&gt;frequency_min=20=A0=
=20=A0=20=A0=20=3D=20950000;<br>
<font=20color=3D"#888888"><br>
--<br>
Stefan=20Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D--=3D=20--=3D-=20=3D=3D---<br>
<a=20href=3D"http://arcgraph.de/sr/"=20target=3D"_blank">http://arcgraph.de=
/sr/</a><br>
<br>
</font></blockquote></div><br>

--0015174be030ef8c450463adc134--



