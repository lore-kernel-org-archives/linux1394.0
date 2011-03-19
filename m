Date: Sat, 19 Mar 2011 14:52:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 31432] Resume from suspend fails on new FireWire stack
	(TSB43AB22/A IEEE-1394a-2000 Controller)
Message-ID: <20110319145248.3a5cf71f@stein>
In-Reply-To: <201103191300.p2JD07Hr032711@demeter1.kernel.org>
References: <bug-31432-4803@https.bugzilla.kernel.org/>
	<201103191300.p2JD07Hr032711@demeter1.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: BARTMON@gmail.com
Cc: linux-pm@lists.linux-foundation.org, bugzilla-daemon@bugzilla.kernel.org, linux1394-devel@lists.sourceforge.net

On=20Mar=2019=20bugzilla-daemon@bugzilla.kernel.org=20wrote:
>=20https://bugzilla.kernel.org/show_bug.cgi?id=3D31432
>=20
>=20
>=20Rafael=20J.=20Wysocki=20<rjw@sisk.pl>=20changed:
>=20
>=20=20=20=20=20=20=20=20=20=20=20=20What=20=20=20=20|Removed=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20|Added
>=20-----------------------------------------------------------------------=
-----
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20CC|=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20|rjw@s=
isk.pl
>=20=20=20=20=20=20=20=20=20=20=20Component|Hibernation/Suspend=20=20=20=20=
=20=20=20=20=20|IEEE1394
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20Blocks|=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20|7216
>=20=20=20=20=20=20=20=20=20=20AssignedTo|power-management_other@kern=20|dr=
ivers_ieee1394@kernel-bug
>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20|el-bugs.osdl.=
org=20=20=20=20=20=20=20=20=20=20=20=20|s.osdl.org
>=20=20=20=20=20=20=20=20=20=20=20=20=20Product|Power=20Management=20=20=20=
=20=20=20=20=20=20=20=20=20|Drivers

Quoting=20the=20bug=20description=20for=20linux1394-devel:

>=20Description=20From=20=20Ja=C5=A1a=20=202011-03-19=2012:34:00=20=20
>=20Created=20an=20attachment=20(id=3D51242)=20[details]
>=20dmesg=20of=202.6.38

[https://bugzilla.kernel.org/attachment.cgi?id=3D51242]

>=20
>=20I=20have=20diagnosed=20a=20regression=20in=20several=20kernel=20version=
s=20(at=20least
>=202.6.35.x=20and=20current=20stable=20version=202.6.38).=20
>=20
>=20After=20upgrading=20from=202.6.32=20(Ubuntu=2010.04)=20to=202.6.35=20(U=
bunutu=2010.10)
>=20resume=20from=20suspend=20failed=20so=20I=20came=20across=20the=20/sys/=
power/pm_trace
>=20tracing=20method=20and=20with=20that=20info=20I=20narrowed=20the=20issu=
e=20to=20a=20firewire
>=20device=20which=20seems=20to=20be=20the=20issue.=20I=20also=20tried=20th=
e=20recently=20released
>=202.6.38=20mainline=20version.
>=20
>=20A=20workaround=20which=20confirmed=20my=20suspicions=20is=20removing=20=
firewire=20modules:
>=20#=20modprobe=20-r=20firewire_core=20firewire_ohci
>=20Then=20resume=20works=20well.
>=20
>=20Here's=20the=20evidence:
>=20
>=20$=20uname=20-a
>=20Linux=20sendell=202.6.38-020638-generic=20#201103151303=20SMP=20Tue=20M=
ar=2015
>=2013:08:09=20UTC=202011=20x86_64=20GNU/Linux
>=20
>=20relevant=20part=20of=20dmesg:
>=20[=20=20=20=201.181998]=20PM:=20Hibernation=20image=20not=20present=20or=
=20could=20not=20be=20loaded.
>=20[=20=20=20=201.182017]=20registered=20taskstats=20version=201
>=20[=20=20=20=201.182307]=20=20=20Magic=20number:=200:117:476
>=20[=20=20=20=201.182310]=20=20=20hash=20matches=20/home/kernel-ppa/COD/li=
nux/drivers/base/power/main.c:514
>=20[=20=20=20=201.182370]=20pci=200000:03:05.0:=20hash=20matches
>=20[=20=20=20=201.182442]=20rtc_cmos=2000:05:=20setting=20system=20clock=
=20to=202024-03-02=2010:28:40=20UTC=20(1709375320)
>=20
>=20$=20lspci=20|=20grep=2003:05
>=2003:05.0=20FireWire=20(IEEE=201394):=20Texas=20Instruments=20TSB43AB22/A=
=20IEEE-1394a-2000=20Controller=20(PHY/Link)
>=20
>=20$=20grep=2003:05=20dmesg-38.txt=20
>=20[=20=20=20=200.360052]=20pci=200000:03:05.0:=20[104c:8023]=20type=200=
=20class=200x000c00
>=20[=20=20=20=200.360067]=20pci=200000:03:05.0:=20reg=2010:=20[mem=200xfde=
ff000-0xfdeff7ff]
>=20[=20=20=20=200.360076]=20pci=200000:03:05.0:=20reg=2014:=20[mem=200xfde=
f8000-0xfdefbfff]
>=20[=20=20=20=200.360123]=20pci=200000:03:05.0:=20supports=20D1=20D2
>=20[=20=20=20=200.360125]=20pci=200000:03:05.0:=20PME#=20supported=20from=
=20D0=20D1=20D2=20D3hot
>=20[=20=20=20=200.360130]=20pci=200000:03:05.0:=20PME#=20disabled
>=20
>=20I've=20posted=20this=20on=20Launchpad=20(Bug=20#732641)=20but=20no=20re=
sponses=20at=20all
>=20there.

Alas=20there=20are=20no=20messages=20from=20the=20firewire=20drivers=20in=
=20this=20log.=20=20Not=20even
a=20message=20from=20PCI=20core=20that=20a=20firewire-ohci=20driver=20metho=
d=20failed.=20=20Hence
we=20(linux1394-devel=20people)=20have=20nothing=20to=20go=20on=20yet.

Can=20somebody=20who=20knows=20power=20management=20explain=20what=20should=
=20be
investigated=20next?

The=20downstream=20tracker=20item=20is:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/732641

It=20contains=20a=20somewhat=20different=20failure=20description=20from=20a=
=202.6.35=20Ubuntu
kernel:

>=20Since=20upgrade=20to=2010.10/kernel=202.6.35=20kernel=20doesn't=20compl=
ete=20resume=20from
>=20suspend.
>=20
>=20$=20uname=20-a
>=20Linux=20sendell=202.6.35-27-generic=20#48-Ubuntu=20SMP=20Tue=20Feb=2022=
=2020:25:46=20UTC
>=202011=20x86_64=20GNU/Linux
>=20
>=20Xorg=20vty=20is=20blank,=20I=20can=20change=20to=20other=20vtys=20but=
=20when=20i=20return=20to=20the
>=20one=20with=20Xorg,=20switching=20no=20longer=20works.=20Only=20manual=
=20reset=20remedies
>=20this=20situation.
>=20
>=20Tried
>=20https://wiki.ubuntu.com/DebuggingKernelSuspend#%22resume-trace%22%20deb=
ugging%20procedure%20for%20finding%20buggy%20drivers
>=20
>=20[=200.714873]=20PM:=20Resume=20from=20disk=20failed.
>=20[=200.714886]=20registered=20taskstats=20version=201
>=20[=200.715167]=20Magic=20number:=200:608:476
>=20[=200.715170]=20hash=20matches=20/build/buildd/linux-2.6.35/drivers/bas=
e/power/main.c:545
>=20[=200.715213]=20pci=200000:03:05.0:=20hash=20matches
>=20[=200.715281]=20rtc_cmos=2000:05:=20setting=20system=20clock=20to=20198=
0-09-08=2010:27:51=20UTC=20(337256871)
>=20
>=20$=20lspci=20|=20grep=2003:05
>=2003:05.0=20FireWire=20(IEEE=201394):=20Texas=20Instruments=20TSB43AB22/A=
=20IEEE-1394a-2000=20Controller=20(PHY/Link)
>=20
>=20$=20dmesg|grep=20fire
>=20[=200.380065]=20pci=200000:03:05.0:=20reg=2010:=20[mem=200xfdeff000-0xf=
deff7ff]
>=20[=200.380071]=20pci=200000:03:05.0:=20reg=2014:=20[mem=200xfdef8000-0xf=
defbfff]
>=20[=200.380105]=20pci=200000:03:05.0:=20supports=20D1=20D2
>=20[=200.380107]=20pci=200000:03:05.0:=20PME#=20supported=20from=20D0=20D1=
=20D2=20D3hot
>=20[=200.380111]=20pci=200000:03:05.0:=20PME#=20disabled
>=20[=200.715213]=20pci=200000:03:05.0:=20hash=20matches
>=20[=200.893472]=20firewire_ohci=200000:03:05.0:=20PCI=20INT=20A=20->=20Li=
nk[APC4]=20->=20GSI=2019=20(level,=20low)=20->=20IRQ=2019
>=20[=200.950061]=20firewire_ohci:=20Added=20fw-ohci=20device=200000:03:05.=
0,=20OHCI=20v1.10,=204=20IR=20+=208=20IT=20contexts,=20quirks=200x2
>=20
>=20$=20lsmod|grep=20fire
>=20firewire_ohci=2024839=200
>=20firewire_core=2054327=201=20firewire_ohci
>=20crc_itu_t=201739=201=20firewire_core
>=20
>=20$sudo=20modprobe=20-r=20firewire_core=20firewire_ohci
>=20
>=20And=20then=20resuming=20from=20suspend=20works.
>=20

Ja=C5=A1a,=20are=20all=20of=20the=20dmesg=20messages=20in=20this=20report=
=20from=20the=20same=20session?

Linux-pm=20folks,=20why=20is=20the=20PM=20Restore=20failure=20reported=20at=
=200.714873=20but=20the
system=20proceeds=20and=20logs=20successful=20attachment=20of=20firewire-oh=
ci's=20pci_probe
to=20the=20PCI=20device?

Also,=20why=20is=20base/power/main.c::device_resume=20mentioned=20in=20the=
=20PM=20trace
but=20there=20is=20no=20hint=20in=20the=20log=20that=20firewire-ohci's=20pc=
i_resume=20was=20called?

Side=20note:=20=20While=20firewire-ohci's=20pci_probe=20succeeded,=20the=20=
controller
might=20actually=20not=20have=20become=20operational.=20=20Usually=20the=20=
success=20message
from=20firewire-ohci=20should=20be=20followed=20on=20circa=20500=20ms=20aft=
erwards=20by=20a
message=20like=20this:=20"firewire_core:=20created=20device=20fw0:=20GUID
00110600000041cc,=20S400"

Can=20somebody=20comment=20on=20the=20phenomenon=20that=20VT=20switching=20=
was=20affected?=20...
Well,=20maybe=20firewire-core=20hung=20in=20a=20workqueue=20job=20which=20i=
n=20turn=20prevented
subsequent=20processing=20of=20other=20subsystems'=20workqueue=20jobs.=20=
=20This=20can=20be
much=20more=20of=20a=20problem=20with=20a=20kernel=20like=202.6.35=20than=
=20with=20newer=20ones
with=20concurrency=20managed=20workqueues=20(2.6.36=20and=20later).

(Ja=C5=A1a,=20prefer=20reply-to-all=20for=20responses.=20Thanks=20for=20you=
r=20reports=20so=20far.)
--=20
Stefan=20Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D=20--=3D=3D=20=3D--=3D=3D
http://arcgraph.de/sr/



