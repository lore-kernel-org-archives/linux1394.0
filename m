Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C810D2.91DD8BC0"
Subject: Agere Card and Repeaters (point grey)
Date: Wed, 17 Oct 2007 11:29:55 -0400
Message-ID: <3837A13D3DF08A4DB16A6B40F5607679895F60@spacemail.space.nrl.navy.mil>
From: "Billy Wagner (Contractor)" <billy.wagner@nrl.navy.mil>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C810D2.91DD8BC0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi!

=20

 This is digging up an old thread, but I have the same problem posted
here:=20

http://marc.info/?l=3Dlinux1394-devel&m=3D117760544114990&w=3D2

=20

=20

 I have a system with Agere chipsets, and when I try to put a repeater
in the system, my system hangs on calls to dc1394_find_cameras (and its
v1 equivalents)...

 To help diagnose, we attached a packet sniffer on the line. It appears
that, as the computer checks the 1394 nodes for "Cameraicity", when it
hits the repeaters, they time out (The repeaters are FireNEX cat5
repeaters). Strangely, under Windows there is no problem, only under
Linux

=20

 While switching cards (and chipsets) probably will solve the problem,
my employers would probably like more of an explanation as to the source
of the problem. Does anyone have an idea on why this problem may be
occurring?

=20

Thanks

=20

Billy Wagner

=20


------_=_NextPart_001_01C810D2.91DD8BC0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0mm;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman";}
a:link, span.MsoHyperlink
	{color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{color:purple;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:Arial;
	color:windowtext;}
@page Section1
	{size:612.0pt 792.0pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Hi!<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>&nbsp;This is digging up an old thread, but I have the s=
ame
problem posted here: <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>http://marc.info/?l=3Dlinux1394-devel&amp;m=3D1177605441=
14990&amp;w=3D2<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>&nbsp;I have a system with Agere chipsets, and when I tr=
y to put
a repeater in the system, my system hangs on calls to dc1394_find_cameras (=
and
its v1 equivalents)&#8230;<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>&nbsp;To help diagnose, we attached a packet sniffer on =
the line.
It appears that, as the computer checks the 1394 nodes for &#8220;Cameraici=
ty&#8221;,
when it hits the repeaters, they time out (The repeaters are FireNEX cat5
repeaters). Strangely, under Windows there is no problem, only under Linux<=
o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>&nbsp;While switching cards (and chipsets) probably will=
 solve
the problem, my employers would probably like more of an explanation as to =
the
source of the problem. Does anyone have an idea on why this problem may be =
occurring?<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Thanks<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Billy Wagner</span></font><o:p></o:p></p>

<p class=3DMsoNormal><font size=3D3 face=3D"Times New Roman"><span style=3D=
'font-size:
12.0pt'><o:p>&nbsp;</o:p></span></font></p>

</div>

</body>

</html>

------_=_NextPart_001_01C810D2.91DD8BC0--



