Date: Thu, 3 Sep 2009 21:08:58 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1275867108.8174151252004938114.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1164015802.5336431250530553960.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2) --> resolved
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_239761_626419986.1252004938113"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>, Jonathan Woithe <jwoithe@localhost>

------=_Part_239761_626419986.1252004938113
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi all,=20

I have finally got a PCILynx-2 card (Fireboard 400) and it's fully working =
with it.=20
The audio device could work with this conf:=20
Audio device -- PCILynx-2 -- OHCI (on windows)=20
I'm now able to view all the async traffic and it's a good starting point.=
=20

Thank you all for your help!=20
As Pieter suggested it, it seems to come from the Pcilynx (not v2) PHY chip=
set handling only S100/S200.=20
So now, I have other questions but I'm turning to ffado-devel list!=20

Olivier=20

----- "Olivier Cloirec" <olivier.cloirec@free.fr> a =C3=A9crit :=20
>=20
> Hi,=20
>=20
> The PCILynx board PHY chipset is a TSB21LV03a and is only capable of S100=
/S200.=20
> That's a good way and now I think I'm going to buy an IOI-1394TT and try =
with it.=20
> Actually, I didn't test ohci1394.c trick because the Windows host is work=
ing even if the ohci1394 module is not loaded so I wonder if it will change=
 anything...=20
>=20
> Thank you all for your help. I keep you informed with a new card :)=20
>=20
> Olivier=20


------=_Part_239761_626419986.1252004938113
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi all,<br><br>I have finally got a PCILynx-2 card (Fireboard 400) and it'=
s fully working with it.<br>The audio device could work with this conf:<br>=
Audio device -- PCILynx-2 -- OHCI (on windows)<br>I'm now able to view all =
the async traffic and it's a good starting point.<br><br>Thank you all for =
your help!<br>As Pieter suggested it, it seems to come from the Pcilynx (no=
t v2) PHY chipset handling only S100/S200.<br>So now, I have other question=
s but I'm turning to ffado-devel list!<br><br>Olivier<br><br>----- "Olivier=
 Cloirec" &lt;olivier.cloirec@free.fr&gt; a =C3=A9crit :
<br>&gt; <style>p { margin: 0; }</style><div style=3D"font-family: Times Ne=
w Roman; font-size: 12pt; color: rgb(0, 0, 0);">&gt; Hi,<br>&gt; <br>&gt; T=
he PCILynx board PHY chipset is a TSB21LV03a and is only capable of S100/S2=
00.<br>&gt; That's a good way and now I think I'm going to buy an IOI-1394T=
T and try with it.<br>&gt; Actually, I didn't test ohci1394.c trick because=
 the Windows host is working even if the ohci1394 module is not loaded so I=
 wonder if it will change anything...<br>&gt; <br>&gt; Thank you all for yo=
ur help. I keep you informed with a new card :)<br>&gt; <br>&gt; Olivier<br=
><br> </div></div></body></html>=

------=_Part_239761_626419986.1252004938113--



