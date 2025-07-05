Date: Sat, 05 Jul 2025 16:11:06 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: Re: Fwd: Adding timeouts to device access?
In-Reply-To: <CACsxjPYd82sNJwzjtZv1Tiztc8hwrrux=2RUEDFEJmqmFD-2jQ@mail.gmail.com>
References: <CACsxjPaHOUFB_p64ze49NazAmdiJg7frL2pAjQyUmvheZssJCA@mail.gmail.com>
 <CACsxjPZcUbe2ZwyWqLq_hVHzahJrn9v0fXSLKAccgwADH5v6SQ@mail.gmail.com>
 <CACsxjPbD4H=GUqkK8JhwithvZybrfokduEC+wnozn_awdHyOSg@mail.gmail.com>
 <20250629024836.GA16759@workstation.local>
 <CACsxjPY-Tw=W5X-YR340wKiMNJZHh=dE+Kkys4+7=vsd-=LQ+Q@mail.gmail.com>
 <20250629140119.GA93828@workstation.local>
 <B0C09AAC-106A-4112-8D65-40004B8C2B28@paranoici.org>
 <CACsxjPYd82sNJwzjtZv1Tiztc8hwrrux=2RUEDFEJmqmFD-2jQ@mail.gmail.com>
Message-ID: <054994AF-A361-4105-B96B-09E9A4665E4B@paranoici.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary=----0Q6XEUPWHPT1MXDXHINKKBIJ0LWW0J
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?4oCN5bCP5aSq?= <nospam@kota.moe>
Cc: linux1394-devel@lists.sourceforge.net, Takashi Sakamoto <o-takashi@sakamocchi.jp>

------0Q6XEUPWHPT1MXDXHINKKBIJ0LWW0J
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Just=20to=20note=20I=20am=20on=20exact=20same=20kernel=20version.

Takashi=20=E3=81=95=E3=82=93=20tried=20to=20reproduce=20it=20on=206.14=20an=
d=20couldn't.

I=20think=20I=20am=20going=20to=20try=20some=20cutting=20edge=20distro=20li=
ke=20Arch=20with=20newer=20kernel=20and=20see=20there.=20Kernel=206.15=20fr=
om=20experimental=20Debian=20repo=20didnt=20boot=20for=20me.

There=20were=20reports=20and=20from=20my=20own=20experience=20that=20it=20w=
orked=20before=20on=20older=20kernels=20presumably=206.5.something.


On=20July=203,=202025=204:58:59=20AM=20UTC,=20"=E2=80=8D=E5=B0=8F=E5=A4=AA"=
=20<nospam@kota.moe>=20wrote:
>On=20Thu,=203=20Jul=202025=20at=2004:43,=20AreYouLoco?=20<areyouloco@paran=
oici.org>=20wrote:
>
>>=20Hi,
>>
>>=20I=20am=20observing=20similar=20problems=20reported=20already=20to=20th=
e=20list=20also=20with
>>=20Agere=20but=20with=20FW643=20and=20FW643E=20chipsets.
>>
>>=20Similarity=20here=20is=20OPs=20probes=20with=20unloading=20firewire-oh=
ci.=20I=20am=20doing
>>=20same=20attempts=20to=20restore=20detection=20of=20devices.=20And=20tru=
ely=20I=20couldn't=20find=20a
>>=20pattern=20what=20combination=20works.=20And=20sometimes=20modprobe=20-=
r=20firewire-ohci
>>=20hangs=20for=20me=20as=20well=20and=20also=20normal=20reboot=20in=20tha=
t=20case=20hangs=20as=20well.
>>
>>=20I=20just=20do=2010seconds=20power=20button=20then.
>>
>>=20So=20there=20seem=20to=20be=20some=20pattern=20with=20Agere=20chipsets=
=20not=20cooperating.
>>
>>=20May=20I=20ask=20OP:=20which=20kernel=20version=20are=20you=20on?
>>
>
>It's=20been=20happening=20for=20at=20least=20half=20a=20year=20now=20so=20=
it's=20not=20a=20recent=20issue
>by=20any=20means=20-=20I've=20just=20been=20too=20lazy=20to=20debug=20it=
=20given=20how=20infrequently
>it=20occurs=20for=20me
>
>But=20my=20current=20kernel=20version=20is=206.12.32
>
>$=20uname=20-a
>Linux=20home.kota.moe=206.12.32-amd64=20#1=20SMP=20PREEMPT_DYNAMIC=20Debia=
n=206.12.32-1
>(2025-06-07)=20x86_64=20GNU/Linux

------0Q6XEUPWHPT1MXDXHINKKBIJ0LWW0J
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head></head><body><div dir=3D"auto">Just to note I am on exact same =
kernel version.<br><br>Takashi =E3=81=95=E3=82=93 tried to reproduce it on =
6.14 and couldn't.<br><br>I think I am going to try some cutting edge distr=
o like Arch with newer kernel and see there. Kernel 6.15 from experimental =
Debian repo didnt boot for me.<br><br>There were reports and from my own ex=
perience that it worked before on older kernels presumably 6.5.something.<b=
r></div><br><br><div class=3D"gmail_quote"><div dir=3D"auto">On July 3, 202=
5 4:58:59 AM UTC, "=E2=80=8D=E5=B0=8F=E5=A4=AA" &lt;nospam@kota.moe&gt; w=
rote:</div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0=
.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<div dir=3D"ltr"><br><div class=3D"gmail_quote gmail_quote_container"><div =
dir=3D"ltr" class=3D"gmail_attr">On Thu, 3 Jul 2025 at 04:43, AreYouLoco? &=
lt;<a href=3D"mailto:areyouloco@paranoici.org">areyouloco@paranoici.org</a>&gt; w=
rote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div><div =
dir=3D"auto">Hi,<br><br>I am observing similar problems reported already to=
 the list also with Agere but with FW643 and FW643E chipsets.<br><br>Simila=
rity here is OPs probes with unloading firewire-ohci. I am doing same attem=
pts to restore detection of devices. And truely I couldn't find a pattern w=
hat combination works. And sometimes modprobe -r firewire-ohci hangs for me=
 as well and also normal reboot in that case hangs as well.<br><br>I just d=
o 10seconds power button then.<br><br>So there seem to be some pattern with=
 Agere chipsets not cooperating.<br><br>May I ask OP: which kernel version =
are you on?</div></div></blockquote><div><br></div><div>It's been happening=
 for at least half a year now so it's not a recent issue by any means - I'v=
e just been too lazy to debug it given how infrequently it occurs for me</d=
iv><div><br></div><div>But my current kernel version is 6.12.32</div><div><=
br></div><div>$ uname -a<br>Linux home.kota.moe 6.12.32-amd64 #1 SMP PREEMP=
T_DYNAMIC Debian 6.12.32-1 (2025-06-07) x86_64 GNU/Linux</div></div></div>
</blockquote></div></body></html>=

------0Q6XEUPWHPT1MXDXHINKKBIJ0LWW0J--



