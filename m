Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01CBA0E4.702116B8"
Subject: General firewire questions
Date: Tue, 21 Dec 2010 08:55:30 +0100
Message-ID: <22B82470181E99469D89E85B3A603F341F9B19@INSPIROSBS01.inspiro.local>
From: "Ruud Beukema" <Ruud.Beukema@inspiro.nl>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01CBA0E4.702116B8
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi to all,

I am new to this forum and I have some firewire-questions to which I couldn=
't find an answer in the mailing-list archives (partly because I can't find=
 a search function other than the general sourceforge search function). I r=
ecently started development of a Link Layer in firmware (FPGA). The goal fo=
r the FPGA is to become root of a firewire tree that has only one other nod=
e than the FPGA, namely a firewire camera. What I have achieved is that I a=
m able to force a bus reset and become root of the bus. I can also access a=
nd configure the remote (camera) PHY registers. The camera's Self-ID reflec=
ts an active Link Layer. Now the problem I have is when I start sending asy=
nchronous quadlet read or write requests to the camera, I get an ACK_PENDIN=
G back from the camera, but no response is sent back by the camera after th=
at.

What I've been asking myself is: do I have to do more (e.g. configuration o=
f some kind) with the camera after I force a bus reset? I now just collect =
the 2 Self-ID's (my own and the one of the camera) and check if the camera'=
s link is active. I then start asynchronous transmission, so no isochronous=
 cycles are started yet. I can't seem to find anything useful on this in th=
e ieee1394 specifications.

I know my firewire Link implementation may be a little off-topic or even of=
f-forum, but I hope the question isn't and someone can help me. I have sear=
ched the raw1394 documentation as well, but couldn't find any hints, other =
than an ieee1394-handle is created.

Thanks in advance,
Ruud


------_=_NextPart_001_01CBA0E4.702116B8
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Diso-8859-=
1">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version 6.5.7654.12">
<TITLE>General firewire questions</TITLE>
</HEAD>
<BODY>
<!-- Converted from text/plain format -->

<P><FONT SIZE=3D2>Hi to all,<BR>
<BR>
I am new to this forum and I have some firewire-questions to which I couldn=
't find an answer in the mailing-list archives (partly because I can't find=
 a search function other than the general sourceforge search function). I r=
ecently started development of a Link Layer in firmware (FPGA). The goal fo=
r the FPGA is to become root of a firewire tree that has only one other nod=
e than the FPGA, namely a firewire camera. What I have achieved is that I a=
m able to force a bus reset and become root of the bus. I can also access a=
nd configure the remote (camera) PHY registers. The camera's Self-ID reflec=
ts an active Link Layer. Now the problem I have is when I start sending asy=
nchronous quadlet read or write requests to the camera, I get an ACK_PENDIN=
G back from the camera, but no response is sent back by the camera after th=
at.<BR>
<BR>
What I've been asking myself is: do I have to do more (e.g. configuration o=
f some kind) with the camera after I force a bus reset? I now just collect =
the 2 Self-ID's (my own and the one of the camera) and check if the camera'=
s link is active. I then start asynchronous transmission, so no isochronous=
 cycles are started yet. I can't seem to find anything useful on this in th=
e ieee1394 specifications.<BR>
<BR>
I know my firewire Link implementation may be a little off-topic or even of=
f-forum, but I hope the question isn't and someone can help me. I have sear=
ched the raw1394 documentation as well, but couldn't find any hints, other =
than an ieee1394-handle is created.<BR>
<BR>
Thanks in advance,<BR>
Ruud<BR>
<BR>
</FONT>
</P>

</BODY>
</HTML>=

------_=_NextPart_001_01CBA0E4.702116B8--



