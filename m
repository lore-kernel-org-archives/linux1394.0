content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C3FB13.BA69656D"
Subject: RE: DAC-100 and Bus Resets.
Message-ID: <9AB22454EB544F42AB0AEFF44DB325EF0AD03C@dlee2k05.ent.ti.com>
From: "Curran, Dominic" <dcurran@ti.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 12:30:09 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------_=_NextPart_001_01C3FB13.BA69656D
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

=20
It may not be the bus reset that is really needed...it maybe that you
need to change the oPCR. Are you already doing this ?
=20
dom

	-----Original Message-----
	From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Judd
Tracy
	Sent: Tuesday, February 24, 2004 12:43 PM
	To: Linux1394-Devel
	Subject: DAC-100 and Bus Resets.
=09
=09
	I am trying to get our dac-100 to change to analog input through
software, but am having some problems.  To change the dac-100 you need
it issue an avc play command to it, and when I do that you can see the
dac change modes, but I can still not receive input from it.  The only
way I have figured to receive input from it is to cause a bus reset.
Both pulling the cable or removing the ohci modules seems to work but
forcing a reset through libraw does not seen to work.  I was wondering
if anyone else has experienced such problems or knows a solution.  Any
help would be appreciated.  Thanks
=09=20
=09=20
	Judd Tracy
	Assistant in Simulation
	Institute for Simulation and Training
	University of Central Florida
	jtracy@ist.ucf.edu


------_=_NextPart_001_01C3FB13.BA69656D
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD><TITLE>Message</TITLE>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Dus-ascii">
<META content=3D"MSHTML 6.00.2800.1106" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=3D#ffffff>
<DIV><FONT face=3DArial color=3D#0000ff size=3D2></FONT>&nbsp;</DIV>
<DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000ff si=
ze=3D2>It may=20
not be the bus reset that is really needed...it maybe that you need to chan=
ge=20
the oPCR. Are you already doing this ?</FONT></SPAN></DIV>
<DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2>dom</FONT></SPAN></DIV>
<BLOCKQUOTE dir=3Dltr style=3D"MARGIN-RIGHT: 0px">
  <DIV></DIV>
  <DIV class=3DOutlookMessageHeader lang=3Den-us dir=3Dltr align=3Dleft><FO=
NT=20
  face=3DTahoma size=3D2>-----Original Message-----<BR><B>From:</B>=20
  linux1394-devel-admin@lists.sourceforge.net=20
  [mailto:linux1394-devel-admin@lists.sourceforge.net] <B>On Behalf Of </B>=
Judd=20
  Tracy<BR><B>Sent:</B> Tuesday, February 24, 2004 12:43 PM<BR><B>To:</B>=20
  Linux1394-Devel<BR><B>Subject:</B> DAC-100 and Bus=20
Resets.<BR><BR></FONT></DIV>
  <DIV><FONT face=3DArial size=3D2>I am trying to get our dac-100 to change=
 to=20
  analog input through software, but am having some problems.&nbsp; To chan=
ge=20
  the dac-100 you need it issue an avc play command to it, and when I do th=
at=20
  you can see the dac change modes, but I can still not receive input from=
=20
  it.&nbsp; The only way I have figured to receive input from it is to caus=
e a=20
  bus reset.&nbsp; Both pulling the cable or removing the ohci modules seem=
s to=20
  work but forcing a reset through libraw does not seen to work.&nbsp; I wa=
s=20
  wondering if anyone else has experienced such problems or knows a=20
  solution.&nbsp; Any help would be appreciated.&nbsp; Thanks</FONT></DIV>
  <DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
  <DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
  <DIV><FONT face=3DArial size=3D2>Judd Tracy<BR>Assistant in=20
  Simulation<BR>Institute for Simulation and Training<BR>University of Cent=
ral=20
  Florida<BR><A=20
  href=3D"mailto:jtracy@ist.ucf.edu">jtracy@ist.ucf.edu</A></FONT></DIV></BLOCK=
QUOTE></BODY></HTML>
=00=

------_=_NextPart_001_01C3FB13.BA69656D--



