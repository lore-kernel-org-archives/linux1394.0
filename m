From: "Kim Cochran" <kcochran@lpl.arizona.edu>
Subject: ISO questio
Message-ID: <000801c3ce51$059157f0$1201a8c0@halo>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0009_01C3CE16.59327FF0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 29 13:20:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0009_01C3CE16.59327FF0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hey All,
 
I'm currently running rev139 and I'm still running into problems
receiving a specified amount of data.  I can and have received most of
the data, however I cannot get the last bit of it.  It looks as though
the raw1394_loop_iterate is calling the handler 2048 - 1920 times with a
packet size of 64 unsigned chars.  I'm calling the following to get the
stream to open:  
raw1394_iso_multichannel_recv_init(handle, my_iso_recv_handler, 4500,
uc1394_packetsize (64), 1)
raw1394_iso_recv_start(handle, -1, -1, -1)
raw1394_iso_recv_listen_channel(handle, iso_channel (0))
for the driving of the packets, I call the raw1394_loop_iterate in a
while(1) loop as well as have some end condition checking to see how
many total unsigned chars I have received.  This works great until the
last 850 packets come in, then the raw1394_loop_iterate never returns
nor does it call my_iso_recv_handle.  I tried setting up a condition in
the while loop so that if there is a group of packets less than the
smallest amount the handler was called ie 850 < 1920 then call the
raw1394_recv_iso_flush(handle), but this does not call
my_iso_recv_handler either.  What am I missing here, if need's be I can
send my code out.
 
The libraw rev 139 is running on a dual xeon 2.5 ghz (hyperthreading
enabled) machine with 2 gigs of mem.  Red Hat 9.1 with kernel 2.4.22.  
 
            Kim Cochran
            Lunar Planetary Laboratories
            Spacewatch Project
            University of Arizona

------=_NextPart_000_0009_01C3CE16.59327FF0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Dus-ascii">


<meta name=3DProgId content=3DWord.Document>
<meta name=3DGenerator content=3D"Microsoft Word 10">
<meta name=3DOriginator content=3D"Microsoft Word 10">
<link rel=3DFile-List href=3D"cid:filelist.xml@01C3CE16.591EA9D0">
<!--[if gte mso 9]><xml>
 <o:OfficeDocumentSettings>
  <o:DoNotRelyOnCSS/>
 </o:OfficeDocumentSettings>
</xml><![endif]--><!--[if gte mso 9]><xml>
 <w:WordDocument>
  <w:SpellingState>Clean</w:SpellingState>
  <w:GrammarState>Clean</w:GrammarState>
  <w:DocumentKind>DocumentEmail</w:DocumentKind>
  <w:EnvelopeVis/>
  <w:Compatibility>
   <w:BreakWrappedTables/>
   <w:SnapToGridInCell/>
   <w:WrapTextWithPunct/>
   <w:UseAsianBreakRules/>
  </w:Compatibility>
  <w:BrowserLevel>MicrosoftInternetExplorer4</w:BrowserLevel>
 </w:WordDocument>
</xml><![endif]-->
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{mso-style-parent:"";
	margin:0in;
	margin-bottom:.0001pt;
	mso-pagination:widow-orphan;
	font-size:12.0pt;
	font-family:"Times New Roman";
	mso-fareast-font-family:"Times New Roman";}
a:link, span.MsoHyperlink
	{color:blue;
	text-decoration:underline;
	text-underline:single;}
a:visited, span.MsoHyperlinkFollowed
	{color:purple;
	text-decoration:underline;
	text-underline:single;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	mso-style-noshow:yes;
	mso-ansi-font-size:10.0pt;
	mso-bidi-font-size:10.0pt;
	font-family:Arial;
	mso-ascii-font-family:Arial;
	mso-hansi-font-family:Arial;
	mso-bidi-font-family:Arial;
	color:windowtext;}
span.SpellE
	{mso-style-name:"";
	mso-spl-e:yes;}
span.GramE
	{mso-style-name:"";
	mso-gram-e:yes;}
@page Section1
	{size:8.5in 11.0in;
	margin:1.0in 1.25in 1.0in 1.25in;
	mso-header-margin:.5in;
	mso-footer-margin:.5in;
	mso-paper-source:0;}
div.Section1
	{page:Section1;}
-->
</style>
<!--[if gte mso 10]>
<style>
 /* Style Definitions */=20
 table.MsoNormalTable
	{mso-style-name:"Table Normal";
	mso-tstyle-rowband-size:0;
	mso-tstyle-colband-size:0;
	mso-style-noshow:yes;
	mso-style-parent:"";
	mso-padding-alt:0in 5.4pt 0in 5.4pt;
	mso-para-margin:0in;
	mso-para-margin-bottom:.0001pt;
	mso-pagination:widow-orphan;
	font-size:10.0pt;
	font-family:"Times New Roman";}
</style>
<![endif]-->
</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple style=3D'tab-interval:.5in'>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>Hey All,<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>I&#8217;m currently running rev139 and I&#8217;m still
running into problems receiving a specified amount of data.<span
style=3D'mso-spacerun:yes'>&nbsp; </span>I can and have received most of th=
e <span
class=3DGramE>data,</span> however I cannot get the last bit of it.<span
style=3D'mso-spacerun:yes'>&nbsp; </span>It looks as though the
raw1394_loop_iterate is calling the handler 2048 &#8211; 1920 times with a
packet size of 64 unsigned chars.<span style=3D'mso-spacerun:yes'>&nbsp; </=
span>I&#8217;m
calling the following to get the stream to open:<span
style=3D'mso-spacerun:yes'>&nbsp; </span><o:p></o:p></span></font></p>

<p class=3DMsoNormal style=3D'text-indent:.5in'><font size=3D2 face=3DArial=
><span
style=3D'font-size:10.0pt;font-family:Arial'>raw1394_iso_multichannel_recv_=
<span
class=3DGramE>init(</span>handle, <span class=3DSpellE>my_iso_recv_handler<=
/span>,
4500, uc1394_packetsize (64), 1)<o:p></o:p></span></font></p>

<p class=3DMsoNormal style=3D'text-indent:.5in'><font size=3D2 face=3DArial=
><span
style=3D'font-size:10.0pt;font-family:Arial'>raw1394_iso_recv_<span class=
=3DGramE>start(</span>handle,
-1, -1, -1)<o:p></o:p></span></font></p>

<p class=3DMsoNormal style=3D'text-indent:.5in'><font size=3D2 face=3DArial=
><span
style=3D'font-size:10.0pt;font-family:Arial'>raw1394_iso_recv_listen_<span
class=3DGramE>channel(</span>handle, <span class=3DSpellE>iso_channel</span=
> (0))<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>for the driving of the packets, I call the
raw1394_loop_iterate in a while(1) loop as well as have some end condition
checking to see how many total unsigned chars I have received.<span
style=3D'mso-spacerun:yes'>&nbsp; </span>This works great until the last 850
packets come in, then the raw1394_loop_iterate never returns nor does it ca=
ll <span
class=3DSpellE>my_iso_recv_handle</span>.<span style=3D'mso-spacerun:yes'>&=
nbsp;
</span>I tried setting up a condition in the while loop so that if there is=
 a
group of packets less than the smallest amount the handler was called <span
class=3DSpellE>ie</span> 850 &lt; 1920 then call the raw1394_recv_iso_flush=
(handle),
but this does not call <span class=3DSpellE>my_iso_recv_handler</span>
either.<span style=3D'mso-spacerun:yes'>&nbsp; </span>What am I missing her=
e, if
need&#8217;s be I can send my code out.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'>The <span class=3DSpellE>libraw</span> rev 139 is runnin=
g on a
dual <span class=3DSpellE>xeon</span> 2.5 <span class=3DSpellE><span class=
=3DGramE>ghz</span></span>
(<span class=3DSpellE>hyperthreading</span> enabled) machine with 2 gigs of=
 <span
class=3DSpellE>mem</span>.<span style=3D'mso-spacerun:yes'>&nbsp; </span>Re=
d Hat
9.1 with kernel 2.4.22.<span style=3D'mso-spacerun:yes'>&nbsp; </span><o:p>=
</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><span style=3D'mso-tab-count:1'>&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </span>Kim
Cochran<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><span style=3D'mso-tab-count:1'>&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </span>Lunar
Planetary Laboratories<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><span style=3D'mso-tab-count:1'>&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </span><span
class=3DSpellE>Spacewatch</span> Project<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:1=
0.0pt;
font-family:Arial'><span style=3D'mso-tab-count:1'>&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </span>University
of Arizona<o:p></o:p></span></font></p>

</div>

</body>

</html>

------=_NextPart_000_0009_01C3CE16.59327FF0--




