Message-ID: <00c701c3fb06$12a0a7c0$e0c2aa84@fusion>
From: "Judd Tracy" <jtracy@ist.ucf.edu>
Subject: DAC-100 and Bus Resets.
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_00C4_01C3FADC.20EB3360"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 10:53:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------=_NextPart_000_00C4_01C3FADC.20EB3360
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

I am trying to get our dac-100 to change to analog input through software, =
but am having some problems.  To change the dac-100 you need it issue an av=
c play command to it, and when I do that you can see the dac change modes, =
but I can still not receive input from it.  The only way I have figured to =
receive input from it is to cause a bus reset.  Both pulling the cable or r=
emoving the ohci modules seems to work but forcing a reset through libraw d=
oes not seen to work.  I was wondering if anyone else has experienced such =
problems or knows a solution.  Any help would be appreciated.  Thanks


Judd Tracy
Assistant in Simulation
Institute for Simulation and Training
University of Central Florida
jtracy@ist.ucf.edu=

------=_NextPart_000_00C4_01C3FADC.20EB3360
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
<DIV><FONT face=3DArial size=3D2>I am trying to get our dac-100 to change t=
o analog=20
input through software, but am having some problems.&nbsp; To change the da=
c-100=20
you need it issue an avc play command to it, and when I do that you can see=
 the=20
dac change modes, but I can still not receive input from it.&nbsp; The only=
 way=20
I have figured to receive input from it is to cause a bus reset.&nbsp; Both=
=20
pulling the cable or removing the ohci modules seems to work but forcing a =
reset=20
through libraw does not seen to work.&nbsp; I was wondering if anyone else =
has=20
experienced such problems or knows a solution.&nbsp; Any help would be=20
appreciated.&nbsp; Thanks</FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>Judd Tracy<BR>Assistant in Simulation<BR>I=
nstitute=20
for Simulation and Training<BR>University of Central Florida<BR><A=20
href=3D"mailto:jtracy@ist.ucf.edu">jtracy@ist.ucf.edu</A></FONT></DIV></BODY></=
HTML>

------=_NextPart_000_00C4_01C3FADC.20EB3360--





