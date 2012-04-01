Date: Mon, 2 Apr 2012 01:10:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [Bug 36622] fw-ohci: Pinnacle MovieBoard unsupported
Message-ID: <20120402011049.6cf107dd@stein>
In-Reply-To: <4E1A95E0.2070402@ladisch.de>
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info> <20110612210111.3e979131@stein>
	<4DF528CF.50407@bourrigaud.info> <20110709235410.08004e5d@stein>
	<4E1A161D.1050304@ladisch.de> <20110711010202.32011719@stein>
	<4E1A95E0.2070402@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sourceforge.net, bugzilla-daemon@bugzilla.kernel.org

On Jul 11 2011 Clemens Ladisch wrote in thread "kernel Panic with 1394 ohci=
 driver":
> Stefan Richter wrote:
> > On Jul 10 Clemens Ladisch wrote:
> > > Stefan Richter wrote:
> > > > firewire_ohci: Register access failure - please notify linux1394-de=
vel@lists.sf.net
> > > > firewire_ohci: DMA context ... has stopped, error code: ack_tardy
> > >=20
> > > That controller's datasheet says that ack_tardy is an extension that
> > > indicates that "a packet was received while the sytem power was off".
> >=20
> > But why would that happen 47 seconds after bring-up while nothing is
> > attached?
>=20
> Good question.  It looks as if the device (thinks that it) loses its
> power for some unknown reason.

Maybe the cycle64Seconds interrupt with subsequent cycleTimer access
triggered it.  On the other hand, it went through several cycle64Seconds
events in a session yesterday without acting up.

> > Do you have a link to the datasheet?
>=20
> Only that "provisional" one.
>=20
> > > Apparently, PME is enabled by default.  Stefan, Joel, Bj=C3=B8rn, ple=
ase show
> > > the output of "lspci -vv" for this device.
> >=20
> >         Capabilities: [44] Power Management version 2
> >                 Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA PME(D0-,D1=
+,D2+,D3hot+,D3cold-)
> >                 Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 P=
ME-
>=20
> So much for that theory ...
>=20
> But the datasheet says the MB86613 has PM version 1 and doesn't have D1,
> so it looks as if Pinnacle has implemented its own PM stuff.

Going back to this once more:  Is it of any significance that the Pinnacle
device is showing D0- and PME- while for example a TI device has got D0+
and PME+?

09:00.0 FireWire (IEEE 1394) [0c00]: Texas Instruments XIO2213A/B/XIO2221 I=
EEE-1394b OHCI Controller [Cheetah Express] [104c:823f] (rev 01) (prog-if 1=
0 [OHCI])
        Subsystem: Device [3412:7856]
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr-=
 Stepping- SERR+ FastB2B- DisINTx-
        Status: Cap+ 66MHz+ UDF- FastB2B- ParErr- DEVSEL=3Dmedium >TAbort- =
<TAbort- <MAbort- >SERR- <PERR- INTx-
        Latency: 64 (500ns min, 1000ns max), Cache Line Size: 64 bytes
        Interrupt: pin A routed to IRQ 16
        Region 0: Memory at fb4ff800 (32-bit, non-prefetchable) [size=3D2K]
        Region 1: Memory at fb4f8000 (32-bit, non-prefetchable) [size=3D16K]
        Capabilities: [44] Power Management version 3
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA PME(D0+,D1+,D2=
+,D3hot+,D3cold-)
                Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME+
        Kernel driver in use: firewire_ohci
        Kernel modules: firewire-ohci

0c:07.0 Multimedia controller [0480]: Pinnacle Systems Inc. AV/DV Studio Ca=
pture Card [11bd:bede]
        Subsystem: Pinnacle Systems Inc. Device [11bd:0023]
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr-=
 Stepping- SERR+ FastB2B- DisINTx-
        Status: Cap+ 66MHz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort- =
<TAbort+ <MAbort+ >SERR- <PERR- INTx-
        Latency: 64 (2000ns min, 4000ns max), Cache Line Size: 64 bytes
        Interrupt: pin A routed to IRQ 10
        Region 0: Memory at fb7ff000 (32-bit, non-prefetchable) [size=3D4K]
        Capabilities: [40] Power Management version 2
                Flags: PMEClk- DSI+ D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2=
-,D3hot-,D3cold-)
                Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME-

0c:07.1 FireWire (IEEE 1394) [0c00]: Pinnacle Systems Inc. Device [11bd:001=
5] (prog-if 10 [OHCI])
        Subsystem: Pinnacle Systems Inc. Device [11bd:0023]
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
 Stepping- SERR+ FastB2B- DisINTx-
        Status: Cap+ 66MHz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort- =
<TAbort- <MAbort- >SERR- <PERR- INTx-
        Latency: 64 (8000ns min, 20000ns max), Cache Line Size: 64 bytes
        Interrupt: pin A routed to IRQ 10
        Region 0: Memory at fb7fe800 (32-bit, non-prefetchable) [size=3D2K]
        Capabilities: [44] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA PME(D0-,D1+,D2=
+,D3hot+,D3cold-)
                Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME-
        Kernel modules: firewire-ohci

Anyway; with patch "firewire: ohci: handle register access failure in SClk
domain" (http://marc.info/?l=3Dlinux1394-devel&m=3D133332120525432) in plac=
e,
I tried what happens if firewire-ohci's current MovieBoard blocker in
pci_probe() is removed.  Alas the controller still does not work:  In a
first test session, I never got the initial bus reset interrupt.  The only
interrupt was the regular cycle64Seconds event:

Apr  1 17:35:41 stein kernel: pci 0000:0c:07.1: [11bd:0015] type 0 class 0x=
000c00
Apr  1 17:35:41 stein kernel: pci 0000:0c:07.1: reg 10: [mem 0xfb7fe800-0xf=
b7fefff]
Apr  1 17:35:41 stein kernel: pci 0000:0c:07.1: supports D1 D2
Apr  1 17:35:41 stein kernel: pci 0000:0c:07.1: PME# supported from D1 D2 D=
3hot
# modprobe firewire-ohci debug=3D15
Apr  1 17:41:57 stein kernel: firewire_ohci 0000:0c:07.1: added OHCI v1.10 =
device as card 5, 4 IR + 4 IT contexts, quirks 0x0
Apr  1 17:42:56 stein kernel: firewire_ohci 0000:0c:07.1: IRQ 00200000 cycl=
e64Seconds
Apr  1 17:44:00 stein kernel: firewire_ohci 0000:0c:07.1: IRQ 00200000 cycl=
e64Seconds
Apr  1 17:45:04 stein kernel: firewire_ohci 0000:0c:07.1: IRQ 00200000 cycl=
e64Seconds
Apr  1 17:46:08 stein kernel: firewire_ohci 0000:0c:07.1: IRQ 00200000 cycl=
e64Seconds

There never was a "firewire_core 0000:0c:07.1: created device fw0...".
But when another PC was plugged in, the system immediately hung in an IRQ
storm with unrecoverableError events and persistent failure to access the
SClk dependent registers:

Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: IRQ ffb75a7b selfID AR_re=
q AR_resp AT_req AT_resp IT cycleTooLong cycle64Seconds cycleInconsistent u=
nrecoverableError busReset ?
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: isochronous cycle too long
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot write=
 register 0x0e0
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: isochronous cycle inconsi=
stent
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ATReq has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ATRsp has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ARReq has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ARRsp has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT0 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT1 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT2 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT3 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x400
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x420
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x440
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x460
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
cycle timer
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: IRQ ffb75a7b selfID AR_re=
q AR_resp AT_req AT_resp IT cycleTooLong cycle64Seconds cycleInconsistent u=
nrecoverableError busReset ?
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: isochronous cycle too long
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot write=
 register 0x0e0
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: isochronous cycle inconsi=
stent
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ATReq has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ATRsp has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ARReq has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context ARRsp has sto=
pped, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT0 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT1 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT2 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: DMA context IT3 has stopp=
ed, error code: ack_tardy
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x400
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x420
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x440
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
register 0x460
Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read =
cycle timer
[...IRQ ffb75a7b ad infinitum...]

Strangely, another modprobe attempt after reboot resulted in instant panic
even before anything was plugged in:

# modprobe firewire-ohci debug=3D2
BUG: unable to handle kernel NULL pointer dereference at	     (null)
IP: [<	    (null)>]	       (null)
PGD 1febab067 PUD 208d7b067 PMD 0=20
Oops: 0010 [#1] PREEMPT SMP=20
CPU 3=20
Modules linked in: firewire_ohci firewire_core crc_itu_t netconsole cpufreq=
_ondemand powernow_k8 freq_table mperf hwmon_vid nfsd lockd sunrpc ext4 jbd=
2 crc16 sr_mod cdrom yenta_socket pcmcia_core pcmcia_rsrc snd_hda_codec_rea=
ltek k10temp pata_atiixp sg snd_hda_intel snd_hda_codec snd_pcm snd_timer s=
nd snd_page_alloc processor r8169 mii

Pid: 0, comm: swapper/3 Not tainted 3.3.0 #14 System manufacturer System Pr=
oduct Name/M3A78-EM
RIP: 0010:[<0000000000000000>] [<	    (null)>]	       (null)
RSP: 0018:ffff88021fd83ec8  EFLAGS: 00010286
RAX: ffff88020c069078 RBX: ffff88020c069080 RCX: 0000000000000007
RDX: 00000000ffffffff RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffff88020c069140 R08: 0000000000000004 R09: ffff88021fd83994
R10: 000000000001260a R11: ffff880216f83000 R12: 0000000000000102
R13: 0000000000000001 R14: 0000000000000006 R15: 000000000000000a
FS:  00007fc6a18fb700(0000) GS:ffff88021fd80000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
CR2: 0000000000000000 CR3: 000000020c1b0000 CR4: 00000000000006e0
DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Process swapper/3 (pid: 0, threadinfo ffff880216ce4000, task ffff880216cd8b=
80)
Stack:
 ffffffff81028eb9 0000000000000010 ffffffff8146a0b0 ffff880216ce5fd8
 ffffffff810293d2 0000000000000006 0000000310ad858c ffff88020c3df380
 0000000000000046 ffff88021fd83f48 0000000000000015 ffff880216ce5e68
Call Trace:
 <IRQ>=20
 [<ffffffff81028eb9>] ? tasklet_action+0x67/0xa7
 [<ffffffff810293d2>] ? __do_softirq+0x7f/0x106
 [<ffffffff8130914c>] ? call_softirq+0x1c/0x30
 [<ffffffff8100360e>] ? do_softirq+0x31/0x67
 [<ffffffff81029686>] ? irq_exit+0x44/0xae
 [<ffffffff8100334f>] ? do_IRQ+0x94/0xad
 [<ffffffff813078ab>] ? common_interrupt+0x6b/0x6b
 <EOI>=20
 [<ffffffff81008bc0>] ? default_idle+0x20/0x34
 [<ffffffff81008c9a>] ? amd_e400_idle+0xc6/0xe2
 [<ffffffff810008f4>] ? cpu_idle+0x62/0x86
Code:  Bad RIP value.
RIP  [<	    (null)>]	       (null)
 RSP <ffff88021fd83ec8>
 CR2: 0000000000000000
---[ end trace d142c84a2d6c74b5 ]---
Kernel panic - not syncing: Fatal exception in interrupt
panic occurred, switching back to text console

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-- ----=3D
http://arcgraph.de/sr/



