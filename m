Message-Id: <20041229.230200.104027858.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <200412291722.iBTHM6Aq025194@einhorn.in-berlin.de>
References: <20041228.232859.74757777.ppercot@free.fr>
	<200412291722.iBTHM6Aq025194@einhorn.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 29 14:03:02 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On=20Wed,=2029=20Dec=202004=2018:25:42=20+0100=20(CET),=20Stefan=20Richter=
=20<stefanr@s5r6.in-berlin.de>=20wrote


[..Zapp=E9=2010=20lignes=20et=20670=20caract=E8res..]

>=20
>=20crc_length=20=3D=204=20is=20OK=20for=20the=20host=20(if=20no=20ROM=20en=
try=20for=20eth1394
>=20was=20aded)=20but=20not=20for=20an=20SBP-2=20unit.=20

same=20values=20for=20kernel=202.4

Dec=2029=2008:31:22=20muaddib=20kernel:=20ohci1394:=20$Rev:=201045=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2029=2008:31:22=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=2000:0e.0=20to=2064
Dec=2029=2008:31:22=20muaddib=20kernel:=20ohci1394_0:=20OHCI-1394=201.0=20(=
PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Packet=3D[2048]
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20jiffies=20=
2B3
Dec=2029=2008:31:22=20muaddib=20kernel:=20SCSI=20subsystem=20driver=20Revis=
ion:=201.00
Dec=2029=2008:31:22=20muaddib=20kernel:=20sbp2:=20$Rev:=201074=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Driver=20forc=
ed=20to=20serialize=20I/O=20(serialize_io=20=3D=201)
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20specifier=
=20609E,=20flags=2024
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20version=20=
10483,=20flags=202C
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023
Dec=2029=2008:31:22=20muaddib=20kernel:=20scsi0=20:=20SCSI=20emulation=20fo=
r=20IEEE-1394=20SBP-2=20Devices
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Logged=20into=
=20SBP-2=20device
Dec=2029=2008:31:22=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Node=200-00:1=
023:=20Max=20speed=20[S400]=20-=20Max=20payload=20[2048]

>=20Maybe=20my=20logging=20entry=20was
>=20not=20entirely=20correct.=20(But=20your=20logs=20are=20helpful=20anyway=
.)=20

Tell=20me=20if=20I=20can=20add=20something=20else.=20

>=20
>=20>>=20Does=20it=20just=20need=20a=20bit=20more=20time?=20This=20could=20=
be=20easily=20found
>=20>>=20out=20with=20gscanbus.=20When=20you=20start=20it,=20gscanbus=20fet=
ches=20the=20ROM
>=20>>=20without=20help=20of=20the=20nodemgr.
>=20...
>=20>=20gscanbus=20finds=20correctly=20the=20nodes.=20
>=20
>=20Including=20the=20specifier=20and=20version=20for=20SBP-2?=20Thanks,

SelfID=20Info
-----------
Physical=20ID:=201
Link=20active:=20Yes
Gap=20Count:=2063
PHY=20Speed:=20S400
PHY=20Delay:=20<=3D144ns
IRM=20Capable:=20Yes
Power=20Class:=20None
Port=200:=20Connected=20to=20child=20node
Init.=20reset:=20Yes

CSR=20ROM=20Info
------------
GUID:=200x0800460300F5C496
Node=20Capabilities:=200x000083C0
Vendor=20ID:=200x00000000
Unit=20Spec=20ID:=200x00000000
Unit=20SW=20Version:=200x00000000
Model=20ID:=200x00000000
Nr.=20Textual=20Leafes:=201

Vendor:=20=20XEROX=20CORPORATION
Textual=20Leafes:=20
Linux=20OHCI-1394

AV/C=20Subunits
-------------
N/A


SelfID=20Info
-----------
Physical=20ID:=200
Link=20active:=20Yes
Gap=20Count:=2063
PHY=20Speed:=20S400
PHY=20Delay:=20<=3D144ns
IRM=20Capable:=20No
Power=20Class:=20None
Port=200:=20Connected=20to=20parent=20node
Port=201:=20Not=20connected
Init.=20reset:=20No

CSR=20ROM=20Info
------------
GUID:=200x0001A31200100029
Node=20Capabilities:=200x000083C0
Vendor=20ID:=200x000001A3
Unit=20Spec=20ID:=200x0000609E
Unit=20SW=20Version:=200x00010483
Model=20ID:=200x00008034
Nr.=20Textual=20Leafes:=201

Vendor:=20=20GENESYS=20LOGIC,=20INC.
Textual=20Leafes:=20
Generic

AV/C=20Subunits
-------------
N/A

=C0+
PP
--=20
NE=20MANGEZ=20PAS=20DE=20FOIE=20GRAS=20:=20http://www.stopgavage.com

Groupe=20Morbihannais=20d'Utilisateurs=20de=20Logiciels=20Libres=20http://w=
ww.tuxbihan.org
GPG=20fingerprint=20=3D=201A4F=20E154=203D2C=20A20E=20E4CA=20=20A543=207951=
=20C5C2=20E44A=20A0B5

Patrick=20Percot.



