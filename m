Message-ID: <002b01c46411$b0ef2220$0201a8c0@ecksloul>
From: "Thiago Ganzarolli da Silva" <batganza@uol.com.br>
Subject: video1394 running on RTLinux
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0028_01C463F8.8B1ED770"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  7 04:02:14 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0028_01C463F8.8B1ED770
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hello,

We have been experiencing problems while trying to run dma video capture (l=
ibdc version is 9.0.4) on a machine with the latest RTLinux (real time) ker=
nel (2.4.24-rtl3.2-pre3).
It's a embedded control system, so Linux is installed on a PC104 architectu=
re.
We have the capture/processing/display process (that has been recently deve=
loped) and the old control routines based on GPS, which also does telemetry=
. This last routines are actually a real time module, whereas capture is no=
t.
We can run them just fine separately, but when we try to run both, we get a=
 crash. Lately, just the real time module is crashing. Any ideas of how are=
 they interacting in order to cause this? (we haven't linked them yet, so t=
here is no explicit interaction).

Has anyone ever tried to run ieee1394 in a environment similar to this one,=
 or even on a RTLinux or real time system?
Does anyone know problems that can arise from this configuration?

Best regards,

Thiago Ganzarolli da Silva
Division of Computer Vision and Robotics
CenPRA - MCT
Computer Engineering - Unicamp=

------=_NextPart_000_0028_01C463F8.8B1ED770
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2800.1400" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=3D#ffffff>
<DIV><FONT face=3DArial size=3D2>Hello,</FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>We have been experiencing problems while t=
rying to=20
run dma video capture (libdc version is 9.0.4) on a machine with the latest=
=20
RTLinux (real time)&nbsp;kernel (2.4.24-rtl3.2-pre3).</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>It's a embedded control=20
system,&nbsp;so&nbsp;Linux&nbsp;is installed on a PC104=20
architecture.</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>We have the capture/processing/display&nbs=
p;process=20
(that has been recently developed) and the old control routines based on GP=
S,=20
which&nbsp;also does&nbsp;telemetry. This last routines are actually a real=
 time=20
module, whereas capture is not.</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>We can run them just fine&nbsp;separately,=
 but when=20
we try to run both, we get a crash. Lately, just the real time module is=20
crashing. Any ideas of how&nbsp;are they interacting in order to cause this=
? (we=20
haven't linked them yet, so there is no explicit interaction).</FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>Has anyone ever tried to run ieee1394 in a=
=20
environment similar to this one, or even on a RTLinux or real time=20
system?</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>Does anyone know problems that can arise f=
rom this=20
configuration?</FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>Best regards,</FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>Thiago Ganzarolli da Silva</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>Division of Computer Vision and=20
Robotics</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>CenPRA - MCT</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>Computer Engineering -=20
Unicamp</FONT></DIV></BODY></HTML>

------=_NextPart_000_0028_01C463F8.8B1ED770--




