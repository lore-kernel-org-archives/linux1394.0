Message-Id: <20041228.232859.74757777.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <41D097D4.7010408@s5r6.in-berlin.de>
References: <41CF3A27.2000000@s5r6.in-berlin.de>
	<20041227.093040.66368488.ppercot@free.fr>
	<41D097D4.7010408@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 28 14:30:01 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On=20Tue,=2028=20Dec=202004=2000:16:36=20+0100,=20Stefan=20Richter=20<stefa=
nr@s5r6.in-berlin.de>=20wrote


[..Zapp=E9=2029=20lignes=20et=202105=20caract=E8res..]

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

OK=20:

Dec=2028=2022:38:34=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2028=2022:38:34=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2028=2022:38:34=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2028=2022:38:34=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2028=2022:38:34=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2028=2022:38:34=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2022:38:34=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0001a31200100029]
Dec=2028=2022:38:34=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2022:38:34=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0800460300f5c496]
Dec=2028=2022:38:34=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20specifier=
=20609E,=20flags=204
Dec=2028=2022:38:34=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20version=20=
10483,=20flags=20C
Dec=2028=2022:38:34=20muaddib=20kernel:=20scsi0=20:=20SCSI=20emulation=20fo=
r=20IEEE-1394=20SBP-2=20Devices

not=20OK=20:

Dec=2028=2022:40:14=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2028=2022:40:14=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2028=2022:40:14=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2028=2022:40:14=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2028=2022:40:14=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023
Dec=2028=2022:40:14=20muaddib=20kernel:=20Adding=20265032k=20swap=20on=20/d=
ev/hda5.=20=20Priority:-1=20extents:1
Dec=2028=2022:40:14=20muaddib=20kernel:=20EXT3=20FS=20on=20hda3,=20internal=
=20journal
Dec=2028=2022:40:14=20muaddib=20kernel:=20ieee1394:=20Error=20in=20nodemgr_=
bus_read:=20-11

I=20attempted=20to=20remove=20the=20modules=20and=20to=20reload=20them=20:

Dec=2028=2023:00:41=20muaddib=20kernel:=20ieee1394:=20Node=20removed:=20ID:=
BUS[0-01:1023]=20=20GUID[0800460300f5c496]
Dec=2028=2023:00:41=20muaddib=20kernel:=20ieee1394:=20Node=20removed:=20ID:=
BUS[0-00:1023]=20=20GUID[0001a31200100029]
Dec=2028=2023:00:54=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2028=2023:00:54=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2028=2023:00:54=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2028=2023:00:54=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2023:00:55=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023
Dec=2028=2023:00:56=20muaddib=20kernel:=20ieee1394:=20Error=20in=20nodemgr_=
bus_read:=20-11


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
=20or=201394commander.=20

gscanbus=20finds=20correctly=20the=20nodes.=20

A=20=20reset=20=20generates=20=20this,=20but=20=20don't=20=20help=20=20to=
=20=20make=20things=20=20work=20=20when
reloading=20modules=20(all=20modules=20or=20only=20sbp2).=20

Dec=2028=2023:06:17=20muaddib=20kernel:=20ieee1394:=20unsolicited=20respons=
e=20packet=20received=20-=20no=20tlabel=20match
Dec=2028=2023:06:51=20muaddib=20kernel:=20ieee1394:=200-00:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2023:06:51=20muaddib=20kernel:=20ieee1394:=200-01:1023=20info_leng=
th=20=3D=204,=20crc_length=20=3D=204
Dec=2028=2023:06:52=20muaddib=20kernel:=20ieee1394:=20unsolicited=20respons=
e=20packet=20received=20-=20no=20tlabel=20match

>=20
>=20What=20still=20puzzles=20me=20is=20why=20your=20additional=20pause=20he=
lps=20in=20kernel=202.4=20
>=20but=20not=20in=20kernel=202.6.=20There=20are=20a=20number=20of=20differ=
ences=20between=20the=20old=20
>=20and=20new=20code=20of=20nodemgr=20but=20I=20discovered=20nothing=20rele=
vant=20yet.=20Maybe=20
>=20kernel=202.6=20does=20not=20really=20sit=20through=20this=20pause=20bec=
ause=20the=20bus=20reset=20
>=20from=20irm_duties=20interrupts=20the=20sleeping=20function.
>=20--=20
>=20Stefan=20Richter
>=20-=3D=3D=3D=3D=3D-=3D-=3D--=20=3D=3D--=20=3D=3D=3D--
>=20http://arcgraph.de/sr/

=C0+
PP
--=20
NE=20MANGEZ=20PAS=20DE=20FOIE=20GRAS=20:=20http://www.stopgavage.com

Groupe=20Morbihannais=20d'Utilisateurs=20de=20Logiciels=20Libres=20http://w=
ww.tuxbihan.org
GPG=20fingerprint=20=3D=201A4F=20E154=203D2C=20A20E=20E4CA=20=20A543=207951=
=20C5C2=20E44A=20A0B5

Patrick=20Percot.



