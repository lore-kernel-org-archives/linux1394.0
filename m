Message-Id: <20041228.113847.112624179.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <41D097D4.7010408@s5r6.in-berlin.de>
References: <41CF3A27.2000000@s5r6.in-berlin.de>
	<20041227.093040.66368488.ppercot@free.fr>
	<41D097D4.7010408@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 28 02:40:02 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On=20Tue,=2028=20Dec=202004=2000:16:36=20+0100,=20Stefan=20Richter=20<stefa=
nr@s5r6.in-berlin.de>=20wrote


[..Zapp=E9=2027=20lignes=20et=202034=20caract=E8res..]

>=20Sorry=20to=20bother=20you=20again,=20I=20should=20have=20thought=20on=
=20that=20earlier:

You=20don't=20bother=20me.=20

>=20
>=20Could=20you=20also=20add=20an=20error=20check=20in=20the=20callback=20t=
hat=20fetches=20the=20ROM=20
>=20and=20a=20check=20of=20the=20size=20of=20the=20ROM?=20I=20attached=20pa=
tches=20for=20kernel=202.6=20
>=20and=202.4=20although=202.6=20is=20more=20interesting.=20I=20get=20for=
=20a=20correctly=20working=20
>=20HDD:=20info_length=20=3D=204,=20crc_length=20=3D=2040,=20and=20for=20a=
=20CD-RW:=20info_length=20=3D=204,=20
>=20crc_length=20=3D=2048.=20It=20should=20be=204=20=3D=20info_length=20<=
=20crc_length=20<=3D=20255.=20
>=20crc_length=20is=20the=20length=20of=20the=20whole=20ROM=20in=20quadlets.
>=20
>=20The=20next=20step=20is=20to=20reconstruct=20the=20circumstances=20which=
=20lead=20to=20
>=20successful=20scanning=20of=20the=20drive=20give.=20Does=20it=20just=20n=
eed=20a=20bit=20more=20
>=20time?=20This=20could=20be=20easily=20found=20out=20with=20gscanbus.=20W=
hen=20you=20start=20it,=20
>=20gscanbus=20fetches=20the=20ROM=20without=20help=20of=20the=20nodemgr.=
=20Or=20does=20an=20
>=20additional=20bus=20reset=20help?=20(Another=20reset=20after=20the=20one=
=20which=20selects=20a=20
>=20new=20root=20node.)=20You=20can=20issue=20a=20reset=20with=20gscanbus=
=20or=201394commander.
>=20
>=20What=20still=20puzzles=20me=20is=20why=20your=20additional=20pause=20he=
lps=20in=20kernel=202.4=20
>=20but=20not=20in=20kernel=202.6.=20There=20are=20a=20number=20of=20differ=
ences=20between=20the=20old=20
>=20and=20new=20code=20of=20nodemgr=20but=20I=20discovered=20nothing=20rele=
vant=20yet.=20Maybe=20
>=20kernel=202.6=20does=20not=20really=20sit=20through=20this=20pause=20bec=
ause=20the=20bus=20reset=20
>=20from=20irm_duties=20interrupts=20the=20sleeping=20function.=20

I=20will=20try=20this=20later=20today.=20

I=20found=20that=20in=20kern.log=20(while=20=20booting=20with=20a=202.4.28=
=20kernel).=20The=20only
difference=20is=20when=20the=20specifier=20and=20version=20are=20found.=20I=
t=20could=20perhaps
be=20useful.

Dec=2027=2014:49:24=20muaddib=20kernel:=20ohci1394:=20$Rev:=201045=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2027=2014:49:24=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=2000:0e.0=20to=2064
Dec=2027=2014:49:24=20muaddib=20kernel:=20ohci1394_0:=20OHCI-1394=201.0=20(=
PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Packet=3D[2048]
Dec=2027=2014:49:24=20muaddib=20kernel:=20SCSI=20subsystem=20driver=20Revis=
ion:=201.00
Dec=2027=2014:49:24=20muaddib=20kernel:=20sbp2:=20$Rev:=201074=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Driver=20forc=
ed=20to=20serialize=20I/O=20(serialize_io=20=3D=201)
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20specifier=
=20609E,=20flags=2024
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20version=20=
10483,=20flags=202C
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0001a31200100029]
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0800460300f5c496]
Dec=2027=2014:49:24=20muaddib=20kernel:=20scsi0=20:=20SCSI=20emulation=20fo=
r=20IEEE-1394=20SBP-2=20Devices
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Logged=20into=
=20SBP-2=20device
Dec=2027=2014:49:24=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Node=200-00:1=
023:=20Max=20speed=20[S400]=20-=20Max=20payload=20[2048]

Dec=2028=2009:31:40=20muaddib=20kernel:=20ohci1394:=20$Rev:=201045=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2028=2009:31:40=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=2000:0e.0=20to=2064
Dec=2028=2009:31:40=20muaddib=20kernel:=20ohci1394_0:=20OHCI-1394=201.0=20(=
PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Packet=3D[2048]
Dec=2028=2009:31:40=20muaddib=20kernel:=20SCSI=20subsystem=20driver=20Revis=
ion:=201.00
Dec=2028=2009:31:40=20muaddib=20kernel:=20sbp2:=20$Rev:=201074=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Driver=20forc=
ed=20to=20serialize=20I/O=20(serialize_io=20=3D=201)
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20specifier=
=20609E,=20flags=2024
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20version=20=
10483,=20flags=202C
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023
Dec=2028=2009:31:40=20muaddib=20kernel:=20scsi0=20:=20SCSI=20emulation=20fo=
r=20IEEE-1394=20SBP-2=20Devices
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Logged=20into=
=20SBP-2=20device
Dec=2028=2009:31:40=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Node=200-00:1=
023:=20Max=20speed=20[S400]=20-=20Max=20payload=20[2048]


=C0+
PP
--=20
NE=20MANGEZ=20PAS=20DE=20FOIE=20GRAS=20:=20http://www.stopgavage.com

Groupe=20Morbihannais=20d'Utilisateurs=20de=20Logiciels=20Libres=20http://w=
ww.tuxbihan.org
GPG=20fingerprint=20=3D=201A4F=20E154=203D2C=20A20E=20E4CA=20=20A543=207951=
=20C5C2=20E44A=20A0B5

Patrick=20Percot.



