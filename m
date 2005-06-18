Message-Id: <s2b44d71.010@EMAIL>
From: "Prashant M Alange" <alangemp@myw.ltindia.com>
Subject: Re: IEEE1394: Video1394 and ohci driver
Mime-Version: 1.0
Content-Type: multipart/alternative; boundary="=_97B46C09.0E6F3099"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 18 04:03:56 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kberg@pobox.com
Cc: linux1394-devel@lists.sourceforge.net

This is a MIME message. If you are reading this text, you may want to 
consider changing to a mail reader or gateway that understands how to 
properly handle MIME multipart messages.

--=_97B46C09.0E6F3099
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Thanks Steve for your inputs and time.
=20
My requirement in this project is to receive isochronous packets.
In your coldfire project, have you used this driver for receiving isochrono=
us packets?
=20
Thanks again,
Prashant

>>> Steve Kinneberg <kberg@pobox.com> 06/17/05 10:13PM >>>
On Fri, 2005-06-17 at 14:21 +0530, Prashant M Alange wrote:
> Hi,
>=20
> One of my project includes providing ieee1394 support for embedded
> product.
>=20
> This 1394 subsytem would be used for video application to capture
> images from firewire devices.
>=20
> This involves  TI TSB12LV32IPZ controller and TSB41AB3IPSP PHY.=20
>=20
> I got the patch for gpl2lynx driver and config-rom version from
> linux1394 site. I am hoping that this gp2lynx driver would work
> directly without any problem but I have following doubts...=20
>=20
>=20=20
>=20
> 1) Has anyone used this gp2lynx driver and experienced any problem?
>=20
>      Most probably it would be ARM processor.


It is being used on an x86 based (little endian, MMU) embedded system
over the ISA bus and on a ColdFire based (big endian, no MMU) embedded
system.


>=20
>=20=20
>=20
> 2) My idea of implementing this is to use
>=20
>         video1394.o
>=20
>         ieee1394.o
>=20
>         gpl2lynx.o=20=20
>=20
>    above drivers and an application that communicates to video1394
> driver to capture the data from firewire device.
>=20
>    But I came across a FAQ on that says video1394 driver works only
> with ohci driver. I do not understand the relation between the
> video1394=20=20
>=20
>    and ohci driver. My understanding is the video driver would use the
> functionalities offered by ieee1394 driver and so video driver is
> isolated=20
>=20
>    from the hardware driver.=20
>=20
>    Can anybody tell me as to why this driver is dependent on ohci
> driver? If so then how can I achieve my purpose of video application
> with=20=20
>=20
>    gpl2lynx driver?


The gp2lynx driver only implements the rawiso API.  I believe that
video1394 sets up OHCI DMA contexts directly rather than using a generic
API.  It should be noted that the rawiso API in the gp2lynx driver is
not fully (aside from the asynchronous streams) as it was not a priority
for the project I was working on at the time.  Isochronous transmit was
never tested as that support hardware required was not implemented on
the devices I was developing for.

Using the GP2-Lynx chip for video will tax the CPU tremendously.  The
GP2-Lynx chip does not have any real DMA capabilities thus each packet
will generate an interrupt.  A single iso stream will generate 8000
interrupts per second on top of any interrupts from asynchronous
traffic.  Also, be aware that interrupt handlers in the Linux1394
subsystem are not exactly lightweight.  There is a fairly significant
amount of work that needs to be done in 125us before the next interrupt
comes in.

As can be read in the comments at the top of the gp2lynx.c file, the
GP2-Lynx chip has a number issues that can reduce it reliability.




>=20
>=20=20
>=20
> 3) How to test this iee1394 subsytem on embedded product during
> development?

If you're looking for kernel messages, particularly catching kernel
panics, then I suggest a simple UART for just the kernel messages.  For
interactive use, I suggest a telnet session over ethernet.

>=20
>=20=20
>=20
> Since I am new to ieee1394, it would be very helpful for me to go
> ahead if you can shed some light on this.

A few closing notes:

The data sheet for the GP2-Lynx has a few errors and last I check with
TI (over a year ago), they did not have an errata or updated versions of
the data sheet that fix the errors.  Some of those documentation errors
should be noted in gp2lynx.c.

The GP2-Lynx chip can be setup to address and byte swapping depending on
how the data lines are connected to the CPU and whether a couple of
control lines are tied high or low.  I tried to cover what I believed to
be the 4 most common (plausible) ways of wiring the chip and let the
developer choose one of those options at configuration time.  I believe
that it is possible to connect the GP2-Lynx is such a way that is not
supported by those configuration options.  If your setup is just such a
case, you will need to modify gp2lynx.c to support your setup.


>=20
>=20=20
>=20
> Thanks in advance.
>=20
> Prashant
>=20
>=20
--=20
Steve Kinneberg





--=_97B46C09.0E6F3099
Content-Transfer-Encoding: quoted-printable
Content-Description: HTML
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2800.1498" name=3DGENERATOR></HEAD>
<BODY style=3D"MARGIN-TOP: 2px; FONT: 8pt Tahoma; MARGIN-LEFT: 2px">
<DIV><FONT size=3D2></FONT>Thanks Steve for your inputs and time.</DIV>
<DIV>&nbsp;</DIV>
<DIV>My requirement in this project is to receive isochronous packets.</DIV>
<DIV>In your coldfire project, have&nbsp;you used this driver for=20
receiving&nbsp;isochronous packets?</DIV>
<DIV>&nbsp;</DIV>
<DIV>Thanks again,</DIV>
<DIV>Prashant<BR><BR>&gt;&gt;&gt; Steve Kinneberg &lt;kberg@pobox.com&gt;=20
06/17/05 10:13PM &gt;&gt;&gt;<BR>On Fri, 2005-06-17 at 14:21 +0530, Prashan=
t M=20
Alange wrote:<BR>&gt; Hi,<BR>&gt; <BR>&gt; One of my project includes provi=
ding=20
ieee1394 support for embedded<BR>&gt; product.<BR>&gt; <BR>&gt; This 1394=20
subsytem would be used for video application to capture<BR>&gt; images from=
=20
firewire devices.<BR>&gt; <BR>&gt; This involves&nbsp; TI TSB12LV32IPZ=20
controller and TSB41AB3IPSP PHY. <BR>&gt; <BR>&gt; I got the patch for gpl2=
lynx=20
driver and config-rom version from<BR>&gt; linux1394 site. I am hoping that=
 this=20
gp2lynx driver would work<BR>&gt; directly without any problem but I have=20
following doubts... <BR>&gt; <BR>&gt;&nbsp; <BR>&gt; <BR>&gt; 1) Has anyone=
 used=20
this gp2lynx driver and experienced any problem?<BR>&gt;=20
<BR>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Most probably it would be ARM=20
processor.<BR><BR><BR>It is being used on an x86 based (little endian, MMU)=
=20
embedded system<BR>over the ISA bus and on a ColdFire based (big endian, no=
 MMU)=20
embedded<BR>system.<BR><BR><BR>&gt; <BR>&gt;&nbsp; <BR>&gt; <BR>&gt; 2) My =
idea=20
of implementing this is to use<BR>&gt;=20
<BR>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; video1394.o<BR>&gt=
;=20
<BR>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ieee1394.o<BR>&gt;=
=20
<BR>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gpl2lynx.o&nbsp;=20
<BR>&gt; <BR>&gt;&nbsp;&nbsp;&nbsp; above drivers and an application that=20
communicates to video1394<BR>&gt; driver to capture the data from firewire=
=20
device.<BR>&gt; <BR>&gt;&nbsp;&nbsp;&nbsp; But I came across a FAQ on that =
says=20
video1394 driver works only<BR>&gt; with ohci driver. I do not understand t=
he=20
relation between the<BR>&gt; video1394&nbsp; <BR>&gt; <BR>&gt;&nbsp;&nbsp;&=
nbsp;=20
and ohci driver. My understanding is the video driver would use the<BR>&gt;=
=20
functionalities offered by ieee1394 driver and so video driver is<BR>&gt;=20
isolated <BR>&gt; <BR>&gt;&nbsp;&nbsp;&nbsp; from the hardware driver. <BR>=
&gt;=20
<BR>&gt;&nbsp;&nbsp;&nbsp; Can anybody tell me as to why this driver is=20
dependent on ohci<BR>&gt; driver? If so then how can I achieve my purpose o=
f=20
video application<BR>&gt; with&nbsp; <BR>&gt; <BR>&gt;&nbsp;&nbsp;&nbsp;=20
gpl2lynx driver?<BR><BR><BR>The gp2lynx driver only implements the rawiso=20
API.&nbsp; I believe that<BR>video1394 sets up OHCI DMA contexts directly r=
ather=20
than using a generic<BR>API.&nbsp; It should be noted that the rawiso API i=
n the=20
gp2lynx driver is<BR>not fully (aside from the asynchronous streams) as it =
was=20
not a priority<BR>for the project I was working on at the time.&nbsp;=20
Isochronous transmit was<BR>never tested as that support hardware required =
was=20
not implemented on<BR>the devices I was developing for.<BR><BR>Using the=20
GP2-Lynx chip for video will tax the CPU tremendously.&nbsp; The<BR>GP2-Lyn=
x=20
chip does not have any real DMA capabilities thus each packet<BR>will gener=
ate=20
an interrupt.&nbsp; A single iso stream will generate 8000<BR>interrupts pe=
r=20
second on top of any interrupts from asynchronous<BR>traffic.&nbsp; Also, b=
e=20
aware that interrupt handlers in the Linux1394<BR>subsystem are not exactly=
=20
lightweight.&nbsp; There is a fairly significant<BR>amount of work that nee=
ds to=20
be done in 125us before the next interrupt<BR>comes in.<BR><BR>As can be re=
ad in=20
the comments at the top of the gp2lynx.c file, the<BR>GP2-Lynx chip has a n=
umber=20
issues that can reduce it reliability.<BR><BR><BR><BR><BR>&gt; <BR>&gt;&nbs=
p;=20
<BR>&gt; <BR>&gt; 3) How to test this iee1394 subsytem on embedded product=
=20
during<BR>&gt; development?<BR><BR>If you're looking for kernel messages,=20
particularly catching kernel<BR>panics, then I suggest a simple UART for ju=
st=20
the kernel messages.&nbsp; For<BR>interactive use, I suggest a telnet sessi=
on=20
over ethernet.<BR><BR>&gt; <BR>&gt;&nbsp; <BR>&gt; <BR>&gt; Since I am new =
to=20
ieee1394, it would be very helpful for me to go<BR>&gt; ahead if you can sh=
ed=20
some light on this.<BR><BR>A few closing notes:<BR><BR>The data sheet for t=
he=20
GP2-Lynx has a few errors and last I check with<BR>TI (over a year ago), th=
ey=20
did not have an errata or updated versions of<BR>the data sheet that fix th=
e=20
errors.&nbsp; Some of those documentation errors<BR>should be noted in=20
gp2lynx.c.<BR><BR>The GP2-Lynx chip can be setup to address and byte swappi=
ng=20
depending on<BR>how the data lines are connected to the CPU and whether a c=
ouple=20
of<BR>control lines are tied high or low.&nbsp; I tried to cover what I bel=
ieved=20
to<BR>be the 4 most common (plausible) ways of wiring the chip and let=20
the<BR>developer choose one of those options at configuration time.&nbsp; I=
=20
believe<BR>that it is possible to connect the GP2-Lynx is such a way that i=
s=20
not<BR>supported by those configuration options.&nbsp; If your setup is jus=
t=20
such a<BR>case, you will need to modify gp2lynx.c to support your=20
setup.<BR><BR><BR>&gt; <BR>&gt;&nbsp; <BR>&gt; <BR>&gt; Thanks in=20
advance.<BR>&gt; <BR>&gt; Prashant<BR>&gt; <BR>&gt; <BR>-- <BR>Steve=20
Kinneberg<BR><BR><BR></DIV></BODY></HTML>

--=_97B46C09.0E6F3099--



