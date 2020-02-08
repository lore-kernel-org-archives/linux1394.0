MIME-Version: 1.0
From: Juerg Haefliger <juergh@gmail.com>
Date: Sat, 8 Feb 2020 12:49:10 +0100
Message-ID: <CADLDEKvqqr4bgAvAE3SC-qvYc2MSwuALKZvAyR4b8XHvQxDSjA@mail.gmail.com>
Subject: VIA VT6307 problems
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I've just purchased a firewire card based on the VIA VT6307L chip and
as soon as I plug in and turn on a DV camera I get repeated kernel
messages like [1].

$ sudo lspci -vvv -s 01:00
01:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306/7/8 [Fire
II(M)] IEEE 1394 OHCI Controller (rev 80) (prog-if 10 [OHCI])
    Subsystem: VIA Technologies, Inc. VT6306/7/8 [Fire II(M)] IEEE
1394 OHCI Controller
    Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping+ SERR+ FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 32 (8000ns max), Cache Line Size: 64 bytes
    Interrupt: pin A routed to IRQ 20
    Region 0: Memory at f7c00000 (32-bit, non-prefetchable) [size=2K]
    Region 1: I/O ports at e000 [size=128]
    Capabilities: [50] Power Management version 2
        Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA
PME(D0-,D1-,D2+,D3hot+,D3cold+)
        Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME-
    Kernel driver in use: firewire_ohci
    Kernel modules: firewire_ohci

$ uname -a
Linux <SNIP> 5.3.0-29-generic #31-Ubuntu SMP Fri Jan 17 17:27:26 UTC
2020 x86_64 x86_64 x86_64 GNU/Linux

Thanks
...Juerg

[1]
Feb  8 10:11:17  kernel: [  199.341690] firewire_core 0000:01:00.0:
phy config: new root=ffc1, gap_count=5
Feb  8 10:11:18  kernel: [  199.343353] firewire_core 0000:01:00.0:
phy config: new root=ffc1, gap_count=5
Feb  8 10:11:18  kernel: [  199.346380] firewire_core 0000:01:00.0:
phy config: new root=ffc1, gap_count=5
Feb  8 10:11:18  kernel: [  199.435397] irq_handler: 28 callbacks suppressed
Feb  8 10:11:18  kernel: [  199.435402] firewire_ohci 0000:01:00.0:
isochronous cycle too long
Feb  8 10:11:18  kernel: [  199.866219] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:18  kernel: [  199.930241] firewire_core 0000:01:00.0:
rediscovered device fw0
Feb  8 10:11:18  kernel: [  199.930250] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:18  kernel: [  199.930252] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:18  kernel: [  199.930254] firewire_core 0000:01:00.0:
phy config: new root=ffc1, gap_count=5
Feb  8 10:11:18  kernel: [  200.030461] firewire_core 0000:01:00.0:
phy config: new root=ffc1, gap_count=5
Feb  8 10:11:18  kernel: [  200.137015] firewire_ohci 0000:01:00.0:
isochronous cycle too long
Feb  8 10:11:19  kernel: [  200.570213] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  200.570218] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  200.570221] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  200.570223] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  200.570225] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  200.570227] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  200.606226] firewire_core 0000:01:00.0:
rediscovered device fw0
Feb  8 10:11:19  kernel: [  200.606233] firewire_core 0000:01:00.0:
phy config: new root=ffc1, gap_count=5
Feb  8 10:11:19  kernel: [  200.966925] firewire_ohci 0000:01:00.0:
isochronous cycle too long
Feb  8 10:11:19  kernel: [  201.242192] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.242198] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.242200] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.242202] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.274194] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.274199] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.274201] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.274203] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.306192] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.306197] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.306200] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.306202] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.306204] firewire_core 0000:01:00.0:
giving up on node ffc0: reading config rom failed: bus reset
Feb  8 10:11:19  kernel: [  201.306206] firewire_core 0000:01:00.0:
giving up on node ffc1: reading config rom failed: bus reset



