Subject: non recognised ohci card
From: Justin Cormack <justin@street-vision.com>
Message-Id: <1052408379.1494.3.camel@lotte>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  8 08:40:20 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 1394 <linux1394-devel@lists.sourceforge.net>

I just put a generic adaptec ohci card in my machine and it is not
recognised at all, which is odd.

I am using current svn, 2.4 branch in 2.4.21-pre4

lspci for the card says

[justin@lotte justin]$ lspci -s 05:01.0 -vvv
05:01.0 FireWire (IEEE 1394): Tseng Labs Inc: Unknown device 8020
(prog-if 10 [OHCI])
        Subsystem: Tseng Labs Inc: Unknown device 8010
        Control: I/O+ Mem- BusMaster- SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=slow >TAbort-
<TAbort-
<MAbort+ >SERR+ <PERR-
        Interrupt: pin A routed to IRQ 16
        Region 0: Memory at c2304000 (32-bit, non-prefetchable)
[disabled] [size=2K]
        Region 1: Memory at c2300000 (32-bit, non-prefetchable)
[disabled] [size=16K]
        Capabilities: [04] Power Management version 1
                Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA
PME(D0-,D1-,D2+,D3hot+,D3cold-)
                Status: D0 PME-Enable- DSel=8 DScale=0 PME-


modprobe says
modprobe ohci1394
/lib/modules/2.4.21-pre4/kernel/drivers/ieee1394/ohci1394.o:
init_module: No such device
Hint: insmod errors can be caused by incorrect module parameters,
including invalid IO or IRQ parameters.
      You may find more information in syslog or the output from dmesg
/lib/modules/2.4.21-pre4/kernel/drivers/ieee1394/ohci1394.o: insmod
/lib/modules/2.4.21-pre4/kernel/drivers/ieee1394/ohci1394.o failed
/lib/modules/2.4.21-pre4/kernel/drivers/ieee1394/ohci1394.o: insmod
ohci1394 failed

Looking at the code, and comparing other cards suggests that it should
just be testing for the prog-if 10 class, surely. So why cant it find
it?

I will try another card I guess.

Justin






