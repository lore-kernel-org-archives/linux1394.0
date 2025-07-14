Date: Mon, 14 Jul 2025 16:50:42 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: Re: Possible regression with the FW643 chipset
In-Reply-To: <20250620131249.GA5617@workstation.local>
References: <aFSbwoRkxkISumSk@marvin.atrad.com.au>
 <20250620131249.GA5617@workstation.local>
Message-ID: <2453DA13-71FC-4327-BF67-68E89C948F08@paranoici.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary=----27DP0YX004X9QTQCTFW4TLP01VNNJU
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Takashi Sakamoto <o-takashi@sakamocchi.jp>, Jonathan Woithe <jwoithe@just42.net>

------27DP0YX004X9QTQCTFW4TLP01VNNJU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

So looking at your previous mail output Takashi-san

Capabilities: [4c] MSI: Enable-

So seems like in your case quirk=3D0x10 seems to be applied. That disables =
MSI capability. That was found in other thread to be coherent solution to a=
ll mentioned problems me and other users had. Even hot-plug works correctly=
 with that quirk.

Did you apply quirk yourself manually in co fig and forgot. Or the kernel a=
pplied it by itself? Is it really applied in your case?

Looking at the code in master the quirk suppose to be applied only to FW643=
 hw rev6 or pci id 6 or some sort. And I believe it is needed in general fo=
r that chip. (So ANY_PCI_ID as other quirks are set for other chipsets.)

Possibly needed for other LSI (Agere) chips as well. Not only FW643.

So for me its solved for now.

But just looking for proper solution upstream.

On June 20, 2025 1:12:49 PM UTC, Takashi Sakamoto <o-takashi@sakamocchi.jp> wr=
ote:
>Hi,
>
>On Fri, Jun 20, 2025 at 08:52:42AM +0930, Jonathan Woithe wrote:
>> Alternatively, are there any FW643 users who have no problem with device
>> detection under a 6.12.x (or later) kernel?  If so this would conclusive=
ly
>> rule out a kernel issue.
>
>I can not regenerate the issue with the kernel modules provided by the
>stock kernel in Ubuntu 25.04 amd64 (v6.14). The machine consists of
>
>* ASUSTeK COMPUTER INC. TUF GAMING X570-PLUS
>* AMD Ryzen=E2=84=A2 7 5700G with Radeon=E2=84=A2 Graphics =C3=97 16
>
>
>```
>$ dpkg -S /lib/modules/6.14.0-15-generic/kernel/drivers/firewire/*
>linux-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kern=
el/drivers/firewire/firewire-core.ko.zst
>linux-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kern=
el/drivers/firewire/firewire-net.ko.zst
>linux-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kern=
el/drivers/firewire/firewire-ohci.ko.zst
>linux-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kern=
el/drivers/firewire/firewire-sbp2.ko.zst
>linux-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kern=
el/drivers/firewire/nosy.ko.zst
>
>$ sudo lspci -vvnn
>06:00.0 FireWire (IEEE 1394) [0c00]: LSI Corporation FW643 [TrueFire] PCIe=
 1394b Controller [11c1:5901] (rev 06) (prog-if 10 [OHCI])
>        Subsystem: LSI Corporation FW643 [TrueFire] PCIe 1394b Controller =
[11c1:5900]
>        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr=
- Stepping- SERR- FastB2B- DisINTx-
>        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort- <=
TAbort- <MAbort- >SERR- <PERR- INTx-
>        Latency: 0, Cache Line Size: 64 bytes
>        Interrupt: pin A routed to IRQ 40
>        IOMMU group: 20
>        Region 0: Memory at fc600000 (64-bit, non-prefetchable) [size=3D4K]
>        Capabilities: [44] Power Management version 3
>                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D375mA PME(D0+,D1+=
,D2+,D3hot+,D3cold+)
>                Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME+
>        Capabilities: [4c] MSI: Enable- Count=3D1/1 Maskable- 64bit+
>                Address: 0000000000000000  Data: 0000
>        Capabilities: [60] Express (v1) Endpoint, IntMsgNum 0
>                DevCap: MaxPayload 256 bytes, PhantFunc 0, Latency L0s <4u=
s, L1 <64us
>                        ExtTag- AttnBtn- AttnInd- PwrInd- RBE+ FLReset- Sl=
otPowerLimit 0W TEE-IO-
>                DevCtl: CorrErr+ NonFatalErr+ FatalErr+ UnsupReq+
>                        RlxdOrd+ ExtTag- PhantFunc- AuxPwr- NoSnoop-
>                        MaxPayload 128 bytes, MaxReadReq 512 bytes
>                DevSta: CorrErr- NonFatalErr- FatalErr- UnsupReq- AuxPwr+ =
TransPend-
>                LnkCap: Port #0, Speed 2.5GT/s, Width x1, ASPM L0s L1, Exi=
t Latency L0s <512ns, L1 <64us
>                        ClockPM+ Surprise- LLActRep- BwNot- ASPMOptComp-
>                LnkCtl: ASPM Disabled; RCB 64 bytes, LnkDisable- CommClk+
>                        ExtSynch- ClockPM- AutWidDis- BWInt- AutBWInt-
>                LnkSta: Speed 2.5GT/s, Width x1
>                        TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-
>        Capabilities: [100 v1] Advanced Error Reporting
>                UESta:  DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt-=
 RxOF- MalfTLP-
>                        ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP-=
 AtomicOpBlocked- TLPBlockedErr-
>                        PoisonTLPBlocked- DMWrReqBlocked- IDECheck- MisIDE=
TLP- PCRC_CHECK- TLPXlatBlocked-
>                UEMsk:  DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt-=
 RxOF- MalfTLP-
>                        ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP-=
 AtomicOpBlocked- TLPBlockedErr-
>                        PoisonTLPBlocked- DMWrReqBlocked- IDECheck- MisIDE=
TLP- PCRC_CHECK- TLPXlatBlocked-
>                UESvrt: DLP+ SDES+ TLP- FCP+ CmpltTO- CmpltAbrt- UnxCmplt-=
 RxOF+ MalfTLP+
>                        ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP-=
 AtomicOpBlocked- TLPBlockedErr-
>                        PoisonTLPBlocked- DMWrReqBlocked- IDECheck- MisIDE=
TLP- PCRC_CHECK- TLPXlatBlocked-
>                CESta:  RxErr- BadTLP- BadDLLP- Rollover- Timeout- AdvNonF=
atalErr- CorrIntErr- HeaderOF-
>                CEMsk:  RxErr- BadTLP- BadDLLP- Rollover- Timeout- AdvNonF=
atalErr+ CorrIntErr- HeaderOF-
>                AERCap: First Error Pointer: 00, ECRCGenCap+ ECRCGenEn- EC=
RCChkCap+ ECRCChkEn-
>                        MultHdrRecCap- MultHdrRecEn- TLPPfxPres- HdrLogCap-
>                HeaderLog: 00000000 00000000 00000000 00000000
>        Capabilities: [140 v1] Virtual Channel
>                Caps:   LPEVC=3D0 RefClk=3D100ns PATEntryBits=3D1
>                Arb:    Fixed- WRR32- WRR64- WRR128-
>                Ctrl:   ArbSelect=3DFixed
>                Status: InProgress-
>                VC0:    Caps:   PATOffset=3D00 MaxTimeSlots=3D1 RejSnoopTr=
ans-
>                        Arb:    Fixed- WRR32- WRR64- WRR128- TWRR128- WRR2=
56-
>                        Ctrl:   Enable+ ID=3D0 ArbSelect=3DFixed TC/VC=3D01
>                        Status: NegoPending- InProgress-
>                VC1:    Caps:   PATOffset=3D00 MaxTimeSlots=3D1 RejSnoopTr=
ans-
>                        Arb:    Fixed- WRR32- WRR64- WRR128- TWRR128- WRR2=
56-
>                        Ctrl:   Enable- ID=3D1 ArbSelect=3DFixed TC/VC=3D00
>                        Status: NegoPending- InProgress-
>        Capabilities: [170 v1] Device Serial Number 12-34-56-10-12-30-00-86
>        Kernel driver in use: firewire_ohci
>        Kernel modules: firewire_ohci
>
>```
>
>My Phonic FireFly 808 Universal is detected successfully even after the
>reported steps.
>
>
>Thanks
>
>Takashi Sakamoto
>
>
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel

------27DP0YX004X9QTQCTFW4TLP01VNNJU
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head></head><body><div=20dir=3D"auto">So=20looking=20at=20your=20pre=
vious=20mail=20output=20Takashi-san<br><br>Capabilities:=20[4c]=20MSI:=20En=
able-<br><br>So=20seems=20like=20in=20your=20case=20quirk=3D0x10=20seems=20=
to=20be=20applied.=20That=20disables=20MSI=20capability.=20That=20was=20fou=
nd=20in=20other=20thread=20to=20be=20coherent=20solution=20to=20all=20menti=
oned=20problems=20me=20and=20other=20users=20had.=20Even=20hot-plug=20works=
=20correctly=20with=20that=20quirk.<br><br>Did=20you=20apply=20quirk=20your=
self=20manually=20in=20co=20fig=20and=20forgot.=20Or=20the=20kernel=20appli=
ed=20it=20by=20itself?=20Is=20it=20really=20applied=20in=20your=20case?<br>=
<br>Looking=20at=20the=20code=20in=20master=20the=20quirk=20suppose=20to=20=
be=20applied=20only=20to=20FW643=20hw=20rev6=20or=20pci=20id=206=20or=20som=
e=20sort.=20And=20I=20believe=20it=20is=20needed=20in=20general=20for=20tha=
t=20chip.=20(So=20ANY_PCI_ID=20as=20other=20quirks=20are=20set=20for=20othe=
r=20chipsets.)<br><br>Possibly=20needed=20for=20other=20LSI=20(Agere)=20chi=
ps=20as=20well.=20Not=20only=20FW643.<br><br>So=20for=20me=20its=20solved=
=20for=20now.<br><br>But=20just=20looking=20for=20proper=20solution=20upstr=
eam.</div><br><br><div=20class=3D"gmail_quote"><div=20dir=3D"auto">On=20Jun=
e=2020,=202025=201:12:49=20PM=20UTC,=20Takashi=20Sakamoto=20&lt;o-takashi@s=
akamocchi.jp&gt;=20wrote:</div><blockquote=20class=3D"gmail_quote"=20style=
=3D"margin:=200pt=200pt=200pt=200.8ex;=20border-left:=201px=20solid=20rgb(2=
04,=20204,=20204);=20padding-left:=201ex;">
<pre=20class=3D"k9mail"><div=20dir=3D"auto">Hi,<br><br>On=20Fri,=20Jun=2020=
,=202025=20at=2008:52:42AM=20+0930,=20Jonathan=20Woithe=20wrote:<br></div><=
blockquote=20class=3D"gmail_quote"=20style=3D"margin:=200pt=200pt=201ex=200=
.8ex;=20border-left:=201px=20solid=20#729fcf;=20padding-left:=201ex;"><div=
=20dir=3D"auto">Alternatively,=20are=20there=20any=20FW643=20users=20who=20=
have=20no=20problem=20with=20device<br>detection=20under=20a=206.12.x=20(or=
=20later)=20kernel?=20=20If=20so=20this=20would=20conclusively<br>rule=20ou=
t=20a=20kernel=20issue.<br></div></blockquote><div=20dir=3D"auto"><br>I=20c=
an=20not=20regenerate=20the=20issue=20with=20the=20kernel=20modules=20provi=
ded=20by=20the<br>stock=20kernel=20in=20Ubuntu=2025.04=20amd64=20(v6.14).=
=20The=20machine=20consists=20of<br><br>*=20ASUSTeK=20COMPUTER=20INC.=20TUF=
=20GAMING=20X570-PLUS<br>*=20AMD=20Ryzen=E2=84=A2=207=205700G=20with=20Rade=
on=E2=84=A2=20Graphics=20=C3=97=2016<br><br><br>```<br>$=20dpkg=20-S=20/lib=
/modules/6.14.0-15-generic/kernel/drivers/firewire/*<br>linux-modules-extra=
-6.14.0-15-generic:=20/lib/modules/6.14.0-15-generic/kernel/drivers/firewir=
e/firewire-core.ko.zst<br>linux-modules-extra-6.14.0-15-generic:=20/lib/mod=
ules/6.14.0-15-generic/kernel/drivers/firewire/firewire-net.ko.zst<br>linux=
-modules-extra-6.14.0-15-generic:=20/lib/modules/6.14.0-15-generic/kernel/d=
rivers/firewire/firewire-ohci.ko.zst<br>linux-modules-extra-6.14.0-15-gener=
ic:=20/lib/modules/6.14.0-15-generic/kernel/drivers/firewire/firewire-sbp2.=
ko.zst<br>linux-modules-extra-6.14.0-15-generic:=20/lib/modules/6.14.0-15-g=
eneric/kernel/drivers/firewire/nosy.ko.zst<br><br>$=20sudo=20lspci=20-vvnn<=
br>06:00.0=20FireWire=20(IEEE=201394)=20[0c00]:=20LSI=20Corporation=20FW643=
=20[TrueFire]=20PCIe=201394b=20Controller=20[11c1:5901]=20(rev=2006)=20(pro=
g-if=2010=20[OHCI])<br>=20=20=20=20=20=20=20=20Subsystem:=20LSI=20Corporati=
on=20FW643=20[TrueFire]=20PCIe=201394b=20Controller=20[11c1:5900]<br>=20=20=
=20=20=20=20=20=20Control:=20I/O-=20Mem+=20BusMaster+=20SpecCycle-=20MemWIN=
V-=20VGASnoop-=20ParErr-=20Stepping-=20SERR-=20FastB2B-=20DisINTx-<br>=20=
=20=20=20=20=20=20=20Status:=20Cap+=2066MHz-=20UDF-=20FastB2B-=20ParErr-=20=
DEVSEL=3Dfast=20&gt;TAbort-=20&lt;TAbort-=20&lt;MAbort-=20&gt;SERR-=20&lt;P=
ERR-=20INTx-<br>=20=20=20=20=20=20=20=20Latency:=200,=20Cache=20Line=20Size=
:=2064=20bytes<br>=20=20=20=20=20=20=20=20Interrupt:=20pin=20A=20routed=20t=
o=20IRQ=2040<br>=20=20=20=20=20=20=20=20IOMMU=20group:=2020<br>=20=20=20=20=
=20=20=20=20Region=200:=20Memory=20at=20fc600000=20(64-bit,=20non-prefetcha=
ble)=20[size=3D4K]<br>=20=20=20=20=20=20=20=20Capabilities:=20[44]=20Power=
=20Management=20version=203<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20Flags:=20PMEClk-=20DSI-=20D1+=20D2+=20AuxCurrent=3D375mA=20PME(D0+,D1=
+,D2+,D3hot+,D3cold+)<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20St=
atus:=20D0=20NoSoftRst-=20PME-Enable-=20DSel=3D0=20DScale=3D0=20PME+<br>=20=
=20=20=20=20=20=20=20Capabilities:=20[4c]=20MSI:=20Enable-=20Count=3D1/1=20=
Maskable-=2064bit+<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Addre=
ss:=200000000000000000=20=20Data:=200000<br>=20=20=20=20=20=20=20=20Capabil=
ities:=20[60]=20Express=20(v1)=20Endpoint,=20IntMsgNum=200<br>=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20DevCap:=20MaxPayload=20256=20bytes,=20P=
hantFunc=200,=20Latency=20L0s=20&lt;4us,=20L1=20&lt;64us<br>=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20ExtTag-=20AttnBtn-=
=20AttnInd-=20PwrInd-=20RBE+=20FLReset-=20SlotPowerLimit=200W=20TEE-IO-<br>=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20DevCtl:=20CorrErr+=20NonFat=
alErr+=20FatalErr+=20UnsupReq+<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20RlxdOrd+=20ExtTag-=20PhantFunc-=20AuxPwr-=
=20NoSnoop-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20MaxPayload=20128=20bytes,=20MaxReadReq=20512=20bytes<br>=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20DevSta:=20CorrErr-=20NonFatalErr-=
=20FatalErr-=20UnsupReq-=20AuxPwr+=20TransPend-<br>=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20LnkCap:=20Port=20#0,=20Speed=202.5GT/s,=20Width=20x=
1,=20ASPM=20L0s=20L1,=20Exit=20Latency=20L0s=20&lt;512ns,=20L1=20&lt;64us<b=
r>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20C=
lockPM+=20Surprise-=20LLActRep-=20BwNot-=20ASPMOptComp-<br>=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20LnkCtl:=20ASPM=20Disabled;=20RCB=2064=20by=
tes,=20LnkDisable-=20CommClk+<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20ExtSynch-=20ClockPM-=20AutWidDis-=20BWInt-=20=
AutBWInt-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20LnkSta:=20Spee=
d=202.5GT/s,=20Width=20x1<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20TrErr-=20Train-=20SlotClk+=20DLActive-=20BWMgmt-=
=20ABWMgmt-<br>=20=20=20=20=20=20=20=20Capabilities:=20[100=20v1]=20Advance=
d=20Error=20Reporting<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20UE=
Sta:=20=20DLP-=20SDES-=20TLP-=20FCP-=20CmpltTO-=20CmpltAbrt-=20UnxCmplt-=20=
RxOF-=20MalfTLP-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20ECRC-=20UnsupReq-=20ACSViol-=20UncorrIntErr-=20BlockedTLP=
-=20AtomicOpBlocked-=20TLPBlockedErr-<br>=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20PoisonTLPBlocked-=20DMWrReqBlocked-=
=20IDECheck-=20MisIDETLP-=20PCRC_CHECK-=20TLPXlatBlocked-<br>=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20UEMsk:=20=20DLP-=20SDES-=20TLP-=20FCP-=
=20CmpltTO-=20CmpltAbrt-=20UnxCmplt-=20RxOF-=20MalfTLP-<br>=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20ECRC-=20UnsupReq-=
=20ACSViol-=20UncorrIntErr-=20BlockedTLP-=20AtomicOpBlocked-=20TLPBlockedEr=
r-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20PoisonTLPBlocked-=20DMWrReqBlocked-=20IDECheck-=20MisIDETLP-=20PCRC_CHEC=
K-=20TLPXlatBlocked-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20UES=
vrt:=20DLP+=20SDES+=20TLP-=20FCP+=20CmpltTO-=20CmpltAbrt-=20UnxCmplt-=20RxO=
F+=20MalfTLP+<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20ECRC-=20UnsupReq-=20ACSViol-=20UncorrIntErr-=20BlockedTLP-=
=20AtomicOpBlocked-=20TLPBlockedErr-<br>=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20PoisonTLPBlocked-=20DMWrReqBlocked-=
=20IDECheck-=20MisIDETLP-=20PCRC_CHECK-=20TLPXlatBlocked-<br>=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20CESta:=20=20RxErr-=20BadTLP-=20BadDLLP-=
=20Rollover-=20Timeout-=20AdvNonFatalErr-=20CorrIntErr-=20HeaderOF-<br>=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20CEMsk:=20=20RxErr-=20BadTLP-=
=20BadDLLP-=20Rollover-=20Timeout-=20AdvNonFatalErr+=20CorrIntErr-=20Header=
OF-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20AERCap:=20First=20Er=
ror=20Pointer:=2000,=20ECRCGenCap+=20ECRCGenEn-=20ECRCChkCap+=20ECRCChkEn-<=
br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
MultHdrRecCap-=20MultHdrRecEn-=20TLPPfxPres-=20HdrLogCap-<br>=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20HeaderLog:=2000000000=2000000000=200000=
0000=2000000000<br>=20=20=20=20=20=20=20=20Capabilities:=20[140=20v1]=20Vir=
tual=20Channel<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Caps:=20=
=20=20LPEVC=3D0=20RefClk=3D100ns=20PATEntryBits=3D1<br>=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20Arb:=20=20=20=20Fixed-=20WRR32-=20WRR64-=20WR=
R128-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Ctrl:=20=20=20ArbS=
elect=3DFixed<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Status:=20=
InProgress-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20VC0:=20=20=
=20=20Caps:=20=20=20PATOffset=3D00=20MaxTimeSlots=3D1=20RejSnoopTrans-<br>=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Arb=
:=20=20=20=20Fixed-=20WRR32-=20WRR64-=20WRR128-=20TWRR128-=20WRR256-<br>=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Ctrl:=
=20=20=20Enable+=20ID=3D0=20ArbSelect=3DFixed=20TC/VC=3D01<br>=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Status:=20NegoP=
ending-=20InProgress-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20VC=
1:=20=20=20=20Caps:=20=20=20PATOffset=3D00=20MaxTimeSlots=3D1=20RejSnoopTra=
ns-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20Arb:=20=20=20=20Fixed-=20WRR32-=20WRR64-=20WRR128-=20TWRR128-=20WRR25=
6-<br>=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20Ctrl:=20=20=20Enable-=20ID=3D1=20ArbSelect=3DFixed=20TC/VC=3D00<br>=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20Status=
:=20NegoPending-=20InProgress-<br>=20=20=20=20=20=20=20=20Capabilities:=20[=
170=20v1]=20Device=20Serial=20Number=2012-34-56-10-12-30-00-86<br>=20=20=20=
=20=20=20=20=20Kernel=20driver=20in=20use:=20firewire_ohci<br>=20=20=20=20=
=20=20=20=20Kernel=20modules:=20firewire_ohci<br><br>```<br><br>My=20Phonic=
=20FireFly=20808=20Universal=20is=20detected=20successfully=20even=20after=
=20the<br>reported=20steps.<br><br><br>Thanks<br><br>Takashi=20Sakamoto<hr>=
mailing=20list=20linux1394-devel@lists.sourceforge.net<br><a=20href=3D"http=
s://lists.sourceforge.net/lists/listinfo/linux1394-devel">https://lists.sou=
rceforge.net/lists/listinfo/linux1394-devel</a><br></div></pre></blockquote=
></div></body></html>
------27DP0YX004X9QTQCTFW4TLP01VNNJU--



