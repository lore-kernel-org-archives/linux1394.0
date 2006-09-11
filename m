Message-ID: <BAY120-DAV153D0B43585F95BCD29A74B02A0@phx.gbl>
From: "will" <nodenet@hotmail.com>
Subject: sbp2 driver error handling
Date: Mon, 11 Sep 2006 15:32:01 +0100
Message-ID: <004f01c6d5af$0bc5e6f0$1601a8c0@FDIWWI003>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0050_01C6D5B7.6D8F09E0"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0050_01C6D5B7.6D8F09E0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi,

 

I recently purchased a Sony VAIO media changer, and I'm very pleased to say
it worked almost straight out of the box under linux (very pleasant surprise
as I wasn't expecting it to!) I had to do a bit of work on mtx but other
than that it works very well.

 

I'm at the junction now where I've noted that the error handling is not
fully implemented and have started to try to implement it. At the moment
unsurprisingly when a read error or something occours the scsi layer marks
the device offline. I've added handlers for host and bus reset and called
the highlevel host reset in the host_reset handler. Unfortunately this has
not helped much and due to my limited knowledge of linux, scsi etc I'm
seeking some advice. I've scouted around the other drivers but wasn't fully
able to determine how (or if) I could use the available reset code
effectively. 

 

Ideally I'd like to ensure the following.

 

1.	Read errors from the drive are fed back in the most complete and
accurate fashion
2.	Timeout values are set to accommodate slow reads due to scratched
CDs etc in the best possible way
3.	Device, Host and Bus reset functions are implemented as fully as
possible

 

If you could provide any pointers on the above I'd be very grateful and more
than happy to give it my best shot at fixing the problems. For CD ripping
the above are all reasonably important especially when ripping scratched
discs etc. as it's useful to know if something went wrong and be able to
retry it automatically. I thought I may possibly be able to lift at least
some of the code I need from another suitable driver any suggestions on what
would be good to look at and where exactly within to look would also be very
useful.

 

Thanks for any help you can offer

 

Regards

 

Will Wiseman


------=_NextPart_000_0050_01C6D5B7.6D8F09E0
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
 /* List Definitions */
 @list l0
	{mso-list-id:251471746;
	mso-list-type:hybrid;
	mso-list-template-ids:1651410492 134807567 134807577 134807579 134807567 1=
34807577 134807579 134807567 134807577 134807579;}
@list l0:level1
	{mso-level-tab-stop:36.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
ol
	{margin-bottom:0cm;}
ul
	{margin-bottom:0cm;}
-->
</style>

</head>

<body lang=3DEN-GB link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Hi,<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>I recently purchased a Sony VAIO media changer, and I&#8=
217;m
very pleased to say it worked almost straight out of the box under linux (v=
ery pleasant
surprise as I wasn&#8217;t expecting it to!) I had to do a bit of work on m=
tx
but other than that it works very well.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>I&#8217;m at the junction now where I&#8217;ve noted that
the error handling is not fully implemented and have started to try to
implement it. At the moment unsurprisingly when a read error or something
occours the scsi layer marks the device offline. I&#8217;ve added handlers =
for
host and bus reset and called the highlevel host reset in the host_reset
handler. Unfortunately this has not helped much and due to my limited knowl=
edge
of linux, scsi etc I&#8217;m seeking some advice. I&#8217;ve scouted around=
 the
other drivers but wasn&#8217;t fully able to determine how (or if) I could =
use
the available reset code effectively. <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Ideally I&#8217;d like to ensure the following&#8230;<o:=
p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<ol style=3D'margin-top:0cm' start=3D1 type=3D1>
 <li class=3DMsoNormal style=3D'mso-list:l0 level1 lfo1'><font size=3D2 fac=
e=3DArial><span
     style=3D'font-size:10.0pt;font-family:Arial'>Read errors from the driv=
e are
     fed back in the most complete and accurate fashion<o:p></o:p></span></=
font></li>
 <li class=3DMsoNormal style=3D'mso-list:l0 level1 lfo1'><font size=3D2 fac=
e=3DArial><span
     style=3D'font-size:10.0pt;font-family:Arial'>Timeout values are set to=
 accommodate
     slow reads due to scratched CDs etc in the best possible way</span></f=
ont><o:p></o:p></li>
 <li class=3DMsoNormal style=3D'mso-list:l0 level1 lfo1'><font size=3D2 fac=
e=3DArial><span
     style=3D'font-size:10.0pt;font-family:Arial'>Device, Host and Bus reset
     functions are implemented as fully as possible</span></font><o:p></o:p=
></li>
</ol>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>If you could provide any pointers on the above I&#8217;d=
 be
very grateful and more than happy to give it my best shot at fixing the
problems. For CD ripping the above are all reasonably important especially =
when
ripping scratched discs etc. as it&#8217;s useful to know if something went
wrong and be able to retry it automatically. I thought I may possibly be ab=
le
to lift at least some of the code I need from another suitable driver any
suggestions on what would be good to look at and where exactly within to lo=
ok
would also be very useful.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Thanks for any help you can offer<o:p></o:p></span></fon=
t></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Regards<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Will Wiseman</span></font><o:p></o:p></p>

</div>

</body>

</html>

------=_NextPart_000_0050_01C6D5B7.6D8F09E0--




