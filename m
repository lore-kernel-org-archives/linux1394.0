From: Hendrik Wendler <wendler@spatialknowledge.com>
Reply-To: wendler@spatialknowledge.com
Subject: Fwd: Re: ohci1394  1394a-2000 compliant card
MIME-Version: 1.0
Message-Id: <200301060500.38549.wendler@spatialknowledge.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 20:02:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


hi all,

1.
i am new to this subject. i had a short conversation with ben ( see below )
and i have some problems regarding my ohci1394 ( compliant card )

2.
i desperately NEED that interface. i could go and buy a pcmcia known working
card like 1394-to-go or so OR offer YOU developers the same: 86 euros ~=20
dollars to any organization you like ( amnesty international, greenpeace,=20
mandrake  ) or even yourself, if we can make it work. this way it is the sa=
me=20
to me and we solved the problem for a lot of people about to have it soon.

thanks a lot,

hendrik



____fwd from ben  ( my sys outputs below)=20
___________________________________________________________________________=
________________________



----------  Forwarded Message  ----------

Subject: Re: ohci1394
Date: Sun, 5 Jan 2003 18:57:03 -0500
From: Ben Collins <bcollins@debian.org>
To: Hendrik Wendler <wendler@spatialknowledge.com>

On Fri, Jan 03, 2003 at 12:13:07AM +0100, Hendrik Wendler wrote:
> hi ben,
>
> i am desperately trying to use the 1394 interface in my
>
> -  toshiba satellite 5100-503 notebook -

Holy shit. You have a 1394a-2000 compliant card. That's an awesome max
packet.

By my reaction I hope it's obvious that 1394a-2000 cards are not tested,

So, please email the linux1394-devel list to see if anyone has tested
these.

--
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

-------------------------------------------------------
___________________________________________________________________________=
________________________



[root@felix72 hendrik]# lspci -vvx
00:00.0 Host bridge: Intel Corp. 82845 845 (Brookdale) Chipset Host Bridge=
=20
(rev 04)
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dfast >TAbort-=20
<TAbort- <MAbort+ >SERR- <PERR-
        Latency: 0
        Region 0: Memory at e0000000 (32-bit, prefetchable) [size=3D256M]
        Capabilities: [e4] #09 [d104]
        Capabilities: [a0] AGP version 2.0
                Status: RQ=3D31 SBA+ 64bit- FW+ Rate=3Dx1,x2,x4
                Command: RQ=3D0 SBA- AGP+ 64bit- FW- Rate=3Dx4
00: 86 80 30 1a 06 00 90 20 04 00 00 06 00 00 00 00
10: 08 00 00 e0 00 00 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 e4 00 00 00 00 00 00 00 00 00 00 00

00:01.0 PCI bridge: Intel Corp. 82845 845 (Brookdale) Chipset AGP Bridge (r=
ev=20
04) (prog-if 00 [Normal decode])
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz+ UDF- FastB2B+ ParErr- DEVSEL=3Dfast >TAbort-=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 64
        Bus: primary=3D00, secondary=3D01, subordinate=3D01, sec-latency=3D=
64
        Memory behind bridge: fd000000-fdffffff
        Prefetchable memory behind bridge: d7f00000-dfffffff
        BridgeCtl: Parity- SERR- NoISA- VGA+ MAbort- >Reset- FastB2B-
00: 86 80 31 1a 07 00 a0 00 04 00 04 06 00 40 01 00
10: 00 00 00 00 00 00 00 00 00 01 01 40 f0 00 a0 22
20: 00 fd f0 fd f0 d7 f0 df 00 00 00 00 00 00 00 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00

00:1d.0 USB Controller: Intel Corp. 82801CA/CAM USB (Hub #1) (rev 02) (prog=
-if=20
00 [UHCI])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
        Interrupt: pin A routed to IRQ 11
        Region 4: I/O ports at efe0 [size=3D32]
00: 86 80 82 24 05 00 80 02 02 00 03 0c 00 00 80 00
10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
20: e1 ef 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 0b 01 00 00

00:1d.1 USB Controller: Intel Corp. 82801CA/CAM USB (Hub #2) (rev 02) (prog=
-if=20
00 [UHCI])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
        Interrupt: pin B routed to IRQ 7
        Region 4: I/O ports at ef80 [size=3D32]
00: 86 80 84 24 05 00 80 02 02 00 03 0c 00 00 00 00
10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
20: 81 ef 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 07 02 00 00

00:1d.2 USB Controller: Intel Corp. 82801CA/CAM USB (Hub #3) (rev 02) (prog=
-if=20
00 [UHCI])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
        Interrupt: pin C routed to IRQ 6
        Region 4: I/O ports at 1000 [size=3D32]
00: 86 80 87 24 05 00 80 02 02 00 03 0c 00 00 00 00
10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
20: 01 10 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 ff 03 00 00

00:1e.0 PCI bridge: Intel Corp. 82801BAM/CAM PCI Bridge (rev 42) (prog-if 0=
0=20
[Normal decode])
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dfast >TAbort-=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
        Bus: primary=3D00, secondary=3D02, subordinate=3D05, sec-latency=3D=
64
        I/O behind bridge: 0000d000-0000dfff
        Memory behind bridge: fce00000-fcefffff
        BridgeCtl: Parity- SERR- NoISA- VGA- MAbort- >Reset- FastB2B-
00: 86 80 48 24 07 00 80 00 42 00 04 06 00 00 01 00
10: 00 00 00 00 00 00 00 00 00 02 05 40 d0 d0 80 22
20: e0 fc e0 fc f0 ff 00 00 00 00 00 00 00 00 00 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

00:1f.0 ISA bridge: Intel Corp. 82801CAM ISA Bridge (LPC) (rev 02)
        Control: I/O+ Mem+ BusMaster+ SpecCycle+ MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
00: 86 80 8c 24 0f 00 80 02 02 00 01 06 00 00 80 00
10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

00:1f.1 IDE interface: Intel Corp. 82801CAM IDE U100 (rev 02) (prog-if 8a=20
[Master SecP PriP])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
        Interrupt: pin A routed to IRQ 6
        Region 0: I/O ports at cff8 [size=3D8]
        Region 1: I/O ports at cff4 [size=3D4]
        Region 2: I/O ports at cfe8 [size=3D8]
        Region 3: I/O ports at cfe4 [size=3D4]
        Region 4: I/O ports at cfa0 [size=3D16]
        Region 5: Memory at 20000000 (32-bit, non-prefetchable) [size=3D1K]
00: 86 80 8a 24 07 00 80 02 02 8a 01 01 00 00 00 00
10: f9 cf 00 00 f5 cf 00 00 e9 cf 00 00 e5 cf 00 00
20: a1 cf 00 00 00 00 00 20 00 00 00 00 79 11 01 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 06 01 00 00

00:1f.5 Multimedia audio controller: Intel Corp. 82801CA/CAM AC'97 Audio (r=
ev=20
02)
        Subsystem: Toshiba America Info Systems: Unknown device 0002
        Control: I/O+ Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0
        Interrupt: pin B routed to IRQ 10
        Region 0: I/O ports at 1400 [size=3D256]
        Region 1: I/O ports at 1040 [size=3D64]
00: 86 80 85 24 05 00 80 02 02 00 01 04 00 00 00 00
10: 01 14 00 00 41 10 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 02 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 ff 02 00 00

00:1f.6 Modem: Intel Corp. 82801CA/CAM AC'97 Modem (rev 02) (prog-if 00=20
[Generic])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Interrupt: pin B routed to IRQ 10
        Region 0: I/O ports at 1800 [disabled] [size=3D256]
        Region 1: I/O ports at 1080 [disabled] [size=3D128]
00: 86 80 86 24 00 00 80 02 02 00 03 07 00 00 00 00
10: 01 18 00 00 81 10 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 ff 02 00 00

01:00.0 VGA compatible controller: nVidia Corporation NV17 [GeForce4 440 Go=
]=20
(rev a3) (prog-if 00 [VGA])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz+ UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 248 (1250ns min, 250ns max)
        Interrupt: pin A routed to IRQ 5
        Region 0: Memory at fd000000 (32-bit, non-prefetchable) [size=3D16M]
        Region 1: Memory at d8000000 (32-bit, prefetchable) [size=3D128M]
        Region 2: Memory at d7f80000 (32-bit, prefetchable) [size=3D512K]
        Expansion ROM at <unassigned> [disabled] [size=3D128K]
        Capabilities: [60] Power Management version 2
                Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA=20
PME(D0-,D1-,D2-,D3hot-,D3cold-)
                Status: D0 PME-Enable- DSel=3D0 DScale=3D0 PME-
        Capabilities: [44] AGP version 2.0
                Status: RQ=3D31 SBA- 64bit- FW+ Rate=3Dx1,x2,x4
                Command: RQ=3D31 SBA- AGP+ 64bit- FW- Rate=3Dx4
00: de 10 74 01 07 00 b0 02 a3 00 00 03 00 f8 00 00
10: 00 00 00 fd 08 00 00 d8 08 00 f8 d7 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 60 00 00 00 00 00 00 00 05 01 05 01

02:07.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22 1394a-2000=20
Controller (prog-if 10 [OHCI])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Interrupt: pin A routed to IRQ 11
        Region 0: Memory at fce00000 (32-bit, non-prefetchable) [disabled]=
=20
[size=3D2K]
        Region 1: Memory at fce04000 (32-bit, non-prefetchable) [disabled]=
=20
[size=3D16K]
        Capabilities: [44] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D55mA=20
PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D3 PME-Enable- DSel=3D0 DScale=3D0 PME-
00: 4c 10 23 80 00 00 10 02 00 10 00 0c 08 40 00 00
10: 00 00 e0 fc 00 40 e0 fc 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 44 00 00 00 00 00 00 00 ff 01 02 04

02:08.0 Ethernet controller: Intel Corp. 82801CAM (ICH3) Chipset Ethernet=20
Controller (rev 42)
        Subsystem: Toshiba America Info Systems EtherExpress PRO/100 VE
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (2000ns min, 14000ns max), cache line size 08
        Interrupt: pin A routed to IRQ 4
        Region 0: Memory at fceff000 (32-bit, non-prefetchable) [size=3D4K]
        Region 1: I/O ports at df40 [size=3D64]
        Capabilities: [dc] Power Management version 2
                Flags: PMEClk- DSI+ D1+ D2+ AuxCurrent=3D0mA=20
PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D0 PME-Enable- DSel=3D0 DScale=3D2 PME-
00: 86 80 31 10 07 00 90 02 42 00 00 02 08 40 00 00
10: 00 f0 ef fc 41 df 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 dc 00 00 00 00 00 00 00 04 01 08 38

02:0a.0 CardBus bridge: Texas Instruments PCI1410 PC card Cardbus Controlle=
r=20
(rev 01)
        Subsystem: Lucent Technologies: Unknown device ab01
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 168, cache line size 20
        Interrupt: pin A routed to IRQ 10
        Region 0: Memory at fce01000 (32-bit, non-prefetchable) [size=3D4K]
        Bus: primary=3D02, secondary=3D03, subordinate=3D03, sec-latency=3D=
176
        I/O window 0: 0000d000-0000d0ff
        I/O window 1: 0000d400-0000d4ff
        BridgeCtl: Parity- SERR- ISA- VGA- MAbort- >Reset+ 16bInt- PostWrit=
e+
        16-bit legacy interface ports at 0001
00: 4c 10 50 ac 07 00 10 02 01 00 07 06 20 a8 02 00
10: 00 10 e0 fc a0 00 00 02 02 03 03 b0 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 00 d0 00 00
30: fc d0 00 00 00 d4 00 00 fc d4 00 00 ff 01 40 05
40: a3 12 01 ab 01 00 00 00 00 00 00 00 00 00 00 00
50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

02:0b.0 CardBus bridge: Toshiba America Info Systems ToPIC95 PCI to Cardbus=
=20
Bridge with ZV Support (rev 32)
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dslow >TAbort-=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 168
        Interrupt: pin A routed to IRQ 11
        Region 0: Memory at fce02000 (32-bit, non-prefetchable) [size=3D4K]
        Bus: primary=3D02, secondary=3D04, subordinate=3D04, sec-latency=3D0
        I/O window 0: 0000d800-0000d8ff
        I/O window 1: 0000dc00-0000dcff
        BridgeCtl: Parity- SERR- ISA- VGA- MAbort- >Reset- 16bInt+ PostWrit=
e+
        16-bit legacy interface ports at 0001
00: 79 11 17 06 07 00 90 04 32 00 07 06 00 a8 82 00
10: 00 20 e0 fc 80 00 80 04 02 04 04 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 00 d8 00 00
30: fc d8 00 00 00 dc 00 00 fc dc 00 00 ff 01 80 05
40: 79 11 01 00 01 00 00 00 00 00 00 00 00 00 00 00
50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

02:0b.1 CardBus bridge: Toshiba America Info Systems ToPIC95 PCI to Cardbus=
=20
Bridge with ZV Support (rev 32)
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dslow >TAbort-=20
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 168
        Interrupt: pin B routed to IRQ 10
        Region 0: Memory at fce03000 (32-bit, non-prefetchable) [size=3D4K]
        Bus: primary=3D02, secondary=3D05, subordinate=3D05, sec-latency=3D0
        I/O window 0: 00000000-00000003
        I/O window 1: 00000000-00000003
        BridgeCtl: Parity- SERR- ISA- VGA- MAbort- >Reset- 16bInt+ PostWrit=
e+
        16-bit legacy interface ports at 0001
00: 79 11 17 06 07 00 90 04 32 00 07 06 00 a8 82 00
10: 00 30 e0 fc 80 00 80 04 02 05 05 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
30: 00 00 00 00 00 00 00 00 00 00 00 00 ff 02 80 05
40: 79 11 01 00 01 00 00 00 00 00 00 00 00 00 00 00
50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

02:0c.0 System peripheral: Toshiba America Info Systems: Unknown device 080=
4=20
(rev 03)
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=3Dslow >TAbort-=20
<TAbort- <MAbort- >SERR- <PERR-
        Interrupt: pin B routed to IRQ 10
        Region 0: Memory at fce00800 (32-bit, non-prefetchable) [disabled]=
=20
[size=3D32]
        Capabilities: [80] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA=20
PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D3 PME-Enable- DSel=3D0 DScale=3D0 PME-
00: 79 11 04 08 00 00 90 04 03 00 80 08 00 00 00 00
10: 00 08 e0 fc 00 00 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 80 00 00 00 00 00 00 00 ff 02 00 00

02:0d.0 System peripheral: Toshiba America Info Systems: Unknown device 080=
5=20
(rev 03)
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr-=
=20
Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=3Dmedium >TAbort-=
=20
<TAbort- <MAbort- >SERR- <PERR-
        Interrupt: pin A routed to IRQ 11
        Region 0: Memory at fce00a00 (32-bit, non-prefetchable) [disabled]=
=20
[size=3D512]
        Capabilities: [80] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA=20
PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D3 PME-Enable- DSel=3D0 DScale=3D0 PME-
00: 79 11 05 08 00 00 10 02 03 00 80 08 00 00 00 00
10: 00 0a e0 fc 00 00 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 80 00 00 00 00 00 00 00 ff 01 00 00



___________________________________________________________________________=
_______________________________________

[root@felix72 hendrik]# uname -a
Linux felix72.medien.uni-weimar.de 2.4.19-17acpiHW #9 Sat Jan 4 16:36:59 CE=
T=20
2003 i686 unknown unknown GNU/Linux

( nothin but the acpi patches. ohci doesnt work with 2.4.19, 2.4.20q8, 2.5.=
45)

___________________________________________________________________________=
_________________________________________

[root@felix72 hendrik]# locate libraw
/etc/makedev.d/libraw1394
/usr/bin/testlibraw
/usr/lib/libraw1394.so.5
/usr/lib/libraw1394.a
/usr/lib/libraw1394.la
/usr/lib/libraw1394.so
/usr/lib/libraw1394.so.5.0.0
/usr/share/doc/libraw1394_5-0.9.0
/usr/share/doc/libraw1394_5-0.9.0/NEWS
/usr/share/doc/libraw1394_5-0.9.0/COPYING.LIB
/usr/share/doc/libraw1394_5-0.9.0/README
/usr/share/doc/libraw1394_5-0.9.0/AUTHORS
/usr/share/doc/libraw1394_5-0.9.0/INSTALL
/usr/share/doc/libraw1394_5-0.9.0/COPYING
/usr/share/man/man1/testlibraw.1.bz2
/usr/share/aclocal/libraw1394.m4
/usr/include/libraw1394
/usr/include/libraw1394/raw1394.h
/usr/include/libraw1394/csr.h

___________________________________________________________________________=
___________________________________________

[root@felix72 ieee1394]# svn up
C  ohci1394.c
U  ohci1394.h
Updated to revision 735.
[root@felix72 ieee1394]#

___________________________________________________________________________=
____________________________________________
[root@felix72 ieee1394]# cat /proc/bus/ieee1394/devices
[root@felix72 ieee1394]#

___________________________________________________________________________=
____________________________________________
Dec 19 18:40:42 felix72 kernel: ohci1394: $Rev$ Ben Collins=20
<bcollins@debian.org>
Dec 19 18:40:42 felix72 kernel: PCI: Enabling device 02:07.0 (0000 -> 0002)
Dec 19 18:40:42 felix72 kernel: PCI: Assigned IRQ 11 for device 02:07.0
Dec 19 18:40:42 felix72 kernel: PCI: Setting latency timer of device 02:07.=
0=20
to 64
Dec 19 18:40:42 felix72 kernel: ohci1394_0: No IR DMA context available
Dec 19 18:40:42 felix72 kernel: ohci1394_0: Runaway loop while stopping=20
context...
Dec 19 18:40:42 felix72 kernel: ohci1394: Failed to allocate IR context
Dec 19 18:40:42 felix72 kernel: ohci1394_0: Runaway loop while stopping=20
context...
Dec 19 18:40:42 felix72 last message repeated 3 times
___________________________________________________________________________=
______________________________________________



thats it. thanks forr everything

hendrik















