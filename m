Subject: 2.4.21-pre6 with Rev 893 hangs on load of ohci1394
From: Petr Konecny <pekon@informatics.muni.cz>
Message-ID: <qwwfzoe13nf.fsf@decibel.fi.muni.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 16:15:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I compiled 2.4.21-pre6 with Rev 893 of ieee1394 configured as
modules. After the first hang I recompiled with verbose messages and got
this:

$Rev: 866 $ Ben Collins <bcollins@debian.org>
 Remapped memory spaces reg 0xf8ca4000
 Soft reset finished
 Iso contexts reg: 000000a8 implemented: 000000ff
 8 iso receive contexts available
 Iso contexts reg: 00000098 implemented: 000000ff
 8 iso transmit contexts available
 GUID: 00110600:000085b1
 Receive DMA ctx=0 initialized
 Receive DMA ctx=0 initialized
 Transmit DMA ctx=0 initialized
 Transmit DMA ctx=1 initialized
 OHCI-1394 1.0 (PCI): IRQ=[17]  MMIO=[ea800000-ea8007ff]  Max Packet=[2048]
 request csr_rom address: f6fe1000

At this point the system is dead, no pings, no SysRQ.

It happens when I insmod ohci1394 after a successful insmod of ieee1394.
The system is Dual Athlon MP 1800+ with A7M-266D motherboard, of course
the kernel is compiled as SMP. The firewire card is D-Link DFW-500 and
lspci -vv outputs:

02:06.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46) (prog-if 10 [OHCI])
        Subsystem: VIA Technologies, Inc.: Unknown device 5944
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop-
        ParErr- Stepping+ SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort-
        <TAbort- <MAbort- >SERR- <PERR-
        Latency: 32 (8000ns max), cache line size 08
        Interrupt: pin A routed to IRQ 17
        Region 0: Memory at ea800000 (32-bit, non-prefetchable) [size=2K]
        Region 1: I/O ports at c400 [size=128]
        Capabilities: [50] Power Management version 2

                Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA
                PME(D0-,D1-,D2+,D3hot+,D3cold+)
                Status: D0 PME-Enable- DSel=0 DScale=0 PME-

I was able to run an older Rev with pre6. Although I forgot which one.
It would be cool if there was some way to tell an exact Rev from binary
modules.

                                        Thanks, Petr



