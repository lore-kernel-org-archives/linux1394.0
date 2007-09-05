From: "Yuval Dafni" <yuval.d@slyde-tech.com>
Subject: a problem with power pc
Date: Wed, 5 Sep 2007 18:19:43 +0300
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0004_01C7EFE9.554126A0"
Message-ID: <7379BF44461444D690DDDB027C4D1A23.MAI@mail.livedns.co.il>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0004_01C7EFE9.554126A0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi,

Here is my situation :

I have a system which is a firewire card (pci) plugged in to either an intel
desktop or a Power Pc board and connected via cable to a pc running some
host application.

When the cable is plugged, the pc identifies the system. This happens
through a series of reads to rom space between the pc and the system 

(a series which I don't understand).

 

The problem is:

When the card is on the Intel desktop, the identification works fine, when
it's on the Power Pc - it fails.

When I look at the sniffer outputs - they look different. However, the rom
on the card looks identical in both cases.(I set it via
raw1394_update_config_rom( ) )

I also get:

"ieee1394: hpsb_update_config_rom() is deprecate"

And:

"ieee1394: Failed to generate Configuration ROM image for host 0"

Which might be relevant.

 

My kernel is 2.6.20

 

I can also send those sniffs if anyone is willing to help.

 

 

Any hint or direction is appreciated.

 

Thanks,

Yuval Dafni

 

 


------=_NextPart_000_0004_01C7EFE9.554126A0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:right;
	direction:rtl;
	unicode-bidi:embed;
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
	{size:595.3pt 841.9pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DSection1 dir=3DRTL>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>Hi,<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>Here
is my situation :<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>I
have a system which is a firewire card (pci) plugged in to either an intel =
desktop
or a Power Pc board and connected via cable to a pc running some host appli=
cation.<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>When
the cable is plugged, the pc identifies the system. This happens through a
series of reads to rom space between the pc and the system <o:p></o:p></spa=
n></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>(a
series which I don&#8217;t understand).<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>The
problem is:<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>When
the card is on the Intel desktop, the identification works fine, when it's =
on
the Power Pc &#8211; it fails.<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>When
I look at the sniffer outputs &#8211; they look different. However, the rom=
 on
the card looks identical in both cases.(I set it via raw1394_update_config_=
rom(
) )<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>I
also get:<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>&quot;ieee1394:
hpsb_update_config_rom() is deprecate&quot;<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>And:<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>&quot;ieee1394:
Failed to generate Configuration ROM image for host 0&quot;</span></font><f=
ont
size=3D2 face=3DArial><span lang=3DHE dir=3DRTL style=3D'font-size:10.0pt;f=
ont-family:
Arial'><o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>Which
might be relevant.<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>My
kernel is 2.6.20<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span lang=3DHE dir=3DRTL style=3D'font-=
size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>I
can also send those sniffs if anyone is willing to help.<o:p></o:p></span><=
/font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>Any
hint or direction is appreciated.<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>Thanks,<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'>Yuval
Dafni<o:p></o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span style=3D'font-size:10.0pt;font-fam=
ily:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal dir=3DLTR style=3D'text-align:left;direction:ltr;unico=
de-bidi:
embed'><font size=3D2 face=3DArial><span lang=3DHE dir=3DRTL style=3D'font-=
size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

</div>

</body>

</html>

------=_NextPart_000_0004_01C7EFE9.554126A0--







