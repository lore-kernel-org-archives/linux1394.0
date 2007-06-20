Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C7B311.64EF8CF4"
Subject: Cmp library removal from the kernel and its functionalities.
Date: Wed, 20 Jun 2007 10:02:49 +0200
Message-ID: <CD298C1118B2474D82316D2DA7D2D41BA60889@korreo.ikerlan.es>
From: "Bilbao Josu" <JBilbao@ikerlan.es>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C7B311.64EF8CF4
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


Dear all,
I have read (in comments from www.linux1394.org) that "cmp" driver has
been removed from the kernel 2.6.16 release and above, and it seems that
their functionality is provided by libiec61883.

Nevertheless, there is a cmp functionality that I haven't found in this
library, the one that maps the address range from 900 ...(and above)
(related with the oPCR and oMPR registers) and that gives support for
the asynchronous access for these addresses.

As far as I know libiec61883 library uses only libraw1394 (please,
correct me if I'm wrong) and I don't know how could I map these
registers. How could I get access to them?=20
(As a first approach I have recompiled the cmp library for the new
kernel, but I wonder if this functionality is already available in any
library).

Best regards,=20
Josu=20

------_=_NextPart_001_01C7B311.64EF8CF4
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Dus-ascii">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version 6.0.6603.0">
<TITLE>Cmp library removal from the kernel and its functionalities.</TITLE>
</HEAD>
<BODY>
<!-- Converted from text/rtf format -->
<BR>

<P><FONT SIZE=3D2 FACE=3D"Arial">Dear all,</FONT>

<BR><FONT SIZE=3D2 FACE=3D"Arial">I have read (in comments from </FONT><A H=
REF=3D"file://www.linux1394.org"><U><FONT COLOR=3D"#0000FF" SIZE=3D2 FACE=
=3D"Arial">www.linux1394.org</FONT></U></A><FONT SIZE=3D2 FACE=3D"Arial">) =
that &quot;cmp&quot; driver has been removed from the kernel 2.6.16 release=
 and above, and it seems that their functionality is provided by libiec6188=
3.</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Nevertheless, there is a cmp functionality=
 that I haven't found in this library, the one that maps the address range =
from 900 ...(and above) (related with the oPCR and oMPR registers) and that=
 gives support for the asynchronous access for these addresses.</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">As far as I know libiec61883 library uses =
only libraw1394 (please, correct me if I'm wrong) and I don't know how coul=
d I map these registers. How could I get access to them? </FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">(As a first approach I have recompiled the=
 cmp library for the new kernel, but I wonder if this functionality is alre=
ady available in any library).</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Best regards, </FONT>

<BR><FONT SIZE=3D2 FACE=3D"Arial">Josu </FONT>
</P>

</BODY>
</HTML>=

------_=_NextPart_001_01C7B311.64EF8CF4--



