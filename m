Message-ID: <f5449760703081335n2870d125m468ff458763b4aa8@mail.gmail.com>
Date: Thu, 8 Mar 2007 13:35:08 -0800
From: "Randy Coulman" <rcoulman@gmail.com>
Subject: Re: Packet-per-buffer mode (was Re: raw1394 on juju)
In-Reply-To: <59ad55d30703081245s10f9fb6cr1c75bf838ac20226@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_84745_28365578.1173389708729"
References: <f5449760703071320n69656cacv3e49b477be218b03@mail.gmail.com>
	<59ad55d30703081245s10f9fb6cr1c75bf838ac20226@mail.gmail.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

------=_Part_84745_28365578.1173389708729
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On 3/8/07, Kristian H=F8gsberg <krh@bitplanet.net> wrote:

> Ah, cool, thanks for the feedback.  So the issue here is just getting
> an interrupt per packet received?  That can still be acheived with the
> header splitting feature of the new stack.  You can specify that the
> DMA should strip off a number of quadlets from each packet to put in a
> different buffer.  If you set it up to strip one quadlet and then
> provide a one-quadlet buffer for the header, that descriptor will
> complete after receiving one packet.  If you set the interrupt flag,
> then that packet will fire an interrupt.  I could probably implement
> the rawiso API without kernel side changes this way.  Do you think
> that would work for you?


I'm not familiar with the inner workings of this stuff, but it sounds like
this would work.  We know that our incoming packets are a fixed size, so it
sounds like we could set it up to interrupt us every time one packet comes
in.  That should be what we're looking for.

Thanks,
Randy
--=20
Randy Coulman
rcoulman@gmail.com

------=_Part_84745_28365578.1173389708729
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<br><div><span=20class=3D"gmail_quote">On=203/8/07,=20<b=20class=3D"gmail_s=
endername">Kristian=20H=F8gsberg</b>=20&lt;<a=20href=3D"mailto:krh@bitplane=
t.net">krh@bitplanet.net</a>&gt;=20wrote:</span><br><blockquote=20class=3D"=
gmail_quote"=20style=3D"border-left:=201px=20solid=20rgb(204,=20204,=20204)=
;=20margin:=200pt=200pt=200pt=200.8ex;=20padding-left:=201ex;">
Ah,=20cool,=20thanks=20for=20the=20feedback.&nbsp;&nbsp;So=20the=20issue=20=
here=20is=20just=20getting<br>an=20interrupt=20per=20packet=20received?&nbs=
p;&nbsp;That=20can=20still=20be=20acheived=20with=20the<br>header=20splitti=
ng=20feature=20of=20the=20new=20stack.&nbsp;&nbsp;You=20can=20specify=20tha=
t=20the<br>DMA=20should=20strip=20off=20a=20number=20of=20quadlets=20from=
=20each=20packet=20to=20put=20in=20a
<br>different=20buffer.&nbsp;&nbsp;If=20you=20set=20it=20up=20to=20strip=20=
one=20quadlet=20and=20then<br>provide=20a=20one-quadlet=20buffer=20for=20th=
e=20header,=20that=20descriptor=20will<br>complete=20after=20receiving=20on=
e=20packet.&nbsp;&nbsp;If=20you=20set=20the=20interrupt=20flag,<br>then=20t=
hat=20packet=20will=20fire=20an=20interrupt.&nbsp;&nbsp;I=20could=20probabl=
y=20implement
<br>the=20rawiso=20API=20without=20kernel=20side=20changes=20this=20way.&nb=
sp;&nbsp;Do=20you=20think<br>that=20would=20work=20for=20you?</blockquote><=
div><br>I&#39;m=20not=20familiar=20with=20the=20inner=20workings=20of=20thi=
s=20stuff,=20but=20it=20sounds=20like=20this=20would=20work.&nbsp;=20We=20k=
now=20that=20our=20incoming=20packets=20are=20a=20fixed=20size,=20so=20it=
=20sounds=20like=20we=20could=20set=20it=20up=20to=20interrupt=20us=20every=
=20time=20one=20packet=20comes=20in.&nbsp;=20That=20should=20be=20what=20we=
&#39;re=20looking=20for.
<br><br>Thanks,<br>Randy<br></div></div>--=20<br>Randy=20Coulman<br><a=20hr=
ef=3D"mailto:rcoulman@gmail.com">rcoulman@gmail.com</a>

------=_Part_84745_28365578.1173389708729--



