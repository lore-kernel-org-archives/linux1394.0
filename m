Message-Id: <s2b2dc71.046@EMAIL>
From: "Prashant M Alange" <alangemp@myw.ltindia.com>
Subject: IEEE1394: Video1394 and ohci driver
Mime-Version: 1.0
Content-Type: multipart/alternative; boundary="=_1E3DE309.6E0F508D"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 17 01:49:25 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a MIME message. If you are reading this text, you may want to 
consider changing to a mail reader or gateway that understands how to 
properly handle MIME multipart messages.

--=_1E3DE309.6E0F508D
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi,One of my project includes providing ieee1394 support for embedded produ=
ct.This 1394 subsytem would be used for video application to capture images=
 from firewire devices.This involves  TI TSB12LV32IPZ controller and TSB41A=
B3IPSP PHY. I got the patch for gpl2lynx driver and config-rom version from=
 linux1394 site. I am hoping that this gp2lynx driver would work directly w=
ithout any problem but I have following doubts...  1) Has anyone used this =
gp2lynx driver and experienced any problem?     Most probably it would be A=
RM processor. 2) My idea of implementing this is to use        video1394.o =
       ieee1394.o        gpl2lynx.o     above drivers and an application th=
at communicates to video1394 driver to capture the data from firewire devic=
e.   But I came across a FAQ on that says video1394 driver works only with =
ohci driver. I do not understand the relation between the video1394     and=
 ohci driver. My understanding is the video driver would use the functional=
ities offered by ieee1394 driver and so video driver is isolated    from th=
e hardware driver.    Can anybody tell me as to why this driver is dependen=
t on ohci driver? If so then how can I achieve my purpose of video applicat=
ion with     gpl2lynx driver? 3) How to test this iee1394 subsytem on embed=
ded product during development? Since I am new to ieee1394, it would be ver=
y helpful for me to go ahead if you can shed some light on this. Thanks in =
advance.Prashant


--=_1E3DE309.6E0F508D
Content-Transfer-Encoding: quoted-printable
Content-Description: HTML
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2800.1498" name=3DGENERATOR></HEAD>
<BODY style=3D"MARGIN-TOP: 2px; FONT: 8pt Tahoma; MARGIN-LEFT: 2px">
<DIV><FONT size=3D2>
<P class=3DMsoNormal style=3D"MARGIN: 1.5pt 0in 0pt 1.5pt; TEXT-ALIGN: left=
"=20
align=3Dleft><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">Hi,</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma; mso-fareast-font-family: 'Ari=
al Unicode MS'"><?xml:namespace=20
prefix =3D o ns =3D "urn:schemas-microsoft-com:office:office"=20
/><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">One of&nbsp;my=20
project&nbsp;includes providing ieee1394 support for embedded=20
product.</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">This 1394 subsyte=
m would=20
be&nbsp;used for video application to capture images from firewire=20
devices.</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">This involves&nbs=
p; TI=20
</SPAN><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">TSB12LV32IPZ=20
</SPAN><SPAN style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">cont=
roller=20
and </SPAN><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">TSB41AB3IPSP PHY=
.=20
</SPAN><SPAN style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPA=
N></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">I got the patch =
for=20
gpl2lynx driver and config-rom version&nbsp;from linux1394 site. I am hopin=
g=20
that this gp2lynx driver would work directly without any problem but I have=
=20
following doubts... </SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial"></SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN>&nbsp;</P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">1) Has anyone us=
ed this=20
gp2lynx driver and experienced any problem?</SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial"></SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p>&nbsp;&nbsp;&nbsp;&nbsp;=
 Most=20
probably it would be ARM processor.</o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN>&nbsp;</P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">2) My idea of=20
implementing this&nbsp;is to&nbsp;use</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;=20
video1394.o</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;=20
ieee1394.o</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-family: Arial">&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;=20
gpl2lynx.o &nbsp;</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">&nbsp;&nbsp; abov=
e=20
drivers and an application that communicates to video1394 driver to capture=
 the=20
data from firewire device.</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">&nbsp;&nbsp; But =
I came=20
across a FAQ on that says video1394 driver works only with ohci driver. I d=
o not=20
understand the relation between the video1394&nbsp; </SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">&nbsp;&nbsp; and =
ohci=20
driver. My understanding is the video driver would use the functionalities=
=20
offered by ieee1394 driver and so video driver is isolated </SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">&nbsp;&nbsp; from=
 the=20
hardware driver.&nbsp;</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">&nbsp;&nbsp; Can =
anybody=20
tell me as to why this driver is dependent on ohci driver? If so then how c=
an I=20
achieve my purpose of video application with&nbsp; </SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">&nbsp;&nbsp; gpl2=
lynx=20
driver?</SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt"></SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN>&nbsp;</P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">3) How to test=20
this&nbsp;iee1394 subsytem on embedded product during development?</SPAN><S=
PAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma">&nbsp;<o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">Since I am new to=
=20
ieee1394, it would be very helpful for me to go ahead if you can shed some =
light=20
on this.</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma">&nbsp;<o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">Thanks in=20
advance.</SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P>
<P class=3DMsoNormal style=3D"MARGIN: 0in 0in 0pt 1.5pt"><SPAN=20
style=3D"FONT-FAMILY: Tahoma; mso-bidi-font-size: 10.0pt">Prashant</SPAN><S=
PAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Tahoma"><o:p></o:p></SPAN></P></FONT>=
</DIV></BODY></HTML>

--=_1E3DE309.6E0F508D--



