content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C3FB1A.2D67DE70"
Subject: RE: DAC-100 and Bus Resets.
Message-ID: <9AB22454EB544F42AB0AEFF44DB325EF0ACD39@dlee2k05.ent.ti.com>
From: "Curran, Dominic" <dcurran@ti.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 13:17:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Judd Tracy <jtracy@ist.ucf.edu>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------_=_NextPart_001_01C3FB1A.2D67DE70
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Ouput Plug Control Register.
=20
Defined in 61883-1. Controls a devices iso i/p & o/p, channel # that iso
data gets i/p or o/p on, etc.
=20
The best thing is for you to get hold of a spec (you might have to buy
it).
=20
However, I can help you a little.=20
First off do an async read of the oPCR[0] quadlet on the dac-100 node,
its at address FFFF F000 0984.
=20
Send the quad back to me and I'll interpret it for you, and we can see
if this is really your problem.
=20
[I assume you have a bus analyser, and already know that the dac-100 is
not spewing iso onto the bus when you issue a PLAY]
=20
dom=20=20=20

	-----Original Message-----
	From: Judd Tracy [mailto:jtracy@ist.ucf.edu]=20
	Sent: Tuesday, February 24, 2004 2:37 PM
	To: Curran, Dominic; Linux1394-Devel
	Subject: Re: DAC-100 and Bus Resets.
=09
=09
	Forgive me for my ignorance, but what is an oPCR and how do I
control it?

		----- Original Message -----=20
		From: Curran, Dominic <mailto:dcurran@ti.com>=20=20
		To: Linux1394-Devel
<mailto:linux1394-devel@lists.sourceforge.net>=20=20
		Sent: Tuesday, February 24, 2004 3:21 PM
		Subject: RE: DAC-100 and Bus Resets.
=09=09
=09=09
=09=09=20
		It may not be the bus reset that is really needed...it
maybe that you need to change the oPCR. Are you already doing this ?
=09=09=20
		dom

			-----Original Message-----
			From:
linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Judd
Tracy
			Sent: Tuesday, February 24, 2004 12:43 PM
			To: Linux1394-Devel
			Subject: DAC-100 and Bus Resets.
=09=09=09
=09=09=09
			I am trying to get our dac-100 to change to
analog input through software, but am having some problems.  To change
the dac-100 you need it issue an avc play command to it, and when I do
that you can see the dac change modes, but I can still not receive input
from it.  The only way I have figured to receive input from it is to
cause a bus reset.  Both pulling the cable or removing the ohci modules
seems to work but forcing a reset through libraw does not seen to work.
I was wondering if anyone else has experienced such problems or knows a
solution.  Any help would be appreciated.  Thanks
=09=09=09=20
=09=09=09=20
			Judd Tracy
			Assistant in Simulation
			Institute for Simulation and Training
			University of Central Florida
			jtracy@ist.ucf.edu


------_=_NextPart_001_01C3FB1A.2D67DE70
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
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff si=
ze=3D2>Ouput=20
Plug Control&nbsp;Register.</FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2>Defined in 61883-1. Controls a devices iso i/p &amp; o/p, channel =
# that=20
iso data gets i/p or&nbsp;o/p on, etc.</FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff si=
ze=3D2>The=20
best thing is for you to get hold of a spec (you might have to buy=20
it).</FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2>However, I can help you a little. </FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff si=
ze=3D2>First=20
off do an async read of the oPCR[0] quadlet on the dac-100 node, its at add=
ress=20
FFFF F000 0984.</FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2>Send&nbsp;the quad back to me and I'll interpret it for you, and w=
e can=20
see if this is really your problem.</FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff si=
ze=3D2>[I=20
assume you have a bus analyser, and already know that the dac-100 is not sp=
ewing=20
iso onto the bus when you issue a PLAY]</FONT></SPAN></DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D435505420-24022004><FONT face=3DArial color=3D#0000ff=20
size=3D2>dom&nbsp;&nbsp; </FONT></SPAN></DIV>
<BLOCKQUOTE dir=3Dltr style=3D"MARGIN-RIGHT: 0px">
  <DIV></DIV>
  <DIV class=3DOutlookMessageHeader lang=3Den-us dir=3Dltr align=3Dleft><FO=
NT=20
  face=3DTahoma size=3D2>-----Original Message-----<BR><B>From:</B> Judd Tr=
acy=20
  [mailto:jtracy@ist.ucf.edu] <BR><B>Sent:</B> Tuesday, February 24, 2004 2:3=
7=20
  PM<BR><B>To:</B> Curran, Dominic; Linux1394-Devel<BR><B>Subject:</B> Re:=
=20
  DAC-100 and Bus Resets.<BR><BR></FONT></DIV>
  <DIV><FONT face=3DArial size=3D2>Forgive me for my ignorance, but what is=
 an oPCR=20
  and how do I control it?</FONT></DIV>
  <BLOCKQUOTE dir=3Dltr=20
  style=3D"PADDING-RIGHT: 0px; PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-=
LEFT: #000000 2px solid; MARGIN-RIGHT: 0px">
    <DIV style=3D"FONT: 10pt arial">----- Original Message ----- </DIV>
    <DIV=20
    style=3D"BACKGROUND: #e4e4e4; FONT: 10pt arial; font-color: black"><B>F=
rom:</B>=20
    <A title=3Ddcurran@ti.com href=3D"mailto:dcurran@ti.com">Curran, =
Dominic</A>=20
    </DIV>
    <DIV style=3D"FONT: 10pt arial"><B>To:</B> <A=20
    title=3Dlinux1394-devel@lists.sourceforge.net=20
    href=3D"mailto:linux1394-devel@lists.sourceforge.net">Linux1394-Devel</=
A>=20
    </DIV>
    <DIV style=3D"FONT: 10pt arial"><B>Sent:</B> Tuesday, February 24, 2004=
 3:21=20
    PM</DIV>
    <DIV style=3D"FONT: 10pt arial"><B>Subject:</B> RE: DAC-100 and Bus=20
    Resets.</DIV>
    <DIV><FONT face=3DArial color=3D#0000ff size=3D2></FONT><BR></DIV>
    <DIV><FONT face=3DArial color=3D#0000ff size=3D2></FONT>&nbsp;</DIV>
    <DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000f=
f size=3D2>It=20
    may not be the bus reset that is really needed...it maybe that you need=
 to=20
    change the oPCR. Are you already doing this ?</FONT></SPAN></DIV>
    <DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000f=
f=20
    size=3D2></FONT></SPAN>&nbsp;</DIV>
    <DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000f=
f=20
    size=3D2>dom</FONT></SPAN></DIV>
    <BLOCKQUOTE dir=3Dltr style=3D"MARGIN-RIGHT: 0px">
      <DIV></DIV>
      <DIV class=3DOutlookMessageHeader lang=3Den-us dir=3Dltr align=3Dleft=
><FONT=20
      face=3DTahoma size=3D2>-----Original Message-----<BR><B>From:</B> <A=
=20
      href=3D"mailto:linux1394-devel-admin@lists.sourceforge.net">linux1394=
-devel-admin@lists.sourceforge.net</A>=20
      [mailto:linux1394-devel-admin@lists.sourceforge.net] <B>On Behalf Of=
=20
      </B>Judd Tracy<BR><B>Sent:</B> Tuesday, February 24, 2004 12:43=20
      PM<BR><B>To:</B> Linux1394-Devel<BR><B>Subject:</B> DAC-100 and Bus=20
      Resets.<BR><BR></FONT></DIV>
      <DIV><FONT face=3DArial size=3D2>I am trying to get our dac-100 to ch=
ange to=20
      analog input through software, but am having some problems.&nbsp; To=
=20
      change the dac-100 you need it issue an avc play command to it, and w=
hen I=20
      do that you can see the dac change modes, but I can still not receive=
=20
      input from it.&nbsp; The only way I have figured to receive input fro=
m it=20
      is to cause a bus reset.&nbsp; Both pulling the cable or removing the=
 ohci=20
      modules seems to work but forcing a reset through libraw does not see=
n to=20
      work.&nbsp; I was wondering if anyone else has experienced such probl=
ems=20
      or knows a solution.&nbsp; Any help would be appreciated.&nbsp;=20
      Thanks</FONT></DIV>
      <DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
      <DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
      <DIV><FONT face=3DArial size=3D2>Judd Tracy<BR>Assistant in=20
      Simulation<BR>Institute for Simulation and Training<BR>University of=
=20
      Central Florida<BR><A=20
      href=3D"mailto:jtracy@ist.ucf.edu">jtracy@ist.ucf.edu</A></FONT></DIV></B=
LOCKQUOTE></BLOCKQUOTE></BLOCKQUOTE></BODY></HTML>
=00=

------_=_NextPart_001_01C3FB1A.2D67DE70--



