Message-Id: <200410110808.i9B88PW26308@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0003_01C4AF7A.3CDE9EB0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 11 01:14:43 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: seandarcy@hotmail.com
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0003_01C4AF7A.3CDE9EB0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi, 

I have one question for myself and one answer for you. 

Question: 

>> I did notice verbose 1394 logging, which i turned on and build with
rc3-bk9.

How did you turned on the verbose 1394 logging? In my case, I choose to
build 1394 as kernel modules in the kernel configuration file, but there is
no option to turn on the logging. 

 

Answer:

>>in_bus_reset is always on. Yours isn't. I 'm pretty certain this is  the
problem.

 

>>cat /sys/bus/ieee1394/devices/fw-host0/in_bus_reset

>>1

 

I used to run into this problem also. In my case, it was the hardware
problem. On my pc/104 1394 board, there is a fuse behind the 1394 port.

When the current on the fuse is lower than certain value, the bus will keep
on resetting itself. So maybe you should look into the spec. of your 1394
board. 

 

Regards,

Zhang Yuchen

MSc Student

Control Engineering Group

University of Twente

The Netherlands

 

 


------=_NextPart_000_0003_01C4AF7A.3CDE9EB0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns:st1=3D"urn:schemas-microsoft-com:off=
ice:smarttags" xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"country-region"/>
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
	{font-family:\5B8B\4F53;
	panose-1:2 1 6 0 3 1 1 1 1 1;}
@font-face
	{font-family:"\@\5B8B\4F53";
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
span.EmailStyle28
	{mso-style-type:personal-compose;
	font-family:Arial;
	color:windowtext;}
 /* Page Definitions */
 @page Section1
	{size:595.3pt 841.9pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;
	layout-grid:15.6pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DZH-CN link=3Dblue vlink=3Dpurple style=3D'text-justify-trim:pu=
nctuation'>

<div class=3DSection1 style=3D'layout-grid:15.6pt'>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'>Hi, <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'>I have one question for myself and one answer for =
you.
<o:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>Question:
<o:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>&gt;&gt;
I did notice verbose 1394 logging, which i turned on and build with rc3-bk9=
.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'>How did you turned on the verbose 1394 logging? In=
 my
case, I choose to build 1394 as kernel modules in the kernel configuration =
file,
but there is no option to turn on the logging. <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D1 face=3DArial><span lang=3DEN-US style=
=3D'font-size:
9.0pt;font-family:Arial'>Answer:<o:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>&gt;&gt;in_bus_reset
is always on. Yours isn't. I 'm pretty certain this is&nbsp; the problem.<o=
:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>&gt;&gt;cat
/sys/bus/ieee1394/devices/fw-host0/in_bus_reset<o:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>&gt;&gt;1<o:p></o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>I used
to run into this problem also. In my case, it was the hardware problem. On =
my
pc/104 1394 board, there is a fuse behind the 1394 port.<o:p></o:p></span><=
/font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>When the
current on the fuse is lower than certain value, the bus will keep on reset=
ting
itself. So maybe you should look into the spec. of your 1394 board. <o:p></=
o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal align=3Dleft style=3D'text-align:left;text-autospace:n=
one'><font
size=3D2 face=3D&#23435;&#20307;><span lang=3DEN-US style=3D'font-size:10.0=
pt;font-family:&#23435;&#20307;'>Regards,<o:p></o:p></span></font></p>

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
style=3D'font-size:10.0pt'>The <st1:country-region w:st=3D"on"><st1:place w=
:st=3D"on">Netherlands</st1:place></st1:country-region></span></font><span
lang=3DEN-US><o:p></o:p></span></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US
style=3D'font-size:10.5pt'>&nbsp;</span><span lang=3DEN-US><o:p></o:p></spa=
n></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span lang=3DE=
N-US><o:p>&nbsp;</o:p></span></font></p>

</div>

</body>

</html>

------=_NextPart_000_0003_01C4AF7A.3CDE9EB0--





