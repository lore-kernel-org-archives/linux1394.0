Message-Id: <200410130823.i9D8NTW03197@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: FW: RE: Hard realtime use of linux1394 libraries...
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_000C_01C4B10E.AAD12BF0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 13 01:28:09 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_000C_01C4B10E.AAD12BF0
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: quoted-printable

=20

=20

  _____=20=20

From: Zhang Yuchen [mailto:y.zhang-4@student.utwente.nl]=20
Sent: 2004=C4=EA10=D4=C213=C8=D5 9:51
To: 'herman.bruyninckx@mech.kuleuven.ac.be'
Cc: 'linux1394=A3=ADdevel@lists.sourceforge.net'
Subject: RE: Hard realtime use of linux1394 libraries...

=20

> I'm interested in doing real hard realtime interfacing between a camera
and a control computer via firewire. The isochronous mode is perfect > for
that, but I cannot find exact information about how to make sure my driver
can use that mode (exclusively)...

=20

> Are there any people that have some experience to share about realtime use
of the firewire drivers?

I am working on using Firewire in real time control now as my MSc final
project. The step I take first is to port firewire to RTnet, because
firewire has Ethernet emulation, and RTnet is a rtai based real time
Ethernet module stack in Linux kernel space.=20

=20

For your application, isochronous mode is right choice. If you have only two
nodes: camera and computer, then you don=A1=AFt have any indeterministic
arbitration problem. Sth else to make it real time are avoiding dynamic
memory allocation, giving your application highest priority and lock it in
the memory. For the real time driver, there hasn=A1=AFt been any available.=
 So
what I am making now could be the first, although it is not good to be the
final solution. (To keep the RTnet unmodified, we do the Ethernet emulation
first, but later, the Ethernet part should be skipped).=20

=20

Zhang Yuchen

MSc Student

Control Engineering Group

University of Twente

The Netherlands

=20

=20


------=_NextPart_000_000C_01C4B10E.AAD12BF0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:st1=3D"urn:schemas-microsoft-com:office:smarttags" xmlns=3D"http://ww=
w.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; charset=3Dgb2312">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<!--[if !mso]>
<style>
v\:* {behavior:url(#default#VML);}
o\:* {behavior:url(#default#VML);}
w\:* {behavior:url(#default#VML);}
.shape {behavior:url(#default#VML);}
</style>
<![endif]--><o:SmartTagType
 namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags" name=3D"countr=
y-region"/>
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"PlaceName"/>
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"PlaceType"/>
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"place"/>
<!--[if !mso]>
<style>
st1\:*{behavior:url(#default#ieooui) }
</style>
<![endif]-->
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:=CB=CE=CC=E5;
	panose-1:2 1 6 0 3 1 1 1 1 1;}
@font-face
	{font-family:Tahoma;
	panose-1:2 11 6 4 3 5 4 4 2 4;}
@font-face
	{font-family:"\@=CB=CE=CC=E5";
	panose-1:2 1 6 0 3 1 1 1 1 1;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:justify;
	text-justify:inter-ideograph;
	font-size:10.5pt;
	font-family:"Times New Roman";}
h1
	{margin-top:6.0pt;
	margin-right:0cm;
	margin-bottom:6.0pt;
	margin-left:0cm;
	page-break-after:avoid;
	font-size:20.0pt;
	font-family:"Times New Roman";}
h2
	{margin-top:12.0pt;
	margin-right:0cm;
	margin-bottom:3.0pt;
	margin-left:0cm;
	page-break-after:avoid;
	font-size:16.0pt;
	font-family:"Times New Roman";}
h3
	{mso-margin-top-alt:auto;
	margin-right:0cm;
	margin-bottom:0cm;
	margin-left:-9.0pt;
	margin-bottom:.0001pt;
	text-align:justify;
	text-justify:inter-ideograph;
	font-size:16.0pt;
	font-family:"Times New Roman";
	color:black;}
h4
	{margin-top:12.0pt;
	margin-right:0cm;
	margin-bottom:3.0pt;
	margin-left:0cm;
	page-break-after:avoid;
	font-size:14.0pt;
	font-family:"Times New Roman";}
p.MsoToc1, li.MsoToc1, div.MsoToc1
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:18.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.MsoToc2, li.MsoToc2, div.MsoToc2
	{margin-top:0cm;
	margin-right:0cm;
	margin-bottom:0cm;
	margin-left:12.0pt;
	margin-bottom:.0001pt;
	font-size:16.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.MsoToc3, li.MsoToc3, div.MsoToc3
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:16.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.MsoToc4, li.MsoToc4, div.MsoToc4
	{margin-top:0cm;
	margin-right:0cm;
	margin-bottom:0cm;
	margin-left:36.0pt;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman";}
p.MsoCaption, li.MsoCaption, div.MsoCaption
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:10.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.MsoBodyText, li.MsoBodyText, div.MsoBodyText
	{margin-top:0cm;
	margin-right:0cm;
	margin-bottom:6.0pt;
	margin-left:0cm;
	font-size:12.0pt;
	font-family:"Times New Roman";}
p.MsoBodyText2, li.MsoBodyText2, div.MsoBodyText2
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:justify;
	text-justify:inter-ideograph;
	font-size:12.0pt;
	font-family:"Times New Roman";}
p.MsoBodyText3, li.MsoBodyText3, div.MsoBodyText3
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:justify;
	text-justify:inter-ideograph;
	font-size:9.0pt;
	font-family:"Times New Roman";}
a:link, span.MsoHyperlink
	{color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{color:purple;
	text-decoration:underline;}
p.StyleCaptionCentered, li.StyleCaptionCentered, div.StyleCaptionCentered
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:center;
	font-size:11.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.StyleCaptionCentered1, li.StyleCaptionCentered1, div.StyleCaptionCentered1
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:center;
	font-size:12.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.stylecaptioncentered0, li.stylecaptioncentered0, div.stylecaptioncentered0
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:center;
	font-size:11.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
p.stylecaptioncentered10, li.stylecaptioncentered10, div.stylecaptioncenter=
ed10
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:center;
	font-size:12.0pt;
	font-family:"Times New Roman";
	font-weight:bold;}
span.EmailStyle30
	{mso-style-type:personal;
	font-family:Arial;
	color:windowtext;}
span.EmailStyle31
	{mso-style-type:personal-reply;
	font-family:Arial;
	color:navy;}
@page Section1
	{size:595.3pt 841.9pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;
	layout-grid:15.6pt;}
div.Section1
	{page:Section1;}
-->
</style>
<!--[if gte mso 9]><xml>
 <o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
 <o:shapelayout v:ext=3D"edit">
  <o:idmap v:ext=3D"edit" data=3D"1" />
 </o:shapelayout></xml><![endif]-->
</head>

<body lang=3DZH-CN link=3Dblue vlink=3Dpurple style=3D'text-justify-trim:pu=
nctuation'>

<div class=3DSection1 style=3D'layout-grid:15.6pt'>

<p class=3DMsoNormal><font size=3D1 color=3Dnavy face=3DArial><span lang=3D=
EN-US
style=3D'font-size:9.0pt;font-family:Arial;color:navy'><o:p>&nbsp;</o:p></s=
pan></font></p>

<p class=3DMsoNormal><font size=3D1 color=3Dnavy face=3DArial><span lang=3D=
EN-US
style=3D'font-size:9.0pt;font-family:Arial;color:navy'><o:p>&nbsp;</o:p></s=
pan></font></p>

<div>

<div class=3DMsoNormal align=3Dcenter style=3D'text-align:center'><font siz=
e=3D3
face=3D=CB=CE=CC=E5><span lang=3DEN-US style=3D'font-size:12.0pt;font-famil=
y:=CB=CE=CC=E5'>

<hr size=3D2 width=3D"100%" align=3Dcenter tabindex=3D-1>

</span></font></div>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left'><b><font size=
=3D2
face=3DTahoma><span lang=3DEN-US style=3D'font-size:10.0pt;font-family:Taho=
ma;
font-weight:bold'>From:</span></font></b><font size=3D2 face=3DTahoma><span
lang=3DEN-US style=3D'font-size:10.0pt;font-family:Tahoma'> Zhang Yuchen
[mailto:y.zhang-4@student.utwente.nl] <br>
<b><span style=3D'font-weight:bold'>Sent:</span></b> 2004</span></font><font
size=3D2 face=3D=CB=CE=CC=E5><span style=3D'font-size:10.0pt;font-family:=
=CB=CE=CC=E5'>=C4=EA</span></font><font
size=3D2 face=3DTahoma><span lang=3DEN-US style=3D'font-size:10.0pt;font-fa=
mily:Tahoma'>10</span></font><font
size=3D2 face=3D=CB=CE=CC=E5><span style=3D'font-size:10.0pt;font-family:=
=CB=CE=CC=E5'>=D4=C2</span></font><font
size=3D2 face=3DTahoma><span lang=3DEN-US style=3D'font-size:10.0pt;font-fa=
mily:Tahoma'>13</span></font><font
size=3D2 face=3D=CB=CE=CC=E5><span style=3D'font-size:10.0pt;font-family:=
=CB=CE=CC=E5'>=C8=D5</span></font><font
size=3D2 face=3DTahoma><span lang=3DEN-US style=3D'font-size:10.0pt;font-fa=
mily:Tahoma'>
9:51<br>
<b><span style=3D'font-weight:bold'>To:</span></b>
'herman.bruyninckx@mech.kuleuven.ac.be'<br>
<b><span style=3D'font-weight:bold'>Cc:</span></b> 'linux1394</span></font>=
<font
size=3D2 face=3D=CB=CE=CC=E5><span style=3D'font-size:10.0pt;font-family:=
=CB=CE=CC=E5'>=A3=AD</span></font><font
size=3D2 face=3DTahoma><span lang=3DEN-US style=3D'font-size:10.0pt;font-fa=
mily:Tahoma'>devel@lists.sourceforge.net'<br>
<b><span style=3D'font-weight:bold'>Subject:</span></b> RE: Hard realtime u=
se of
linux1394 libraries...</span></font><font size=3D3 face=3D=CB=CE=CC=E5><spa=
n lang=3DEN-US
style=3D'font-size:12.0pt;font-family:=CB=CE=CC=E5'><o:p></o:p></span></fon=
t></p>

</div>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left'><font size=3D2
face=3D"Times New Roman"><span lang=3DEN-US style=3D'font-size:10.5pt'><o:p=
>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D=CB=CE=CC=E5><span lang=3DEN-US style=3D'font-size:10.0pt;f=
ont-family:=CB=CE=CC=E5'>&gt;
I'm interested in doing real hard realtime interfacing between a camera and=
 a
control computer via firewire. The isochronous mode is perfect &gt; for tha=
t,
but I cannot find exact information about how to make sure my driver can use
that mode (exclusively)...<o:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D=CB=CE=CC=E5><span lang=3DEN-US style=3D'font-size:10.0pt;f=
ont-family:=CB=CE=CC=E5'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D=CB=CE=CC=E5><span lang=3DEN-US =
style=3D'font-size:10.0pt;
font-family:=CB=CE=CC=E5'>&gt; Are there any people that have some experien=
ce to share
about realtime use of the firewire drivers?</span></font><font size=3D1
face=3DArial><span lang=3DEN-US style=3D'font-size:9.0pt;font-family:Arial'=
><o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'>I am working on using Firewire in real time control
now as my MSc final project. The step I take first is to port firewire to
RTnet, because firewire has Ethernet emulation, and RTnet is a rtai based r=
eal
time Ethernet module stack in Linux kernel space. <o:p></o:p></span></font>=
</p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'>For your application, isochronous mode is right
choice. If you have only two nodes: camera and computer, then you don=A1=AF=
t have
any indeterministic arbitration problem. Sth else to make it real time are
avoiding dynamic memory allocation, giving your application highest priority
and lock it in the memory. For the real time driver, there hasn=A1=AFt been=
 any
available. So what I am making now could be the first, although it is not g=
ood
to be the final solution. (To keep the RTnet unmodified, we do the Ethernet
emulation first, but later, the Ethernet part should be skipped). <o:p></o:=
p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.0pt'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.0pt'>Zhang Yuchen</span></font><span lang=3DEN-US><o:=
p></o:p></span></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.0pt'>MSc Student</span></font><span lang=3DEN-US><o:p=
></o:p></span></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.0pt'>Control Engineering Group</span></font><span
lang=3DEN-US><o:p></o:p></span></p>

<p class=3DMsoNormal><st1:place w:st=3D"on"><st1:PlaceType w:st=3D"on"><fon=
t size=3D2
  face=3D"Times New Roman"><span lang=3DEN-US style=3D'font-size:10.0pt'>Un=
iversity</span></font></st1:PlaceType><font
 size=3D2><span lang=3DEN-US style=3D'font-size:10.0pt'> of <st1:PlaceName =
w:st=3D"on">Twente</st1:PlaceName></span></font></st1:place><span
lang=3DEN-US><o:p></o:p></span></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.0pt'>The <st1:place w:st=3D"on"><st1:country-region w=
:st=3D"on">Netherlands</st1:country-region></st1:place></span></font><span
lang=3DEN-US><o:p></o:p></span></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.5pt'>&nbsp;</span></font><font size=3D2><span lang=3D=
EN-US
style=3D'font-size:10.0pt'><o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.0pt'><o:p>&nbsp;</o:p></span></font></p>

</div>

</body>

</html>

------=_NextPart_000_000C_01C4B10E.AAD12BF0--





