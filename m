Message-ID: <00f301c3fb15$fd0082e0$e0c2aa84@fusion>
From: "Judd Tracy" <jtracy@ist.ucf.edu>
References: <9AB22454EB544F42AB0AEFF44DB325EF0AD03C@dlee2k05.ent.ti.com>
Subject: Re: DAC-100 and Bus Resets.
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_00F0_01C3FAEC.13DE2FA0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 12:47:12 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Curran, Dominic" <dcurran@ti.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------=_NextPart_000_00F0_01C3FAEC.13DE2FA0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

MessageForgive me for my ignorance, but what is an oPCR and how do I contro=
l it?
  ----- Original Message -----=20
  From: Curran, Dominic=20
  To: Linux1394-Devel=20
  Sent: Tuesday, February 24, 2004 3:21 PM
  Subject: RE: DAC-100 and Bus Resets.



  It may not be the bus reset that is really needed...it maybe that you nee=
d to change the oPCR. Are you already doing this ?

  dom
    -----Original Message-----
    From: linux1394-devel-admin@lists.sourceforge.net [mailto:linux1394-dev=
el-admin@lists.sourceforge.net] On Behalf Of Judd Tracy
    Sent: Tuesday, February 24, 2004 12:43 PM
    To: Linux1394-Devel
    Subject: DAC-100 and Bus Resets.


    I am trying to get our dac-100 to change to analog input through softwa=
re, but am having some problems.  To change the dac-100 you need it issue a=
n avc play command to it, and when I do that you can see the dac change mod=
es, but I can still not receive input from it.  The only way I have figured=
 to receive input from it is to cause a bus reset.  Both pulling the cable =
or removing the ohci modules seems to work but forcing a reset through libr=
aw does not seen to work.  I was wondering if anyone else has experienced s=
uch problems or knows a solution.  Any help would be appreciated.  Thanks


    Judd Tracy
    Assistant in Simulation
    Institute for Simulation and Training
    University of Central Florida
    jtracy@ist.ucf.edu=

------=_NextPart_000_00F0_01C3FAEC.13DE2FA0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD><TITLE>Message</TITLE>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2800.1400" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=3D#ffffff>
<DIV><FONT face=3DArial size=3D2>Forgive me for my ignorance, but what is a=
n oPCR=20
and how do I control it?</FONT></DIV>
<BLOCKQUOTE dir=3Dltr=20
style=3D"PADDING-RIGHT: 0px; PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LE=
FT: #000000 2px solid; MARGIN-RIGHT: 0px">
  <DIV style=3D"FONT: 10pt arial">----- Original Message ----- </DIV>
  <DIV=20
  style=3D"BACKGROUND: #e4e4e4; FONT: 10pt arial; font-color: black"><B>Fro=
m:</B>=20
  <A title=3Ddcurran@ti.com href=3D"mailto:dcurran@ti.com">Curran, Do=
minic</A>=20
</DIV>
  <DIV style=3D"FONT: 10pt arial"><B>To:</B> <A=20
  title=3Dlinux1394-devel@lists.sourceforge.net=20
  href=3D"mailto:linux1394-devel@lists.sourceforge.net">Linux1394-Devel</A>=
 </DIV>
  <DIV style=3D"FONT: 10pt arial"><B>Sent:</B> Tuesday, February 24, 2004 3=
:21=20
  PM</DIV>
  <DIV style=3D"FONT: 10pt arial"><B>Subject:</B> RE: DAC-100 and Bus=20
Resets.</DIV>
  <DIV><BR></DIV>
  <DIV><FONT face=3DArial color=3D#0000ff size=3D2></FONT>&nbsp;</DIV>
  <DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000ff =
size=3D2>It=20
  may not be the bus reset that is really needed...it maybe that you need t=
o=20
  change the oPCR. Are you already doing this ?</FONT></SPAN></DIV>
  <DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000ff=
=20
  size=3D2></FONT></SPAN>&nbsp;</DIV>
  <DIV><SPAN class=3D192391820-24022004><FONT face=3DArial color=3D#0000ff=
=20
  size=3D2>dom</FONT></SPAN></DIV>
  <BLOCKQUOTE dir=3Dltr style=3D"MARGIN-RIGHT: 0px">
    <DIV></DIV>
    <DIV class=3DOutlookMessageHeader lang=3Den-us dir=3Dltr align=3Dleft><=
FONT=20
    face=3DTahoma size=3D2>-----Original Message-----<BR><B>From:</B> <A=20
    href=3D"mailto:linux1394-devel-admin@lists.sourceforge.net">linux1394-d=
evel-admin@lists.sourceforge.net</A>=20
    [mailto:linux1394-devel-admin@lists.sourceforge.net] <B>On Behalf Of=20
    </B>Judd Tracy<BR><B>Sent:</B> Tuesday, February 24, 2004 12:43=20
    PM<BR><B>To:</B> Linux1394-Devel<BR><B>Subject:</B> DAC-100 and Bus=20
    Resets.<BR><BR></FONT></DIV>
    <DIV><FONT face=3DArial size=3D2>I am trying to get our dac-100 to chan=
ge to=20
    analog input through software, but am having some problems.&nbsp; To ch=
ange=20
    the dac-100 you need it issue an avc play command to it, and when I do =
that=20
    you can see the dac change modes, but I can still not receive input fro=
m=20
    it.&nbsp; The only way I have figured to receive input from it is to ca=
use a=20
    bus reset.&nbsp; Both pulling the cable or removing the ohci modules se=
ems=20
    to work but forcing a reset through libraw does not seen to work.&nbsp;=
 I=20
    was wondering if anyone else has experienced such problems or knows a=20
    solution.&nbsp; Any help would be appreciated.&nbsp; Thanks</FONT></DIV>
    <DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
    <DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
    <DIV><FONT face=3DArial size=3D2>Judd Tracy<BR>Assistant in=20
    Simulation<BR>Institute for Simulation and Training<BR>University of Ce=
ntral=20
    Florida<BR><A=20
    href=3D"mailto:jtracy@ist.ucf.edu">jtracy@ist.ucf.edu</A></FONT></DIV></BLO=
CKQUOTE></BLOCKQUOTE></BODY></HTML>

------=_NextPart_000_00F0_01C3FAEC.13DE2FA0--





