Message-Id: <20041225.175334.74756984.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <41CD5915.7020105@s5r6.in-berlin.de>
References: <1103902547.3839.16.camel@kino.dennedy.org>
	<20041225.010404.130242971.ppercot@free.fr>
	<41CD5915.7020105@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 25 08:54:01 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On=20Sat,=2025=20Dec=202004=2013:12:05=20+0100,=20Stefan=20Richter=20<stefa=
nr@s5r6.in-berlin.de>=20wrote

>=20Patrick=20Percot=20wrote:
>=20>=20I=20moved=20my=20code=20back=20to=20nodemgr.c,
>=20
>=20Where=20did=20you=20move=20it,=20nodemgr_host_thread,=20*_irm_duties,=
=20one=20of=20the=20
>=20functions=20for=20device=20probing,=20or=20nodemgr_host_reset?=20I=20th=
ink=20it=20would=20be=20
>=20good=20to=20concentrate=20all=20timing=20related=20code=20in=20nodemgr_=
host_thread.
>=20(Of=20course=20there=20are=20also=20some=20other=20timeouts=20and=20del=
ays=20in=20sbp2.)
>=20

I=20put=20the=20code=20in=20nodemgr_do_irm_duties=20:

=09=09else=20{
=09=09=09HPSB_DEBUG("The=20root=20node=20is=20not=20cycle=20master=20capabl=
e;=20"
=09=09=09=09=20=20=20"selecting=20a=20new=20root=20node=20and=20resetting..=
.");
=09=09=09hpsb_send_phy_config(host,=20NODEID_TO_NODE(host->node_id),=20-1);
=09=09=09hpsb_reset_bus(host,=20LONG_RESET_FORCE_ROOT);
=09=09=09wait_event_interruptible_timeout(reset_wait_queue,=200,=20HZ/10);
=09=09}

>=20>=20HZ/20=20does=20not=20work=20for=20my=20hardware.=20HZ/10=20works=20=
fine.
>=20
>=20That=20would=20be
>=20=20=20-=20nodemgr's=20original=20252ms,
>=20=20=20-=20your=20additional=20100ms,
>=20=20=20-=20then=20nodemgr=20scans=20the=20bus,=20binds=20sbp2=20to=20a=
=20device,=20sbp2=20also=20scans
>=20=20=20=20=20the=20device's=20config=20ROM,
>=20=20=20-=20then=20sbp2=20waits=20for=201000ms=20(only=20on=201st=20login=
,=20not=20on=20a=20reconnect),
>=20=20=20-=20then=20logs=20in,=20adds=20it=20to=20scsi,=20scsi=20scans=20i=
t=20with=20an=20inquiry=20command.
>=20
>=20>=20But,=20there=20is=20a=20bad=20news.=20It=20=20does=20not=20work=20u=
nder=202.6.9=20kernel,=20it=20works
>=20>=20only=20under=202.4.28.=20Do=20you=20have=20an=20idea=20?
>=20
>=20Does=20it=20still=20fail=20the=20same=20way=20as=20you=20described=20in=
=20November=20in=20"Problem=20
>=20loading=20SCSI=20Host",=20i.e.=20misses=20to=20detect=20SBP-2=20capabil=
ity=20without=20error=20
>=20message?=20Or=20are=20there=20new=20failure=20symptoms?
>=20

No=20differences=20with=20the=20problem=20described=20in=20november.=20=20P=
lease=20find=20here
two=20extracts=20of=20kern.log,=20with=20unsuccessful=20scsi=20attachment.

Dec=2025=2017:32:47=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2025=2017:32:47=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2025=2017:32:47=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2025=2017:32:47=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2025=2017:32:47=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Driver=20forc=
ed=20to=20serialize=20I/O=20(serialize_io=20=3D=201)
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20unsolicited=20respons=
e=20packet=20received=20-=20no=20tlabel=20match
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2025=2017:32:47=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023

In=20the=20previous=20extract,=20there=20=20is=20an=20unsollicited=20packet=
,=20but=20not=20there
in=20this=20one=20:

Dec=2025=2000:28:31=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2025=2000:28:31=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2025=2000:28:31=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2025=2000:28:31=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2025=2000:28:31=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2025=2000:28:31=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Driver=20forc=
ed=20to=20serialize=20I/O=20(serialize_io=20=3D=201)
Dec=2025=2000:28:31=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0800460300f5c496]
Dec=2025=2000:28:31=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0001a31200100029]
Dec=2025=2000:28:31=20muaddib=20kernel:=20ieee1394:=20The=20root=20node=20i=
s=20not=20cycle=20master=20capable;=20selecting=20a=20new=20root=20node=20a=
nd=20resetting...
Dec=2025=2000:28:31=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
1:1023=20->=200-00:1023
Dec=2025=2000:28:31=20muaddib=20kernel:=20ieee1394:=20Node=20changed:=200-0=
0:1023=20->=200-01:1023

And=20a=20success=20:

Dec=2025=2000:26:51=20muaddib=20kernel:=20ohci1394:=20$Rev:=201223=20$=20Be=
n=20Collins=20<bcollins@debian.org>
Dec=2025=2000:26:51=20muaddib=20kernel:=20ACPI:=20PCI=20interrupt=200000:00=
:0e.0[A]=20->=20GSI=209=20(level,=20low)=20->=20IRQ=209
Dec=2025=2000:26:51=20muaddib=20kernel:=20PCI:=20Setting=20latency=20timer=
=20of=20device=200000:00:0e.0=20to=2064
Dec=2025=2000:26:51=20muaddib=20kernel:=20ohci1394:=20fw-host0:=20OHCI-1394=
=201.0=20(PCI):=20IRQ=3D[9]=20=20MMIO=3D[e8004000-e80047ff]=20=20Max=20Pack=
et=3D[2048]
Dec=2025=2000:26:51=20muaddib=20kernel:=20sbp2:=20$Rev:=201219=20$=20Ben=20=
Collins=20<bcollins@debian.org>
Dec=2025=2000:26:51=20muaddib=20kernel:=20ieee1394:=20sbp2:=20Driver=20forc=
ed=20to=20serialize=20I/O=20(serialize_io=20=3D=201)
Dec=2025=2000:26:51=20muaddib=20kernel:=20ieee1394:=20Node=20added:=20ID:BU=
S[0-00:1023]=20=20GUID[0001a31200100029]
Dec=2025=2000:26:51=20muaddib=20kernel:=20ieee1394:=20Host=20added:=20ID:BU=
S[0-01:1023]=20=20GUID[0800460300f5c496]
Dec=2025=2000:26:51=20muaddib=20kernel:=20scsi0=20:=20SCSI=20emulation=20fo=
r=20IEEE-1394=20SBP-2=20Devices

>=20>=20I=20am=20using=20a=202.4.28=20kernel,=20because=20processes=20launc=
hed=20under=20Emacs=20(Java
>=20>=20compiler,=20=20LaTeX=20processor,=20=20...)=20=20are=20=20approxima=
tively=2010=20=20or=20=2020=20times
>=20>=20slower=20and=20are=20much=20more=20CPU=20greedy=20under=202.6.9=20t=
han=20under=202.4.28,=20and=20I
>=20>=20have=20not=20discovered=20the=20reason=20(I=20have=20not=20searched=
=20yet=20:).
>=20
>=20Hmm,=20no=20idea.=20Maybe=20it=20is=20related=20to=20task=20scheduler/=
=20preemption/=20IO=20
>=20scheduler/=20network=20scheduler/=20missing=20DRI/=20power=20management=
...=20

I=20saw=20=20that=20the=20value=20of=20=20HZ=20has=20been=20=20modified=20(=
100=20in=202.4=20=20kernels=20and
1000=20in=202.6=20=20kernels),=20and=20I=20tried=20to=20compile=20the=20=20=
2.6.9=20kernel=20with=20the
old=20value.=20No=20difference.=20I=20will=20search=20in=20the=20Emacs=20li=
sts,=20the=20cause=20of
the=20problem=20has=20certainly=20been=20solved.

>=20--=20
>=20Stefan=20Richter
>=20-=3D=3D=3D=3D=3D-=3D-=3D--=20=3D=3D--=20=3D=3D--=3D
>=20http://arcgraph.de/sr/
>=20

=C0+
PP
--=20
NE=20MANGEZ=20PAS=20DE=20FOIE=20GRAS=20:=20http://www.stopgavage.com

Groupe=20Morbihannais=20d'Utilisateurs=20de=20Logiciels=20Libres=20http://w=
ww.tuxbihan.org
GPG=20fingerprint=20=3D=201A4F=20E154=203D2C=20A20E=20E4CA=20=20A543=207951=
=20C5C2=20E44A=20A0B5

Patrick=20Percot.



