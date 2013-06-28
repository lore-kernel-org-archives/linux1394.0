MIME-Version: 1.0
In-Reply-To: <CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein> <20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
Date: Fri, 28 Jun 2013 10:52:56 +0200
Message-ID: <CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
Content-Type: multipart/alternative; boundary=089e014945544cce5804e0330112
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <david.moore@gmail.com>, linux1394-devel@lists.sf.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

--089e014945544cce5804e0330112
Content-Type: text/plain; charset=ISO-8859-1

Hi again,

So finally I think I've found something interesting that can help to find
the root of the problems.

I found that everything is ok in Ubuntu 12.04 until kernel 3.2.0.48, but
from 3.5.0.18 and above problems start.
So, I guess there were some changes between that versions that are causing
some trouble, right?

Let me know how can I help you to find exactly where the problem is.

What I can contribute right now is the output from libdc:

When in 3.2.0.48 (working), when receiving frames is always like:

libdc1394 debug: Juju: got iso event, cycle 0x6ab5, header_len 4096
libdc1394 debug: Juju: using cycle 0x64fe (diff was 182875)
libdc1394 debug: Juju: frame latency 183309 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 3
Packets per frame: 1464
Width: 1616, Height: 7392
libdc1394 debug: Juju: got iso event, cycle 0x7453, header_len 4096
libdc1394 debug: Juju: using cycle 0x6e9c (diff was 182875)
libdc1394 debug: Juju: frame latency 183296 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 0
Packets per frame: 1464
Width: 1616, Height: 7392

When >3.5 (not working) is like:

libdc1394 debug: Juju: got iso event, cycle 0x4696, header_len 4096
libdc1394 debug: Juju: using cycle 0x4497 (diff was 182875)
libdc1394 debug: Juju: frame latency 3420028 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 1
Packets per frame: 1464
Width: 1616, Height: 7392
libdc1394 debug: Juju: got iso event, cycle 0x484e, header_len 3520
libdc1394 debug: Juju: using cycle 0x4697 (diff was 182875)
libdc1394 debug: Juju: frame latency 3570047 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 2
Packets per frame: 1464
Width: 1616, Height: 7392


 Thanks!!!




2013/6/26 Josep Bosch <jep250@gmail.com>

> Hi there,
>
> I'm still at the same point... But I was thinking, I have only tried with
> 64 machines... Do you think it is worthy to try it in a 32 bits machine?
>
> Thanks,
>
>
> 2013/6/21 Josep Bosch <jep250@gmail.com>
>
>> Hi Stefan and David,
>>
>> Thanks for your help. I'm not sure if I have something here because
>> obviously I'm far away to understand fully what's going on with libdc and
>> the controllers.
>> So, I did some tests with 8160bpp and 800mb/s. I started with a small
>> height (that means I was getting partially the image) and worked fine. I
>> increased slowly the height until it stopped working, and that was at an
>> exact height of 2585px. (At 2586 problems start)
>>
>> The debug messages at height=2580 are like:
>>
>> libdc1394 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088
>> libdc1394 debug: Juju: using cycle 0x19fa (diff was 63750)
>> libdc1394 debug: Juju: frame latency 63999 us
>> Image bytes: 4169280
>> Padding bytes: 480
>> Position in the DMA ring: 1
>> Packets per frame: 511
>> Width: 1616, Height: 2580
>> libdc1394 debug: Juju: got iso event, cycle 0x2186, header_len 4088
>> libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)
>> libdc1394 debug: Juju: frame latency 64009 us
>> Image bytes: 4169280
>> Padding bytes: 480
>> Position in the DMA ring: 2
>> Packets per frame: 511
>> Width: 1616, Height: 2580
>>
>>
>> When height=2590
>>
>> libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 4096
>> libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)
>> libdc1394 debug: Juju: frame latency 64584 us
>> Image bytes: 4201600
>> Padding bytes: 800
>> Position in the DMA ring: 0
>> Packets per frame: 515
>> Width: 1616, Height: 2600
>> libdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24
>> libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)
>> libdc1394 debug: Juju: frame latency 7332 us
>> Image bytes: 4201600
>> Padding bytes: 800
>> Position in the DMA ring: 1
>> Packets per frame: 515
>> Width: 1616, Height: 2600
>> libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096
>> libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)
>> libdc1394 debug: Juju: frame latency 64465 us
>> Image bytes: 4201600
>> Padding bytes: 800
>> Position in the DMA ring: 2
>> Packets per frame: 515
>> Width: 1616, Height: 2600
>>
>> That clearly shows that the problems starts when the header_len gets up
>> to 4096. If I'm not wrong this header_len is the result of Pakets per
>> frame*8 right?
>>
>> So I guess this is related with what Stefan was pointing out? Right?
>>
>> Any suggestions? Ideas for tests?
>>
>>
>> 2013/6/21 Stefan Richter <stefanr@s5r6.in-berlin.de>
>>
>>> On Jun 21 Stefan Richter wrote:
>>> > On Jun 18 Josep Bosch wrote:
>>> > > > But in my new ubuntu distro 12.04 that is using the new juju
>>> stack, if
>>> > > > I set a package size of 9792 the images are totally black or black
>>> > > > with some horizontal gray stripes... If I set 8160bpp, then I can
>>> get
>>> > > > some good frames, but some are totally black and most of them are
>>> > > > repeated in the time...
>>> [...whereas video1394 works...]
>>> > I think this narrows down the possibilities of problem causes to one of
>>> > the following, or to an unfortunate combination of the following:
>>> >
>>> >   a) The controller's IR DMA unit copes well when programmed by
>>> video1394
>>> >      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
>>> >      when programmed by firewire-ohci which uses packet-per-buffer mode
>>> >      (in a special way even which involves at least two buffers for
>>> each
>>> >      packet).  If such a hardware bug exists, it would obviously be one
>>> >      which is specific to large packets == large 1394 bandwidth usage.
>>> >
>>> >   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
>>> >      larger than 3x 4096 in total (with headers).
>>>
>>> I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
>>> (The separate header buffer for putting aside the packet header involves
>>> another page though AFAIU.)
>>>
>>> >   c) Maybe libdc1394's juju backend has got a bug.  Not sure how
>>> simple or
>>> >      complex the IR DMA buffer handling code in libdc1394 is; maybe
>>> it's
>>> >      simple enough that a libdc1394 developer can eliminate this
>>> >      possibility a priori.
>>> --
>>> Stefan Richter
>>> -=====-===-= -==- =-=-=
>>> http://arcgraph.de/sr/
>>>
>>
>>
>

--089e014945544cce5804e0330112
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div=20dir=3D"ltr">Hi=20again,<br><br>So=20finally=20I=20think=20I&#39;ve=
=20found=20something=20interesting=20that=20can=20help=20to=20find=20the=20=
root=20of=20the=20problems.<br><br>I=20found=20that=20everything=20is=20ok=
=20in=20Ubuntu=2012.04=20until=20kernel=203.2.0.48,=20but=20from=203.5.0.18=
=20and=20above=20problems=20start.<br>


So,=20I=20guess=20there=20were=20some=20changes=20between=20that=20versions=
=20that=20are=20causing=20some=20trouble,=20right?<br><br>Let=20me=20know=
=20how=20can=20I=20help=20you=20to=20find=20exactly=20where=20the=20problem=
=20is.<br><br>What=20I=20can=20contribute=20right=20now=20is=20the=20output=
=20from=20libdc:<br>

<br>When=20in=203.2.0.48=20(working),=20when=20receiving=20frames=20is=20al=
ways=20like:<br><br><div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20=
cycle=200x6ab5,=20header_len=204096<br></div><div>libdc1394=20debug:=20Juju=
:=20using=20cycle=200x64fe=20(diff=20was=20182875)</div>

<div>libdc1394=20debug:=20Juju:=20frame=20latency=20183309=20us</div><div>I=
mage=20bytes:=2011945472<br></div><div>Padding=20bytes:=20768</div><div>Pos=
ition=20in=20the=20DMA=20ring:=203</div><div>Packets=20per=20frame:=201464<=
/div><div>Width:=201616,=20Height:=207392</div>

<div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cycle=200x7453,=20he=
ader_len=204096<br></div><div>libdc1394=20debug:=20Juju:=20using=20cycle=20=
0x6e9c=20(diff=20was=20182875)</div><div>libdc1394=20debug:=20Juju:=20frame=
=20latency=20183296=20us</div><div>Image=20bytes:=2011945472<br>

</div><div>Padding=20bytes:=20768</div><div>Position=20in=20the=20DMA=20rin=
g:=200</div><div>Packets=20per=20frame:=201464</div><div>Width:=201616,=20H=
eight:=207392<br><br>When=20&gt;3.5=20(not=20working)=20is=20like:<br><br><=
div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cycle=200x4696,=20hea=
der_len=204096</div>
<div>libdc1394=20debug:=20Juju:=20using=20cycle=200x4497=20(diff=20was=2018=
2875)</div><div>libdc1394=20debug:=20Juju:=20frame=20latency=203420028=20us=
</div><div>Image=20bytes:=2011945472<br></div><div>Padding=20bytes:=20768</=
div><div>Position=20in=20the=20DMA=20ring:=201</div>
<div>Packets=20per=20frame:=201464</div><div>Width:=201616,=20Height:=20739=
2</div><div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cycle=200x484=
e,=20header_len=203520<br></div><div>libdc1394=20debug:=20Juju:=20using=20c=
ycle=200x4697=20(diff=20was=20182875)</div>
<div>libdc1394=20debug:=20Juju:=20frame=20latency=203570047=20us</div><div>=
Image=20bytes:=2011945472<br></div><div>Padding=20bytes:=20768</div><div>Po=
sition=20in=20the=20DMA=20ring:=202</div><div>Packets=20per=20frame:=201464=
</div><div>Width:=201616,=20Height:=207392</div>
</div><div><br></div><br>=A0Thanks!!!<br>
<br><br></div><div=20class=3D"gmail_extra"><br><br><div=20class=3D"gmail_qu=
ote">2013/6/26=20Josep=20Bosch=20<span=20dir=3D"ltr">&lt;<a=20href=3D"mailt=
o:jep250@gmail.com"=20target=3D"_blank">jep250@gmail.com</a>&gt;</span><br>=
<blockquote=20class=3D"gmail_quote"=20style=3D"margin:0=200=200=20.8ex;bord=
er-left:1px=20#ccc=20solid;padding-left:1ex">
<div=20dir=3D"ltr">Hi=20there,<br><br><div>I&#39;m=20still=20at=20the=20sam=
e=20point...=20But=20I=20was=20thinking,=20I=20have=20only=20tried=20with=
=2064=20machines...=20Do=20you=20think=20it=20is=20worthy=20to=20try=20it=
=20in=20a=2032=20bits=20machine?<br><br>Thanks,<br></div></div><div=20class=
=3D"HOEnZb">
<div=20class=3D"h5"><div=20class=3D"gmail_extra">
<br><br><div=20class=3D"gmail_quote">2013/6/21=20Josep=20Bosch=20<span=20di=
r=3D"ltr">&lt;<a=20href=3D"mailto:jep250@gmail.com"=20target=3D"_blank">jep=
250@gmail.com</a>&gt;</span><br><blockquote=20class=3D"gmail_quote"=20style=
=3D"margin:0=200=200=20.8ex;border-left:1px=20#ccc=20solid;padding-left:1ex=
">

<div=20dir=3D"ltr">Hi=20Stefan=20and=20David,<br><br>Thanks=20for=20your=20=
help.=20I&#39;m=20not=20sure=20if=20I=20have=20something=20here=20because=
=20obviously=20I&#39;m=20far=20away=20to=20understand=20fully=20what&#39;s=
=20going=20on=20with=20libdc=20and=20the=20controllers.<br>So,=20I=20did=20=
some=20tests=20with=208160bpp=20and=20800mb/s.=20I=20started=20with=20a=20s=
mall=20height=20(that=20means=20I=20was=20getting=20partially=20the=20image=
)=20and=20worked=20fine.=20I=20increased=20slowly=20the=20height=20until=20=
it=20stopped=20working,=20and=20that=20was=20at=20an=20exact=20height=20of=
=202585px.=20(At=202586=20problems=20start)<br>


<br>The=20debug=20messages=20at=20height=3D2580=20are=20like:<br><br><div><=
div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cycle=200x1bf8,=20hea=
der_len=204088</div><div>libdc1394=20debug:=20Juju:=20using=20cycle=200x19f=
a=20(diff=20was=2063750)</div><div>libdc1394=20debug:=20Juju:=20frame=20lat=
ency=2063999=20us</div>


<div>Image=20bytes:=204169280<br></div><div>Padding=20bytes:=20480</div><di=
v>Position=20in=20the=20DMA=20ring:=201</div><div>Packets=20per=20frame:=20=
511</div><div>Width:=201616,=20Height:=202580</div><div>libdc1394=20debug:=
=20Juju:=20got=20iso=20event,=20cycle=200x2186,=20header_len=204088<br>


</div><div>libdc1394=20debug:=20Juju:=20using=20cycle=200x1ec8=20(diff=20wa=
s=2063750)</div><div>libdc1394=20debug:=20Juju:=20frame=20latency=2064009=
=20us</div><div>Image=20bytes:=204169280<br></div><div>Padding=20bytes:=204=
80</div><div>Position=20in=20the=20DMA=20ring:=202</div>


<div>Packets=20per=20frame:=20511</div><div>Width:=201616,=20Height:=202580=
</div></div><div><br></div><div><br></div><div>When=20height=3D2590</div><d=
iv><br></div><div><div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cy=
cle=200x7995,=20header_len=204096</div>


<div>libdc1394=20debug:=20Juju:=20using=20cycle=200x7796=20(diff=20was=2064=
250)</div><div>libdc1394=20debug:=20Juju:=20frame=20latency=2064584=20us</d=
iv><div>Image=20bytes:=204201600<br></div><div>Padding=20bytes:=20800</div>=
<div>Position=20in=20the=20DMA=20ring:=200</div>


<div>Packets=20per=20frame:=20515</div><div>Width:=201616,=20Height:=202600=
</div><div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cycle=200x7998=
,=20header_len=2024<br></div><div>libdc1394=20debug:=20Juju:=20using=20cycl=
e=200x7996=20(diff=20was=2064250)</div><div>


libdc1394=20debug:=20Juju:=20frame=20latency=207332=20us</div><div>Image=20=
bytes:=204201600<br></div><div>Padding=20bytes:=20800</div><div>Position=20=
in=20the=20DMA=20ring:=201</div><div>Packets=20per=20frame:=20515</div><div=
>Width:=201616,=20Height:=202600</div>


<div>libdc1394=20debug:=20Juju:=20got=20iso=20event,=20cycle=200x7e64,=20he=
ader_len=204096<br></div><div>libdc1394=20debug:=20Juju:=20using=20cycle=20=
0x7c65=20(diff=20was=2064250)</div><div>libdc1394=20debug:=20Juju:=20frame=
=20latency=2064465=20us</div><div>Image=20bytes:=204201600<br>


</div><div>Padding=20bytes:=20800</div><div>Position=20in=20the=20DMA=20rin=
g:=202</div><div>Packets=20per=20frame:=20515</div><div>Width:=201616,=20He=
ight:=202600</div><div><br>That=20clearly=20shows=20that=20the=20problems=
=20starts=20when=20the=20header_len=20gets=20up=20to=204096.=20If=20I&#39;m=
=20not=20wrong=20this=20header_len=20is=20the=20result=20of=20Pakets=20per=
=20frame*8=20right?<br>


<br>So=20I=20guess=20this=20is=20related=20with=20what=20Stefan=20was=20poi=
nting=20out?=20Right?<br><br>Any=20suggestions?=20Ideas=20for=20tests?<br><=
/div></div></div><div><div><div=20class=3D"gmail_extra"><br><br><div=20clas=
s=3D"gmail_quote">
2013/6/21=20Stefan=20Richter=20<span=20dir=3D"ltr">&lt;<a=20href=3D"mailto:=
stefanr@s5r6.in-berlin.de"=20target=3D"_blank">stefanr@s5r6.in-berlin.de</a=
>&gt;</span><br>
<blockquote=20class=3D"gmail_quote"=20style=3D"margin:0=200=200=20.8ex;bord=
er-left:1px=20#ccc=20solid;padding-left:1ex"><div>On=20Jun=2021=20Stefan=20=
Richter=20wrote:<br>
&gt;=20On=20Jun=2018=20Josep=20Bosch=20wrote:<br>
</div><div>&gt;=20&gt;=20&gt;=20But=20in=20my=20new=20ubuntu=20distro=2012.=
04=20that=20is=20using=20the=20new=20juju=20stack,=20if<br>
&gt;=20&gt;=20&gt;=20I=20set=20a=20package=20size=20of=209792=20the=20image=
s=20are=20totally=20black=20or=20black<br>
&gt;=20&gt;=20&gt;=20with=20some=20horizontal=20gray=20stripes...=20If=20I=
=20set=208160bpp,=20then=20I=20can=20get<br>
&gt;=20&gt;=20&gt;=20some=20good=20frames,=20but=20some=20are=20totally=20b=
lack=20and=20most=20of=20them=20are<br>
&gt;=20&gt;=20&gt;=20repeated=20in=20the=20time...<br>
</div>[...whereas=20video1394=20works...]<br>
<div>&gt;=20I=20think=20this=20narrows=20down=20the=20possibilities=20of=20=
problem=20causes=20to=20one=20of<br>
&gt;=20the=20following,=20or=20to=20an=20unfortunate=20combination=20of=20t=
he=20following:<br>
&gt;<br>
&gt;=20=A0=20a)=20The=20controller&#39;s=20IR=20DMA=20unit=20copes=20well=
=20when=20programmed=20by=20video1394<br>
&gt;=20=A0=20=A0=20=A0which=20AFAIR=20uses=20buffer-fill=20mode,=20but=20pe=
rhaps=20has=20a=20hardware=20bug<br>
&gt;=20=A0=20=A0=20=A0when=20programmed=20by=20firewire-ohci=20which=20uses=
=20packet-per-buffer=20mode<br>
&gt;=20=A0=20=A0=20=A0(in=20a=20special=20way=20even=20which=20involves=20a=
t=20least=20two=20buffers=20for=20each<br>
&gt;=20=A0=20=A0=20=A0packet).=20=A0If=20such=20a=20hardware=20bug=20exists=
,=20it=20would=20obviously=20be=20one<br>
&gt;=20=A0=20=A0=20=A0which=20is=20specific=20to=20large=20packets=20=3D=3D=
=20large=201394=20bandwidth=20usage.<br>
&gt;<br>
&gt;=20=A0=20b)=20Maybe=20firewire-ohci=20has=20got=20a=20bug=20WRT=20packe=
ts=20that=20require=20buffers<br>
&gt;=20=A0=20=A0=20=A0larger=20than=203x=204096=20in=20total=20(with=20head=
ers).<br>
<br>
</div>I=20meant=20to=20write:=20=A0larger=20than=202x=204096=20bytes=20i.e.=
=20larger=20than=202=20pages<br>
(The=20separate=20header=20buffer=20for=20putting=20aside=20the=20packet=20=
header=20involves<br>
another=20page=20though=20AFAIU.)<br>
<div><br>
&gt;=20=A0=20c)=20Maybe=20libdc1394&#39;s=20juju=20backend=20has=20got=20a=
=20bug.=20=A0Not=20sure=20how=20simple=20or<br>
&gt;=20=A0=20=A0=20=A0complex=20the=20IR=20DMA=20buffer=20handling=20code=
=20in=20libdc1394=20is;=20maybe=20it&#39;s<br>
&gt;=20=A0=20=A0=20=A0simple=20enough=20that=20a=20libdc1394=20developer=20=
can=20eliminate=20this<br>
&gt;=20=A0=20=A0=20=A0possibility=20a=20priori.<br>
</div><div><div>--<br>
Stefan=20Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D=20-=3D=3D-=20=3D-=3D-=3D<br>
<a=20href=3D"http://arcgraph.de/sr/"=20target=3D"_blank">http://arcgraph.de=
/sr/</a><br>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--089e014945544cce5804e0330112--

