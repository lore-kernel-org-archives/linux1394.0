Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01CB97AF.D3975F58"
Subject: 1394 driver sending short packets
Date: Thu, 9 Dec 2010 09:46:12 -0500
Message-ID: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>
From: "Thireos, Mike" <mthireos@vanteon.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01CB97AF.D3975F58
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

I am running Linux kernel 2.6.36 with libraw1394 2.0.6.=20

When I send continuous async packets of 2048 bytes from one linux box to
another, I receive a resource unavailable message after a few thousand
packets. In the 1394 analyzer I see that I am getting 'data error'
returned from the receiver because the payload is missing bytes. I
assume that this is a driver issue because the header and CRC is
provided by the driver.

=20

Does you know if this is a known issue and will it be included in the
2.6.37 kernel?

=20

Thanks

=20

=20


------_=_NextPart_001_01CB97AF.D3975F58
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 12 (filtered medium)">
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
-->
</style>
<!--[if gte mso 9]><xml>
 <o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
 <o:shapelayout v:ext=3D"edit">
  <o:idmap v:ext=3D"edit" data=3D"1" />
 </o:shapelayout></xml><![endif]-->
</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DWordSection1>

<p class=3DMsoNormal>I am running Linux kernel 2.6.36 with libraw1394 2.0.6=
. <o:p></o:p></p>

<p class=3DMsoNormal>When I send continuous async packets of 2048 bytes fro=
m one
linux box to another, I receive a resource unavailable message after a few
thousand packets. In the 1394 analyzer I see that I am getting &#8216;data =
error&#8217;
returned from the receiver because the payload is missing bytes. I assume t=
hat
this is a driver issue because the header and CRC is provided by the driver=
.<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Does you know if this is a known issue and will it be
included in the 2.6.37 kernel?<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Thanks<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

</div>

</body>

</html>

------_=_NextPart_001_01CB97AF.D3975F58--



