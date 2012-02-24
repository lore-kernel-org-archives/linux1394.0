MIME-Version: 1.0
Sender: skroon@gmail.com
In-Reply-To: <20120221164910.4ddc4b5b@stein>
References: <CAH=PsmrB1w3_t3zXdFwvEkbPS29wmvMgE__-Zq-JCdtEtp4WAQ@mail.gmail.com>
	<20120221164910.4ddc4b5b@stein>
Date: Fri, 24 Feb 2012 08:26:49 +0200
Message-ID: <CAH=Psmqjxbej_bsVAAN30eQ80BqKhrhViRFTr5JgVk7vVhVQvA@mail.gmail.com>
Subject: Re: Register access failure
From: Steve Kroon <kroon@sun.ac.za>
Content-Type: multipart/alternative; boundary=f46d042f93ce7c113404b9afd868
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

--f46d042f93ce7c113404b9afd868
Content-Type: text/plain; charset=ISO-8859-1

Hi Stefan

It's a Dell Latitude E6520, output of the command requested:

user@host:~$ lspci -nn | grep 1394
0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7] (rev
05)

It just appeared once, IIRC.  I can not remember if it was before or after,
and since then I have been avoiding hibernating
due to the error, using suspend instead.

When I hibernated again this morning  to see if it would recur, I instead
got some message about "firewire_ohci - please report to
linux1394-devel@lists.sf.net" as it was going into hibernation.  When I
tried to resume from hibernation, it gave me my grub prompt, I chose my
linux install, the screen went blank for a while, and then the machine
spontaneously rebooted again, and returned me to a clean Unity session (so
all my open apps from before the hibernate were lost).

Steve

On Tue, Feb 21, 2012 at 5:49 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de>wrote:

> On Feb 10 Steve Kroon wrote:
> > When attempting to hibernate my computer, I received the message:
> "Register
> > access failure - please report to linux1394-devel@lists.sf.net".
>
> Thanks for the report, and sorry for the somewhat delayed reply.  Can you
> tell us which make and model your computer is and which FireWire controller
> is built in (run "lspci -nn | grep 1394")?
>
> Also, does the message appear just once or multiple times per hibernation
> attempt?  And before or after?  Is the PC able to hibernate despite the
> error?
>
> Thanks,
> --
> Stefan Richter
> -=====-===-- --=- =-=-=
> http://arcgraph.de/sr/
>
>


-- 
Steve Kroon | Computer Science Division, Stellenbosch University
(021) 808 9375 (Office) | (084) 458 8062 (Cell) | (086) 655 4386 (Fax)
http://www.cs.sun.ac.za/~kroon | kroon@sun.ac.za | kroonrs (Skype)

--f46d042f93ce7c113404b9afd868
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div>Hi=20Stefan</div><div><br></div>It&#39;s=20a=20Dell=20Latitude=20E6520=
,=20output=20of=20the=20command=20requested:<div><div><br></div><div>user@h=
ost:~$=20lspci=20-nn=20|=20grep=201394</div><div>0b:00.0=20FireWire=20(IEEE=
=201394)=20[0c00]:=20O2=20Micro,=20Inc.=20Device=20[1217:13f7]=20(rev=2005)=
</div>
<div>
<br></div>It=20just=20appeared=20once,=20IIRC.=20=A0I=20can=20not=20remembe=
r=20if=20it=20was=20before=20or=20after,=20and=20since=20then=20I=20have=20=
been=20avoiding=20hibernating</div><div>due=20to=20the=20error,=20using=20s=
uspend=20instead.</div><div><br></div><div>When=20I=20hibernated=20again=20=
this=20morning=20=A0to=20see=20if=20it=20would=20recur,=20I=20instead=20got=
=20some=20message=20about=20&quot;firewire_ohci=20-=20please=20report=20to=
=A0=A0<a=20href=3D"mailto:linux1394-devel@lists.sf.net">linux1394-devel@lis=
ts.sf.net</a>&quot;=20as=20it=20was=20going=20into=20hibernation.=20=A0When=
=20I=20tried=20to=20resume=20from=20hibernation,=20it=20gave=20me=20my=20gr=
ub=20prompt,=20I=20chose=20my=20linux=20install,=20the=20screen=20went=20bl=
ank=20for=20a=20while,=20and=20then=20the=20machine=20spontaneously=20reboo=
ted=20again,=20and=20returned=20me=20to=20a=20clean=20Unity=20session=20(so=
=20all=20my=20open=20apps=20from=20before=20the=20hibernate=20were=20lost).=
</div>

<div><br></div><div>Steve</div><div><br><div=20class=3D"gmail_quote">On=20T=
ue,=20Feb=2021,=202012=20at=205:49=20PM,=20Stefan=20Richter=20<span=20dir=
=3D"ltr">&lt;<a=20href=3D"mailto:stefanr@s5r6.in-berlin.de"=20target=3D"_bl=
ank">stefanr@s5r6.in-berlin.de</a>&gt;</span>=20wrote:<br>

<blockquote=20class=3D"gmail_quote"=20style=3D"margin:0=200=200=20.8ex;bord=
er-left:1px=20#ccc=20solid;padding-left:1ex"><div>On=20Feb=2010=20Steve=20K=
roon=20wrote:<br>
&gt;=20When=20attempting=20to=20hibernate=20my=20computer,=20I=20received=
=20the=20message:=20&quot;Register<br>
&gt;=20access=20failure=20-=20please=20report=20to=20<a=20href=3D"mailto:li=
nux1394-devel@lists.sf.net"=20target=3D"_blank">linux1394-devel@lists.sf.ne=
t</a>&quot;.<br>
<br>
</div>Thanks=20for=20the=20report,=20and=20sorry=20for=20the=20somewhat=20d=
elayed=20reply.=20=A0Can=20you<br>
tell=20us=20which=20make=20and=20model=20your=20computer=20is=20and=20which=
=20FireWire=20controller<br>
is=20built=20in=20(run=20&quot;lspci=20-nn=20|=20grep=201394&quot;)?<br>
<br>
Also,=20does=20the=20message=20appear=20just=20once=20or=20multiple=20times=
=20per=20hibernation<br>
attempt?=20=A0And=20before=20or=20after?=20=A0Is=20the=20PC=20able=20to=20h=
ibernate=20despite=20the<br>
error?<br>
<br>
Thanks,<br>
<span><font=20color=3D"#888888">--<br>
Stefan=20Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D--=20--=3D-=20=3D-=3D-=3D<br>
<a=20href=3D"http://arcgraph.de/sr/"=20target=3D"_blank">http://arcgraph.de=
/sr/</a><br>
<br>
</font></span></blockquote></div><br><br=20clear=3D"all"><div><br></div>--=
=20<br><div>Steve=20Kroon=20|=20Computer=20Science=20Division,=20Stellenbos=
ch=20University</div><div>(021)=20808=209375=20(Office)=20|=20(084)=20458=
=208062=20(Cell)=20|=20(086)=20655=204386=20(Fax)</div>

<div><a=20href=3D"http://www.cs.sun.ac.za/~kroon"=20target=3D"_blank">http:=
//www.cs.sun.ac.za/~kroon</a>=20|=20<a=20href=3D"mailto:kroon@sun.ac.za"=20=
target=3D"_blank">kroon@sun.ac.za</a>=20|=20kroonrs=20(Skype)</div><br>
</div>

--f46d042f93ce7c113404b9afd868--

