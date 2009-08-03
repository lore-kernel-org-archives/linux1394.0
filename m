Date: Mon, 3 Aug 2009 23:53:31 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1385779292.3688601249336411421.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <59ad55d30908031435j49ca8ca8iff2796bb5f1f4c6a@mail.gmail.com>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_110566_235951722.1249336411420"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

------=_Part_110566_235951722.1249336411420
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Christian,=20

Thanks for your answer.=20

About cables and PCILynx, I'm about to work on shorter cables tomorrow.=20
About the sound device, it really works good with the current cables and th=
e following topography:=20
OHCI PC1 -- OHCI PC2 -- Audio device=20
where PC1 is running a windows OS with the drivers working as with a direct=
 connection.=20
PC2 is running a linux OS and I am even able to view isosynchronous packets=
 transmitted by audio device to PC1 (of course, async is working if the dev=
ice is well initiated).=20
As far as I remember, I also test this audio device with a camcorder simult=
aneously on the same OHCI PCMCIA card and it works great too (perhaps some =
frames lost when I plug the audio device, due to a bus reset).=20
So I will soon try with other cables and a PCILynx-2 if it can make things =
better.=20

Regards,=20
Olivier=20

Thanks for=20
----- "Kristian H=C3=B8gsberg" <krh@bitplanet.net> a =C3=A9crit :=20

> Hey guys,=20
>=20
> The pcilynx card should always look like a phy with no link layer=20
> (that is, like a hub) to the other nodes on the bus, whether the=20
> driver is loaded or not and whether nosy-dump runs or not. That means=20
> that it shouldn't affect any other nodes on the bus and the details of=20
> how the nodes are connected shouldn't matter either.=20
>=20
> Of course, that's the theory. In practice there's a lot that can go=20
> wrong. Faulty cables are more common than you'd think. In this case=20
> I have a hunch that the audio device isn't written to support more=20
> than itself and a PC on the bus. A lot of early firewire devices have=20
> really simple firmware that isn't written to handle "complicated" bus=20
> topologies. Or it could be the windows software to discover the=20
> device gets confused. One thing to try out is to put a regular hub=20
> between the PC and the soundcard and see if that breaks it too. If=20
> that's the case, my bet is that the soundcard can't handle setups with=20
> more than two nodes. Or you could try connecting both your camcorder=20
> and the soundcard and see if windows detects the soundcard in that=20
> case.=20
>=20
> I've always only used pcilynx2 cards but I've not heard of problems=20
> with pcilynx (however, I'm not sure I've ever heard from people using=20
> nosy with a pcilynx card...).=20
>=20
> cheers,=20
> Kristian=20
>=

------=_Part_110566_235951722.1249336411420
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi Christian,<br><br>Thanks for your answer.<br><br>About cables and PCILy=
nx, I'm about to work on shorter cables tomorrow.<br>About the sound device=
, it really works good with the current cables and the following topography=
:<br>OHCI PC1 -- OHCI PC2 -- Audio device<br>where PC1 is running a windows=
 OS with the drivers working as with a direct connection.<br>PC2 is running=
 a linux OS and I am even able to view isosynchronous packets transmitted b=
y audio device to PC1 (of course, async is working if the device is well in=
itiated).<br>As far as I remember, I also test this audio device with a cam=
corder simultaneously on the same OHCI PCMCIA card and it works great too (=
perhaps some frames lost when I plug the audio device, due to a bus reset).=
<br>So I will soon try with other cables and a PCILynx-2 if it can make thi=
ngs better.<br><br>Regards,<br>Olivier<br><br>Thanks for <br>----- "Kristia=
n H=C3=B8gsberg" &lt;krh@bitplanet.net&gt; a =C3=A9crit :
<br><br>&gt; Hey guys,<br>&gt; <br>&gt; The pcilynx card should always look=
 like a phy with no link layer<br>&gt; (that is, like a hub) to the other n=
odes on the bus, whether the<br>&gt; driver is loaded or not and whether no=
sy-dump runs or not. &nbsp;That means<br>&gt; that it shouldn't affect any =
other nodes on the bus and the details of<br>&gt; how the nodes are connect=
ed shouldn't matter either.<br>&gt; <br>&gt; Of course, that's the theory. =
&nbsp;In practice there's a lot that can go<br>&gt; wrong. &nbsp;Faulty cab=
les are more common than you'd think. &nbsp;In this case<br>&gt; I have a h=
unch that the audio device isn't written to support more<br>&gt; than itsel=
f and a PC on the bus. &nbsp;A lot of early firewire devices have<br>&gt; r=
eally simple firmware that isn't written to handle "complicated" bus<br>&gt=
; topologies. &nbsp;Or it could be the windows software to discover the<br>=
&gt; device gets confused. One thing to try out is to put a regular hub<br>=
&gt; between the PC and the soundcard and see if that breaks it too. &nbsp;=
If<br>&gt; that's the case, my bet is that the soundcard can't handle setup=
s with<br>&gt; more than two nodes. &nbsp;Or you could try connecting both =
your camcorder<br>&gt; and the soundcard and see if windows detects the sou=
ndcard in that<br>&gt; case.<br>&gt; <br>&gt; I've always only used pcilynx=
2 cards but I've not heard of problems<br>&gt; with pcilynx (however, I'm n=
ot sure I've ever heard from people using<br>&gt; nosy with a pcilynx card.=
..).<br>&gt; <br>&gt; cheers,<br>&gt; Kristian<br>&gt; </div></body></html>=

------=_Part_110566_235951722.1249336411420--



