Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01CB8A78.9EEDC0E2"
Subject: libraw1394 2.0.6 + linux2.6.36 - Zombie Device problem
Date: Mon, 22 Nov 2010 14:08:14 -0500
Message-ID: <C5029C549AA03148AF1B73C0F27DC86D01A5E6B9@mse2003.vanteonrdc.vanteon.com>
From: "Thireos, Mike" <mthireos@vanteon.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01CB8A78.9EEDC0E2
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

I am using the latest libraw2.0.6 and the 2.6.36 kernel and am having
problems after bus resets from adding or removing nodes.

=20

The behavior I see is:

1.      Files are left in the /dev/fw* folder after devices are removed.
Libraw1394 attempts to use this old files and has errors performing
asynch transfers using them. Further, I have see the stack incorrectly
detect a second local interface because of these zombie files.

When these files are left over, the firewire-core.ko cannot be removed.
The only way to fix it is a reboot. I can reproduce the issue just
running testlibraw that I modified to run in an endless loop, blocking
on iterate.

=20

2.      Even when no additional files are left in the /dev/fw* folder, I
have seen my address registration get removed, and I can no longer
receive asynch data. It looks like the driver is "destroying all nodes"
before this happens but I don't receive any special events in user space
to detect any problem other than a bus reset. I assume that my port
handle is still valid after bus reset if I can successfully call
loop_iterate and select on the epoll descriptor.

=20

Has anyone else seen these problems?=20

=20

Thanks

Michael Thireos
mthireos@vanteon.com

=20



=20


------_=_NextPart_001_01CB8A78.9EEDC0E2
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
p.MsoListParagraph, li.MsoListParagraph, div.MsoListParagraph
	{mso-style-priority:34;
	margin-top:0in;
	margin-right:0in;
	margin-bottom:0in;
	margin-left:.5in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";}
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
 /* List Definitions */
 @list l0
	{mso-list-id:1260941883;
	mso-list-type:hybrid;
	mso-list-template-ids:1380597726 67698703 67698713 67698715 67698703 67698=
713 67698715 67698703 67698713 67698715;}
@list l0:level1
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
ol
	{margin-bottom:0in;}
ul
	{margin-bottom:0in;}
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

<p class=3DMsoNormal>I am using the latest libraw2.0.6 and the 2.6.36 kerne=
l and
am having problems after bus resets from adding or removing nodes.<o:p></o:=
p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>The behavior I see is:<o:p></o:p></p>

<p class=3DMsoListParagraph style=3D'text-indent:-.25in;mso-list:l0 level1 =
lfo1'><![if !supportLists]><span
style=3D'mso-list:Ignore'>1.<span style=3D'font:7.0pt "Times New Roman"'>&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span><![endif]>Files are left in the /dev/fw* folder after devices=
 are
removed. Libraw1394 attempts to use this old files and has errors performing
asynch transfers using them. Further, I have see the stack incorrectly dete=
ct a
second local interface because of these zombie files.<o:p></o:p></p>

<p class=3DMsoListParagraph>When these files are left over, the firewire-co=
re.ko
cannot be removed. The only way to fix it is a reboot. I can reproduce the =
issue
just running testlibraw that I modified to run in an endless loop, blocking=
 on
iterate.<o:p></o:p></p>

<p class=3DMsoListParagraph><o:p>&nbsp;</o:p></p>

<p class=3DMsoListParagraph style=3D'text-indent:-.25in;mso-list:l0 level1 =
lfo1'><![if !supportLists]><span
style=3D'mso-list:Ignore'>2.<span style=3D'font:7.0pt "Times New Roman"'>&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span><![endif]>Even when no additional files are left in the /dev/=
fw*
folder, I have seen my address registration get removed, and I can no longer
receive asynch data. It looks like the driver is &#8220;destroying all node=
s&#8221;
before this happens but I don&#8217;t receive any special events in user sp=
ace
to detect any problem other than a bus reset. I assume that my port handle =
is
still valid after bus reset if I can successfully call loop_iterate and sel=
ect
on the epoll descriptor.<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Has anyone else seen these problems? <o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Thanks<o:p></o:p></p>

<p class=3DMsoNormal style=3D'mso-margin-top-alt:auto;mso-margin-bottom-alt=
:auto'><b><span
style=3D'font-size:10.0pt;font-family:"Arial","sans-serif"'>Michael Thireos=
<br>
mthireos@vanteon.com<o:p></o:p></span></b></p>

<p class=3DMsoNormal style=3D'mso-margin-top-alt:auto;mso-margin-bottom-alt=
:auto'><span
style=3D'font-size:10.0pt;font-family:"Times New Roman","serif"'>&nbsp;<br>
<br>
</span><b><span style=3D'font-size:10.0pt;font-family:"Arial","sans-serif"'=
><o:p></o:p></span></b></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

</div>

</body>

</html>

------_=_NextPart_001_01CB8A78.9EEDC0E2--



