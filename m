Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C5F061.B1F2AA8B"
Subject: FW: 1394 AVC Target / IEC61883_CMP question.
Message-ID: <0FF2AC91439E8E4ABD802F5B6E6EE2C8C7820A@GRRP214A.ww110.siemens.net>
From: "Kasper Michael J" <Michael.J.Kasper@Siemens.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 23 11:12:01 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C5F061.B1F2AA8B
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


> Hope this is the right mail list....
> I've been working on updating Dan Dennedy's DDR application to use the
> new libraw1394, libavc1394, and libiec61883 libraries.  Ran in to a
> "simple" problem in the AV/C target implementation:
> Controller sends AVC_CONNECT command FF 00 04 00
> Target (Linux) responds with AVC_RESP_ACCEPTED (all other fields the
> same) per the AVC 3.0 spec.
>=20
> Controller also connects to the Target (Linux) plugs (I see the Linux
> iPCR[0] now has a p2p connection, controller's oPCR[0] has 1 p2p
> connection)
>=20
> Problem: Controller keeps sending the AVC_CONNECT command.
>=20
> Anyone interested in helping me with what the controller is expecting?
> Is there something the target needs to do with the plugs when the
> AVC_CONNECT command is issued?=20
>=20
> Thanks!
> Mike
>=20

------_=_NextPart_001_01C5F061.B1F2AA8B
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Dus-ascii">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version 6.5.7226.0">
<TITLE>FW: 1394 AVC Target / IEC61883_CMP question.</TITLE>
</HEAD>
<BODY>
<!-- Converted from text/rtf format -->
<BR>

<P><FONT SIZE=3D2 FACE=3D"Arial">Hope this is the right mail list&#8230;.</=
FONT>

<BR><FONT SIZE=3D2 FACE=3D"Arial">I've been working on updating Dan Dennedy=
's DDR application to use the new libraw1394, libavc1394, and libiec61883 l=
ibraries.&nbsp; Ran in to a &quot;simple&quot; problem in the AV/C target i=
mplementation:</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Controller sends AVC_CONNECT command FF 00=
 04 00</FONT>

<BR><FONT SIZE=3D2 FACE=3D"Arial">Target (Linux) responds with AVC_RESP_ACC=
EPTED (all other fields the same) per the AVC 3.0 spec.</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Controller also connects to the Target (Li=
nux) plugs (I see the Linux iPCR[0] now has a p2p connection, controller's =
oPCR[0] has 1 p2p connection)</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Problem: Controller keeps sending the AVC_=
CONNECT command.</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Anyone interested in helping me with what =
the controller is expecting?&nbsp; Is there something the target needs to d=
o with the plugs when the AVC_CONNECT command is issued? </FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Arial">Thanks!</FONT>

<BR><FONT SIZE=3D2 FACE=3D"Arial">Mike</FONT>
</P>

</BODY>
</HTML>=

------_=_NextPart_001_01C5F061.B1F2AA8B--



