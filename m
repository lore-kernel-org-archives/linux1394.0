Message-Id: <20041227.093040.66368488.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <41CF3A27.2000000@s5r6.in-berlin.de>
References: <41CD5915.7020105@s5r6.in-berlin.de>
	<20041225.175334.74756984.ppercot@free.fr>
	<41CF3A27.2000000@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 27 00:32:01 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On=20Sun,=2026=20Dec=202004=2023:24:39=20+0100,=20Stefan=20Richter=20<stefa=
nr@s5r6.in-berlin.de>=20wrote

>=20Patrick=20Percot=20wrote:
>=20>=20I=20put=20the=20code=20in=20nodemgr_do_irm_duties=20:
>=20>=20
>=20>=20=09=09else=20{
>=20>=20=09=09=09HPSB_DEBUG("The=20root=20node=20is=20not=20cycle=20master=
=20capable;=20"
>=20>=20=09=09=09=09=20=20=20"selecting=20a=20new=20root=20node=20and=20res=
etting...");
>=20>=20=09=09=09hpsb_send_phy_config(host,=20NODEID_TO_NODE(host->node_id)=
,=20-1);
>=20>=20=09=09=09hpsb_reset_bus(host,=20LONG_RESET_FORCE_ROOT);
>=20>=20=09=09=09wait_event_interruptible_timeout(reset_wait_queue,=200,=20=
HZ/10);
>=20>=20=09=09}
>=20>=20
>=20>=20
>=20>>>HZ/20=20does=20not=20work=20for=20my=20hardware.=20HZ/10=20works=20f=
ine.
>=20
>=20>>>But,=20there=20is=20a=20bad=20news.=20It=20=20does=20not=20work=20un=
der=202.6.9=20kernel,=20it=20works
>=20>>>only=20under=202.4.28.=20Do=20you=20have=20an=20idea=20?
>=20
>=20I=20think=20we=20still=20need=20to=20understand=20the=20real=20cause=20=
of=20the=20problem.=20Could=20
>=20you=20please=20add=20HPSB_INFOs=20into=20nodemgr_process_unit_directory=
()=20which=20
>=20show=20us=20if=20and=20when=20nodemgr=20finds=20a=20Specifier=20ID=20of=
=200x609e=20and=20a=20Version=20
>=20of=200x10483?=20I=20would=20like=20to=20verify=20my=20hypothesis=20that=
=20the=20drive's=20bridge=20
>=20gives=20a=20config=20ROM=20without=20SBP-2=20entries=20(or=20no=20ROM=
=20at=20all?)=20back=20to=20the=20
>=20nodemgr=20under=20some=20circumstances.=20

Thumbs=20up=20!!=20

Unsuccessful=20:

Dec=2027=2009:20:19=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2027=2009:20:19=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2027=2009:20:19=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2027=2009:20:19=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2027=2009:20:19=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2027=2009:20:19=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2027=2009:20:19=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2027=2009:20:19=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2027=2009:20:19=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2027=2009:20:19=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023

Successful=20:

Dec=2027=2009:23:07=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2027=2009:23:07=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2027=2009:23:07=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2027=2009:23:07=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2027=2009:23:07=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2027=2009:23:07=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0001a31200100029]
Dec=2027=2009:23:07=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0800460300f5c496]
Dec=2027=2009:23:07=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20specifier=
=20609E,=20flags=204
Dec=2027=2009:23:07=20muaddib=20kernel:=20ieee1394:=20nodemgr:=20version=20=
10483,=20flags=20C
Dec=2027=2009:23:07=20muaddib=20kernel:=20scsi0=20:=20SCSI=20emulation=20fo=
r=20IEEE-1394=20SBP-2=20Devices

=C0+
PP
--=20
NE=20MANGEZ=20PAS=20DE=20FOIE=20GRAS=20:=20http://www.stopgavage.com

Groupe=20Morbihannais=20d'Utilisateurs=20de=20Logiciels=20Libres=20http://w=
ww.tuxbihan.org
GPG=20fingerprint=20=3D=201A4F=20E154=203D2C=20A20E=20E4CA=20=20A543=207951=
=20C5C2=20E44A=20A0B5

Patrick=20Percot.



