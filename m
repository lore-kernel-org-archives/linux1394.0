Message-Id: <s2b44948.099@EMAIL>
From: "Prashant M Alange" <alangemp@myw.ltindia.com>
Subject: Re: IEEE1394: Video1394 and ohci driver
Mime-Version: 1.0
Content-Type: multipart/alternative; boundary="=_82A17EE0.DDBCE34A"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 18 03:45:56 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, matthias@php-site.de

This is a MIME message. If you are reading this text, you may want to 
consider changing to a mail reader or gateway that understands how to 
properly handle MIME multipart messages.

--=_82A17EE0.DDBCE34A
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Thanks Matthias for your inputs and your time.
=20
Is my below understanding correct.
1) iidc is implemented in libdc1394 and so we dont need to implement iidc i=
f we go for video1394 and libdc1394 combination.=20
2) iidc is not implemented in libraw1394 and so we need to implement iidc i=
f we go for raw1394 and libraw1394 combinatin.
=20
Thanks again.
Prashant
=20
>>> Matthias H=E4nel <matthias@php-site.de> 06/17/05 09:05PM >>>
Hi,

Am Freitag, 17. Juni 2005 10:51 schrieb Prashant M Alange:
> Hi,One of my project includes providing ieee1394 support for embedded
> product.This 1394 subsytem would be used for video application to capture
> images from firewire devices.This involves  TI TSB12LV32IPZ controller and
> TSB41AB3IPSP PHY. I got the patch for gpl2lynx driver and config-rom
> version from linux1394 site. I am hoping that this gp2lynx driver would
> work directly without any problem but I have following doubts..
> 1) Has=20
> anyone used this gp2lynx driver and experienced any problem?=20=20=20=20=
=20
I doubt it will work out of the box. I compiled the driver for ARM with=20
Raw1394 and it didn't work on my first aproach. Actually, I hadn't enough=20
time to do some research on that problem but I think it cann't be too hard.
Actually, the pcilynx-driver (witch is probably the base of the gp2lynx=20
driver) doesn't work in all cases for async transfer too.

> Most
> probably it would be ARM processor. 2) My idea of implementing this is to
> use        video1394.o        ieee1394.o        gpl2lynx.o     above
> drivers and an application that communicates to video1394 driver to captu=
re
> the data from firewire device.   But I came across a FAQ on that says
> video1394 driver works only with ohci driver. I do not understand the
> relation between the video1394     and ohci driver. My understanding is t=
he
> video driver would use the functionalities offered by ieee1394 driver and
> so video driver is isolated    from the hardware driver.=20=20=20=20
Actually, it should be like that but in some parts of the video1394 driver =
it=20
seems to be hard wired to ohci. Why don't you use raw1394 instead? The user=
=20
space iidc implementation isn't that hard, see coriander and libdc1394.

> Can anybody=20
> tell me as to why this driver is dependent on ohci driver? If so then how
> can I achieve my purpose of video application with     gpl2lynx driver? 3)
> How to test this iee1394 subsytem on embedded product during development?
That is probably the best question. Testing is a big issue espacially in=20
embeded systems. I prefer a telnetd based session to observe all the kernel=
=20
debug messages.

> Since I am new to ieee1394, it would be very helpful for me to go ahead if
> you can shed some light on this. Thanks in advance.Prashant
It will be pretty hard to use a new technology in a new embeded system.
You could do some of your first implementation in "normal" Linux on a x86=20
system and then port it to your ARM plattform. You will probably need a=20
firewire ananlyser to see what is going on on the bus. These are pretty=20
expensive you could use nosy instead. It's a software based firewire=20
"sniffer" that works only on PCILynx cards ;)

best regards
Matthias


-------------------------------------------------------
SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
from IBM. Find simple to follow Roadmaps, straightforward articles,
informative Webcasts and more! Get everything you need to get up to
speed, fast. http://ads.osdn.com/?ad_id=3D7477&alloc_id=3D16492&op=3Dclick=
=20
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net=20
https://lists.sourceforge.net/lists/listinfo/linux1394-devel=20



--=_82A17EE0.DDBCE34A
Content-Transfer-Encoding: quoted-printable
Content-Description: HTML
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2800.1498" name=3DGENERATOR></HEAD>
<BODY style=3D"MARGIN-TOP: 2px; FONT: 8pt Tahoma; MARGIN-LEFT: 2px">
<DIV><FONT size=3D2>Thanks Matthias for your inputs and your time.</FONT></=
DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>Is my below understanding correct.</FONT></DIV>
<DIV><FONT size=3D2>1)&nbsp;iidc is implemented in libdc1394 and so we=20
dont&nbsp;need&nbsp;to implement iidc if we&nbsp;go for video1394 and=20
libdc1394&nbsp;combination.&nbsp;</FONT></DIV>
<DIV><FONT size=3D2>2)&nbsp;iidc is not implemented in libraw1394 and so=20
we&nbsp;need to&nbsp;implement&nbsp;iidc if&nbsp;we go for raw1394 and=20
libraw1394 combinatin.</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>Thanks again.</FONT></DIV>
<DIV><FONT size=3D2>Prashant</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV>&gt;&gt;&gt; Matthias H=E4nel &lt;matthias@php-site.de&gt; 06/17/05 09:=
05PM=20
&gt;&gt;&gt;<BR>Hi,<BR><BR>Am Freitag, 17. Juni 2005 10:51 schrieb Prashant=
 M=20
Alange:<BR>&gt; Hi,One of my project includes providing ieee1394 support fo=
r=20
embedded<BR>&gt; product.This 1394 subsytem would be used for video applica=
tion=20
to capture<BR>&gt; images from firewire devices.This involves&nbsp; TI=20
TSB12LV32IPZ controller and<BR>&gt; TSB41AB3IPSP PHY. I got the patch for=20
gpl2lynx driver and config-rom<BR>&gt; version from linux1394 site. I am ho=
ping=20
that this gp2lynx driver would<BR>&gt; work directly without any problem bu=
t I=20
have following doubts..<BR>&gt; 1) Has <BR>&gt; anyone used this gp2lynx dr=
iver=20
and experienced any problem?&nbsp;&nbsp;&nbsp;&nbsp; <BR>I doubt it will wo=
rk=20
out of the box. I compiled the driver for ARM with <BR>Raw1394 and it didn'=
t=20
work on my first aproach. Actually, I hadn't enough <BR>time to do some res=
earch=20
on that problem but I think it cann't be too hard.<BR>Actually, the=20
pcilynx-driver (witch is probably the base of the gp2lynx <BR>driver) doesn=
't=20
work in all cases for async transfer too.<BR><BR>&gt; Most<BR>&gt; probably=
 it=20
would be ARM processor. 2) My idea of implementing this is to<BR>&gt;=20
use&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
video1394.o&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
ieee1394.o&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
gpl2lynx.o&nbsp;&nbsp;&nbsp;&nbsp; above<BR>&gt; drivers and an application=
 that=20
communicates to video1394 driver to capture<BR>&gt; the data from firewire=
=20
device.&nbsp;&nbsp; But I came across a FAQ on that says<BR>&gt; video1394=
=20
driver works only with ohci driver. I do not understand the<BR>&gt; relatio=
n=20
between the video1394&nbsp;&nbsp;&nbsp;&nbsp; and ohci driver. My understan=
ding=20
is the<BR>&gt; video driver would use the functionalities offered by ieee13=
94=20
driver and<BR>&gt; so video driver is isolated&nbsp;&nbsp;&nbsp; from the=20
hardware driver.&nbsp;&nbsp;&nbsp; <BR>Actually, it should be like that but=
 in=20
some parts of the video1394 driver it <BR>seems to be hard wired to ohci. W=
hy=20
don't you use raw1394 instead? The user <BR>space iidc implementation isn't=
 that=20
hard, see coriander and libdc1394.<BR><BR>&gt; Can anybody <BR>&gt; tell me=
 as=20
to why this driver is dependent on ohci driver? If so then how<BR>&gt; can =
I=20
achieve my purpose of video application with&nbsp;&nbsp;&nbsp;&nbsp; gpl2ly=
nx=20
driver? 3)<BR>&gt; How to test this iee1394 subsytem on embedded product du=
ring=20
development?<BR>That is probably the best question. Testing is a big issue=
=20
espacially in <BR>embeded systems. I prefer a telnetd based session to obse=
rve=20
all the kernel <BR>debug messages.<BR><BR>&gt; Since I am new to ieee1394, =
it=20
would be very helpful for me to go ahead if<BR>&gt; you can shed some light=
 on=20
this. Thanks in advance.Prashant<BR>It will be pretty hard to use a new=20
technology in a new embeded system.<BR>You could do some of your first=20
implementation in "normal" Linux on a x86 <BR>system and then port it to yo=
ur=20
ARM plattform. You will probably need a <BR>firewire ananlyser to see what =
is=20
going on on the bus. These are pretty <BR>expensive you could use nosy inst=
ead.=20
It's a software based firewire <BR>"sniffer" that works only on PCILynx car=
ds=20
;)<BR><BR>best=20
regards<BR>Matthias<BR><BR><BR>--------------------------------------------=
-----------<BR>SF.Net=20
email is sponsored by: Discover Easy Linux Migration Strategies<BR>from IBM=
.=20
Find simple to follow Roadmaps, straightforward articles,<BR>informative=20
Webcasts and more! Get everything you need to get up to<BR>speed, fast. <A=
=20
href=3D"http://ads.osdn.com/?ad_id=3D7477&amp;alloc_id=3D16492&amp;op=3Dcli=
ck">http://ads.osdn.com/?ad_id=3D7477&amp;alloc_id=3D16492&amp;op=3Dclick</=
A><BR>_______________________________________________<BR>mailing=20
list linux1394-devel@lists.sourceforge.net<BR><A=20
href=3D"https://lists.sourceforge.net/lists/listinfo/linux1394-devel">https=
://lists.sourceforge.net/lists/listinfo/linux1394-devel</A><BR></DIV></BODY=
></HTML>

--=_82A17EE0.DDBCE34A--



