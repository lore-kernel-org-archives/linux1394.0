Message-ID: <f5449760703071320n69656cacv3e49b477be218b03@mail.gmail.com>
Date: Wed, 7 Mar 2007 13:20:06 -0800
From: "Randy Coulman" <rcoulman@gmail.com>
Subject: Packet-per-buffer mode (was Re: raw1394 on juju)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_71485_32706198.1173302406641"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------=_Part_71485_32706198.1173302406641
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On 3/7/07, Kristian H=F8gsberg <krh@redhat.com> wrote:
>
> - packet-per-buffer iso receive mode; maybe I'm missing something,
>    but is this mode useful for anything?
>
>
We use this mode.  We have an application where a number of devices emit
1394 packets on a frequent, but somewhat irregular basis.  These packets are
received on a PC and processed there.  Our system is more soft-real-time
than hard-real-time, but we only have a certain amount of time to get the
data from upstream, process it, and send some additional data downstream.

It's been a while, so I don't remember all of the details, but when we used
buffer-fill mode, we had latency issues during times of low traffic because
the buffer wouldn't fill fast enough, and by the time our application saw
the data, it was too late to do what it needed to do.  Switching to
packet-per-buffer mode solved this problem for us.

Thanks,
Randy
--=20
Randy Coulman
rcoulman@gmail.com

------=_Part_71485_32706198.1173302406641
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<br><div><span=20class=3D"gmail_quote">On=203/7/07,=20<b=20class=3D"gmail_s=
endername">Kristian=20H=F8gsberg</b>=20&lt;<a=20href=3D"mailto:krh@redhat.c=
om">krh@redhat.com</a>&gt;=20wrote:</span><blockquote=20class=3D"gmail_quot=
e"=20style=3D"border-left:=201px=20solid=20rgb(204,=20204,=20204);=20margin=
:=200pt=200pt=200pt=200.8ex;=20padding-left:=201ex;">
-=20packet-per-buffer=20iso=20receive=20mode;=20maybe=20I&#39;m=20missing=
=20something,<br>&nbsp;&nbsp;=20but=20is=20this=20mode=20useful=20for=20any=
thing?<br><br></blockquote></div><br>We=20use=20this=20mode.&nbsp;=20We=20h=
ave=20an=20application=20where=20a=20number=20of=20devices=20emit=201394=20=
packets=20on=20a=20frequent,=20but=20somewhat=20irregular=20basis.&nbsp;=20=
These=20packets=20are=20received=20on=20a=20PC=20and=20processed=20there.&n=
bsp;=20Our=20system=20is=20more=20soft-real-time=20than=20hard-real-time,=
=20but=20we=20only=20have=20a=20certain=20amount=20of=20time=20to=20get=20t=
he=20data=20from=20upstream,=20process=20it,=20and=20send=20some=20addition=
al=20data=20downstream.
<br><br>It&#39;s=20been=20a=20while,=20so=20I=20don&#39;t=20remember=20all=
=20of=20the=20details,=20but=20when=20we=20used=20buffer-fill=20mode,=20we=
=20had=20latency=20issues=20during=20times=20of=20low=20traffic=20because=
=20the=20buffer=20wouldn&#39;t=20fill=20fast=20enough,=20and=20by=20the=20t=
ime=20our=20application=20saw=20the=20data,=20it=20was=20too=20late=20to=20=
do=20what=20it=20needed=20to=20do.&nbsp;=20Switching=20to=20packet-per-buff=
er=20mode=20solved=20this=20problem=20for=20us.
<br><br>Thanks,<br>Randy<br>--=20<br>Randy=20Coulman<br><a=20href=3D"mailto=
:rcoulman@gmail.com">rcoulman@gmail.com</a>

------=_Part_71485_32706198.1173302406641--



