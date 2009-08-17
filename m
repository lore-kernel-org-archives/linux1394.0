Date: Mon, 17 Aug 2009 19:35:54 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1164015802.5336431250530553960.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <4A87F390.6030103@s5r6.in-berlin.de>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_157473_1451061362.1250530553959"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>, Jonathan Woithe <jwoithe@localhost>

------=_Part_157473_1451061362.1250530553959
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,=20

The PCILynx board PHY chipset is a TSB21LV03a and is only capable of S100/S=
200.=20
That's a good way and now I think I'm going to buy an IOI-1394TT and try wi=
th it.=20
Actually, I didn't test ohci1394.c trick because the Windows host is workin=
g even if the ohci1394 module is not loaded so I wonder if it will change a=
nything...=20

Thank you all for your help. I keep you informed with a new card :)=20

Olivier=20

----- "Stefan Richter" <stefanr@s5r6.in-berlin.de> a =C3=A9crit :=20
> Pieter Palmers wrote:=20
> > Olivier Cloirec wrote:=20
> >> As far as I can remember, the card worked at S100 and S200 with this=20
> >> configuration:=20
> >> Audio -- OHCI (linux) -- OHCI (Windows)=20
> >> where OHCI driver was set to S100 or S200, thanks to Stefan advice.=20
> >=20
> > The question is whether this setting will force the PHY to act as an=20
> > S200 device when passing on traffic from other nodes, or whether this=20
> > setting will only affect the traffic the node itself generates.=20
>=20
> The driver manipulation which I suggested only affects the speed of=20
> outbound requests and outbound responses. (Outbound from the PC on=20
> which the modified ieee1394 driver is running.) The self ID of that PC=20
> and the link speed field in its config ROM will still show the original=20
> maximum speed, hence other nodes may still send packets at the original=20
> speed to the PC, or to nodes for which the PC will merely act as=20
> repeater because it sits in the middle of the bus.=20
>=20
> The link speed field in the config ROM can be changed too: In=20
> ohci1394_pci_probe() in ohci1394.c, replace=20
> host->csr.lnk_spd =3D reg_read(ohci, OHCI1394_BusOptions) & 0x7;=20
> by=20
> host->csr.lnk_spd =3D IEEE1394_SPEED_100;=20
> But whether other nodes will care about it is another question. Only=20
> very sophisticated firmwares would look at it.=20
>=20
> The PHY speed field in the self ID which the PC emits to other nodes=20
> cannot be manipulated by the drivers AFAICT. Among else, the self ID=20
> determines how other nodes will use the PC as a repeater; traffic=20
> between Windows and Audio in the example topology above will therefore=20
> happen at S400.=20
> --=20
> Stefan Richter=20
> -=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- =3D----=20
> http://arcgraph.de/sr/=20
>=

------=_Part_157473_1451061362.1250530553959
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi,<br><br>The PCILynx board PHY chipset is a TSB21LV03a and is only capab=
le of S100/S200.<br>That's a good way and now I think I'm going to buy an I=
OI-1394TT and try with it.<br>Actually, I didn't test ohci1394.c trick beca=
use the Windows host is working even if the ohci1394 module is not loaded s=
o I wonder if it will change anything...<br><br>Thank you all for your help=
. I keep you informed with a new card :)<br><br>Olivier<br><br>----- "Stefa=
n Richter" &lt;stefanr@s5r6.in-berlin.de&gt; a =C3=A9crit :
<br>&gt; Pieter Palmers wrote:<br>&gt; &gt; Olivier Cloirec wrote:<br>&gt; =
&gt;&gt; As far as I can remember, the card worked at S100 and S200 with th=
is <br>&gt; &gt;&gt; configuration:<br>&gt; &gt;&gt; Audio -- OHCI (linux) =
-- OHCI (Windows)<br>&gt; &gt;&gt; where OHCI driver was set to S100 or S20=
0, thanks to Stefan advice.<br>&gt; &gt; <br>&gt; &gt; The question is whet=
her this setting will force the PHY to act as an <br>&gt; &gt; S200 device =
when passing on traffic from other nodes, or whether this <br>&gt; &gt; set=
ting will only affect the traffic the node itself generates.<br>&gt; <br>&g=
t; The driver manipulation which I suggested only affects the speed of <br>=
&gt; outbound requests and outbound responses. &nbsp;(Outbound from the PC =
on <br>&gt; which the modified ieee1394 driver is running.) &nbsp;The self =
ID of that PC <br>&gt; and the link speed field in its config ROM will stil=
l show the original <br>&gt; maximum speed, hence other nodes may still sen=
d packets at the original <br>&gt; speed to the PC, or to nodes for which t=
he PC will merely act as <br>&gt; repeater because it sits in the middle of=
 the bus.<br>&gt; <br>&gt; The link speed field in the config ROM can be ch=
anged too: &nbsp;In <br>&gt; ohci1394_pci_probe() in ohci1394.c, replace<br=
>&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;host-&gt;csr.lnk_spd =
=3D reg_read(ohci, OHCI1394_BusOptions) &amp; 0x7;<br>&gt; by<br>&gt; &nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;host-&gt;csr.lnk_spd =3D IEEE139=
4_SPEED_100;<br>&gt; But whether other nodes will care about it is another =
question. &nbsp;Only <br>&gt; very sophisticated firmwares would look at it=
.<br>&gt; <br>&gt; The PHY speed field in the self ID which the PC emits to=
 other nodes <br>&gt; cannot be manipulated by the drivers AFAICT. &nbsp;Am=
ong else, the self ID <br>&gt; determines how other nodes will use the PC a=
s a repeater; &nbsp;traffic <br>&gt; between Windows and Audio in the examp=
le topology above will therefore <br>&gt; happen at S400.<br>&gt; -- <br>&g=
t; Stefan Richter<br>&gt; -=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- =3D----<br>&g=
t; http://arcgraph.de/sr/<br>&gt; </div></body></html>=

------=_Part_157473_1451061362.1250530553959--



