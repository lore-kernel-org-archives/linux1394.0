From: matwey.kornilov@gmail.com
Subject: LSI FW643 isochronous hang
Date: Tue, 20 Sep 2016 11:59:13 +0300
Message-Id: <1474361953-2822-1-git-send-email-matwey.kornilov@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net
Cc: matwey.kornilov@gmail.com

Hello,

I am running Prosilica GE650 firewire IIDC camera (at S400) with Lex M643A LSI FW643 based MiniPCIe firewire host controller (http://www.lex.com.tw/cn/products/M643A.html):

03:00.0 0c00: 11c1:5901 (rev 08) (prog-if 10 [OHCI])
        Subsystem: 11c1:3315
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx+
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
        Latency: 0, Cache Line Size: 64 bytes
        Interrupt: pin A routed to IRQ 88
        Region 0: Memory at d0400000 (64-bit, non-prefetchable) [size=4K]
        Capabilities: [44] Power Management version 3
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=375mA PME(D0+,D1+,D2+,D3hot+,D3cold-)
                Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME+
        Capabilities: [4c] MSI: Enable+ Count=1/1 Maskable- 64bit+
                Address: 00000000fee0c00c  Data: 41b1
        Capabilities: [60] Express (v1) Endpoint, MSI 00
                DevCap: MaxPayload 256 bytes, PhantFunc 0, Latency L0s <4us, L1 <64us
                        ExtTag- AttnBtn- AttnInd- PwrInd- RBE+ FLReset-
                DevCtl: Report errors: Correctable- Non-Fatal- Fatal- Unsupported-
                        RlxdOrd+ ExtTag- PhantFunc- AuxPwr- NoSnoop-
                        MaxPayload 128 bytes, MaxReadReq 2048 bytes
                DevSta: CorrErr- UncorrErr- FatalErr- UnsuppReq- AuxPwr- TransPend-
                LnkCap: Port #0, Speed 2.5GT/s, Width x1, ASPM L0s L1, Exit Latency L0s <512ns, L1 <64us
                        ClockPM+ Surprise- LLActRep- BwNot-
                LnkCtl: ASPM Disabled; RCB 64 bytes Disabled- CommClk+
                        ExtSynch- ClockPM+ AutWidDis- BWInt- AutBWInt-
                LnkSta: Speed 2.5GT/s, Width x1, TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-
        Capabilities: [100 v1] Advanced Error Reporting
                UESta:  DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt- RxOF- MalfTLP- ECRC- UnsupReq- ACSViol-
                UEMsk:  DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt- RxOF- MalfTLP- ECRC- UnsupReq- ACSViol-
                UESvrt: DLP+ SDES+ TLP- FCP+ CmpltTO- CmpltAbrt- UnxCmplt- RxOF+ MalfTLP+ ECRC- UnsupReq- ACSViol-
                CESta:  RxErr- BadTLP- BadDLLP- Rollover- Timeout- NonFatalErr-
                CEMsk:  RxErr- BadTLP- BadDLLP- Rollover- Timeout- NonFatalErr+
                AERCap: First Error Pointer: 00, GenCap+ CGenEn- ChkCap+ ChkEn-
        Capabilities: [140 v1] Virtual Channel
                Caps:   LPEVC=0 RefClk=100ns PATEntryBits=1
                Arb:    Fixed- WRR32- WRR64- WRR128-
                Ctrl:   ArbSelect=Fixed
                Status: InProgress-
                VC0:    Caps:   PATOffset=00 MaxTimeSlots=1 RejSnoopTrans-
                        Arb:    Fixed- WRR32- WRR64- WRR128- TWRR128- WRR256-
                        Ctrl:   Enable+ ID=0 ArbSelect=Fixed TC/VC=ff
                        Status: NegoPending- InProgress-
                VC1:    Caps:   PATOffset=00 MaxTimeSlots=1 RejSnoopTrans-
                        Arb:    Fixed- WRR32- WRR64- WRR128- TWRR128- WRR256-
                        Ctrl:   Enable- ID=0 ArbSelect=Fixed TC/VC=00
                        Status: NegoPending- InProgress-
        Capabilities: [170 v1] Device Serial Number 33-15-11-00-00-00-00-0d
        Kernel driver in use: firewire_ohci
        Kernel modules: firewire_ohci

I use linux kernel 4.1.27 and libdc1394 2.2.3

Sometimes the camera hangs on isochronous transmission as the following:

examples/grab_gray_image.c from libdc1394 hangs at

    err=dc1394_capture_dequeue(camera, DC1394_CAPTURE_POLICY_WAIT, &frame);

which in its turn hangs in dc1394_juju_capture_dequeue from dc1394/juju/capture.c at line

    err = poll(fds, 1, (policy == DC1394_CAPTURE_POLICY_POLL) ? 0 : -1);

I've found using /proc/interrupt, that no interrupts happen during this wait.
I've also found using /sys/kernel/debug/trace that there are no any calls of iso_callback() function from firewire/core-cdev.c

I've been using this particular Prosilica camera for a ten years with other VIA-based host controller~(unfortunately I had to migrate to new host hardware) and never seen similar behaviour. The issue I described happened twice during past half a year. At the first occurrence, dc1394_reset_bus helped. At the second occurrence, only hardware camera unplugging/plugging helped, problem persisted even with system reboot.
Also, if grab_gray_image application is killed and started again, then any NON-isochronous transmission still works fine.

It would be great if you could give me a piece of advice how could I debug and/or fix this issue.




