Date: Fri, 20 Jun 2025 13:32:26 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: Re: Possible regression with the FW643 chipset
In-Reply-To: <20250620131249.GA5617@workstation.local>
References: <aFSbwoRkxkISumSk@marvin.atrad.com.au>
 <20250620131249.GA5617@workstation.local>
Message-ID: <E740AC57-6DAE-4659-84DB-598355A97C49@paranoici.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary=----SWEQCUBIFX7BB79RDOW0X50YAQ8HRC
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Takashi Sakamoto <o-takashi@sakamocchi.jp>, Jonathan Woithe <jwoithe@just42.net>

------SWEQCUBIFX7BB79RDOW0X50YAQ8HRC
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Takashi,

Bit its not pci firewire controller itself not getting detected but root /d=
ev/fw0 sometimes wont appear and thus connected devices /dev/fw1 /dev/fw2 b=
ecause of that.

Please if you could check dmesg log few times if GUID for device is there i=
n dmesg. Cold boot and soft boot might be a difference here.

Good that you have this chipset around. Hope you can reproduce it.

Cheers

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

------SWEQCUBIFX7BB79RDOW0X50YAQ8HRC
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head></head><body><div dir=3D"auto">Hi Takashi,<br><br>Bit its not p=
ci firewire controller itself not getting detected but root /dev/fw0 someti=
mes wont appear and thus connected devices /dev/fw1 /dev/fw2 because of tha=
t.<br><br>Please if you could check dmesg log few times if GUID for device =
is there in dmesg. Cold boot and soft boot might be a difference here.<br><=
br>Good that you have this chipset around. Hope you can reproduce it.<br><b=
r>Cheers</div><br><br><div class=3D"gmail_quote"><div dir=3D"auto">On June =
20, 2025 1:12:49 PM UTC, Takashi Sakamoto &lt;o-takashi@sakamocchi.jp&gt; wrot=
e:</div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8e=
x; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<pre class=3D"k9mail"><div dir=3D"auto">Hi,<br><br>On Fri, Jun 20, 2025 at =
08:52:42AM +0930, Jonathan Woithe wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin: 0pt 0pt 1ex 0.8ex; border-left: 1px solid #729fcf=
; padding-left: 1ex;"><div dir=3D"auto">Alternatively, are there any FW643 =
users who have no problem with device<br>detection under a 6.12.x (or later=
) kernel?  If so this would conclusively<br>rule out a kernel issue.<br></d=
iv></blockquote><div dir=3D"auto"><br>I can not regenerate the issue with t=
he kernel modules provided by the<br>stock kernel in Ubuntu 25.04 amd64 (v6=
.14). The machine consists of<br><br>* ASUSTeK COMPUTER INC. TUF GAMING X57=
0-PLUS<br>* AMD Ryzen=E2=84=A2 7 5700G with Radeon=E2=84=A2 Graphics =C3=97=
 16<br><br><br>```<br>$ dpkg -S /lib/modules/6.14.0-15-generic/kernel/drive=
rs/firewire/*<br>linux-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0=
-15-generic/kernel/drivers/firewire/firewire-core.ko.zst<br>linux-modules-e=
xtra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kernel/drivers/firew=
ire/firewire-net.ko.zst<br>linux-modules-extra-6.14.0-15-generic: /lib/modu=
les/6.14.0-15-generic/kernel/drivers/firewire/firewire-ohci.ko.zst<br>linux=
-modules-extra-6.14.0-15-generic: /lib/modules/6.14.0-15-generic/kernel/dri=
vers/firewire/firewire-sbp2.ko.zst<br>linux-modules-extra-6.14.0-15-generic=
: /lib/modules/6.14.0-15-generic/kernel/drivers/firewire/nosy.ko.zst<br><br=
>$ sudo lspci -vvnn<br>06:00.0 FireWire (IEEE 1394) [0c00]: LSI Corporation=
 FW643 [TrueFire] PCIe 1394b Controller [11c1:5901] (rev 06) (prog-if 10 [O=
HCI])<br>        Subsystem: LSI Corporation FW643 [TrueFire] PCIe 1394b Con=
troller [11c1:5900]<br>        Control: I/O- Mem+ BusMaster+ SpecCycle- Mem=
WINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-<br>        Status=
: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast &gt;TAbort- &lt;TAbort- &=
lt;MAbort- &gt;SERR- &lt;PERR- INTx-<br>        Latency: 0, Cache Line Size=
: 64 bytes<br>        Interrupt: pin A routed to IRQ 40<br>        IOMMU gr=
oup: 20<br>        Region 0: Memory at fc600000 (64-bit, non-prefetchable) =
[size=3D4K]<br>        Capabilities: [44] Power Management version 3<br>   =
             Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D375mA PME(D0+,D1+,D2+=
,D3hot+,D3cold+)<br>                Status: D0 NoSoftRst- PME-Enable- DSel=
=3D0 DScale=3D0 PME+<br>        Capabilities: [4c] MSI: Enable- Count=3D1/1=
 Maskable- 64bit+<br>                Address: 0000000000000000  Data: 0000<=
br>        Capabilities: [60] Express (v1) Endpoint, IntMsgNum 0<br>       =
         DevCap: MaxPayload 256 bytes, PhantFunc 0, Latency L0s &lt;4us, L1=
 &lt;64us<br>                        ExtTag- AttnBtn- AttnInd- PwrInd- RBE+=
 FLReset- SlotPowerLimit 0W TEE-IO-<br>                DevCtl: CorrErr+ Non=
FatalErr+ FatalErr+ UnsupReq+<br>                        RlxdOrd+ ExtTag- P=
hantFunc- AuxPwr- NoSnoop-<br>                        MaxPayload 128 bytes,=
 MaxReadReq 512 bytes<br>                DevSta: CorrErr- NonFatalErr- Fata=
lErr- UnsupReq- AuxPwr+ TransPend-<br>                LnkCap: Port #0, Spee=
d 2.5GT/s, Width x1, ASPM L0s L1, Exit Latency L0s &lt;512ns, L1 &lt;64us<b=
r>                        ClockPM+ Surprise- LLActRep- BwNot- ASPMOptComp-<=
br>                LnkCtl: ASPM Disabled; RCB 64 bytes, LnkDisable- CommClk=
+<br>                        ExtSynch- ClockPM- AutWidDis- BWInt- AutBWInt-=
<br>                LnkSta: Speed 2.5GT/s, Width x1<br>                    =
    TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-<br>        Capabiliti=
es: [100 v1] Advanced Error Reporting<br>                UESta:  DLP- SDES-=
 TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt- RxOF- MalfTLP-<br>                =
        ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP- AtomicOpBlocked-=
 TLPBlockedErr-<br>                        PoisonTLPBlocked- DMWrReqBlocked=
- IDECheck- MisIDETLP- PCRC_CHECK- TLPXlatBlocked-<br>                UEMsk=
:  DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt- RxOF- MalfTLP-<br>   =
                     ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP- Ato=
micOpBlocked- TLPBlockedErr-<br>                        PoisonTLPBlocked- D=
MWrReqBlocked- IDECheck- MisIDETLP- PCRC_CHECK- TLPXlatBlocked-<br>        =
        UESvrt: DLP+ SDES+ TLP- FCP+ CmpltTO- CmpltAbrt- UnxCmplt- RxOF+ Ma=
lfTLP+<br>                        ECRC- UnsupReq- ACSViol- UncorrIntErr- Bl=
ockedTLP- AtomicOpBlocked- TLPBlockedErr-<br>                        Poison=
TLPBlocked- DMWrReqBlocked- IDECheck- MisIDETLP- PCRC_CHECK- TLPXlatBlocked=
-<br>                CESta:  RxErr- BadTLP- BadDLLP- Rollover- Timeout- Adv=
NonFatalErr- CorrIntErr- HeaderOF-<br>                CEMsk:  RxErr- BadTLP=
- BadDLLP- Rollover- Timeout- AdvNonFatalErr+ CorrIntErr- HeaderOF-<br>    =
            AERCap: First Error Pointer: 00, ECRCGenCap+ ECRCGenEn- ECRCChk=
Cap+ ECRCChkEn-<br>                        MultHdrRecCap- MultHdrRecEn- TLP=
PfxPres- HdrLogCap-<br>                HeaderLog: 00000000 00000000 0000000=
0 00000000<br>        Capabilities: [140 v1] Virtual Channel<br>           =
     Caps:   LPEVC=3D0 RefClk=3D100ns PATEntryBits=3D1<br>                A=
rb:    Fixed- WRR32- WRR64- WRR128-<br>                Ctrl:   ArbSelect=3D=
Fixed<br>                Status: InProgress-<br>                VC0:    Cap=
s:   PATOffset=3D00 MaxTimeSlots=3D1 RejSnoopTrans-<br>                    =
    Arb:    Fixed- WRR32- WRR64- WRR128- TWRR128- WRR256-<br>              =
          Ctrl:   Enable+ ID=3D0 ArbSelect=3DFixed TC/VC=3D01<br>          =
              Status: NegoPending- InProgress-<br>                VC1:    C=
aps:   PATOffset=3D00 MaxTimeSlots=3D1 RejSnoopTrans-<br>                  =
      Arb:    Fixed- WRR32- WRR64- WRR128- TWRR128- WRR256-<br>            =
            Ctrl:   Enable- ID=3D1 ArbSelect=3DFixed TC/VC=3D00<br>        =
                Status: NegoPending- InProgress-<br>        Capabilities: [=
170 v1] Device Serial Number 12-34-56-10-12-30-00-86<br>        Kernel driv=
er in use: firewire_ohci<br>        Kernel modules: firewire_ohci<br><br>``=
`<br><br>My Phonic FireFly 808 Universal is detected successfully even afte=
r the<br>reported steps.<br><br><br>Thanks<br><br>Takashi Sakamoto<hr>maili=
ng list linux1394-devel@lists.sourceforge.net<br><a href=3D"https://lists.s=
ourceforge.net/lists/listinfo/linux1394-devel">https://lists.sourceforge.ne=
t/lists/listinfo/linux1394-devel</a><br></div></pre></blockquote></div></bo=
dy></html>=

------SWEQCUBIFX7BB79RDOW0X50YAQ8HRC--



