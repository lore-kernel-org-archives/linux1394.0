From: Unrau Alexander <unrau@papillon.ru>
Subject: "ohci1394_0: Waking dma ctx=0 ... processing is probably too slow"
 TSB43AB22/A
Message-Id: <20041206212228.648cdf60.unrau@papillon.ru>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 08:23:03 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have notebook RoverBook with TSB43AB22/A 1394 chip, and transfer 
approximately 20Mb/s from our device (scaner on CCD camera) to notebook.
Scaner send data with async write requests to ARM buffer of raw1394.
Scanner controlled by FCP.
Periodically (~7.5 times per second) ohci driver write line to info log:

# tail /var/log/messages
.......
Dec  6 23:46:06 five kernel: ohci1394_0: Waking dma ctx=0 ... processing is probably too slow
Dec  6 23:46:37 five last message repeated 226 times
Dec  6 23:47:38 five last message repeated 457 times
.......

Meanwhile scaner work properly.


System:
Pentium 4M 2.8GHz HT
Linux Mandrake 8.2
kernel 2.4.22 with last SVN branch-linux-2.4 1394 stack.
I try on kernel 2.6.7 with last SVN trunk 1394 stack - messages writed very
seldom, but writed.


On other OHCI 1394 adapters all work properly.


# lspci -vt
-[00]-+-00.0  Intel Corp.: Unknown device 2570
      +-01.0-[01]----00.0  ATI Technologies Inc: Unknown device 4e50
      +-1d.0  Intel Corp.: Unknown device 24d2
      +-1d.1  Intel Corp.: Unknown device 24d4
      +-1d.2  Intel Corp.: Unknown device 24d7
      +-1d.7  Intel Corp.: Unknown device 24dd
      +-1e.0-[02]--+-03.0  Texas Instruments PCI1410 PC card Cardbus Controller
      |            +-0a.0  Texas Instruments: Unknown device 8023
      |            \-0b.0  Realtek Semiconductor Co., Ltd. RTL-8139
      +-1f.0  Intel Corp.: Unknown device 24d0
      +-1f.1  Intel Corp.: Unknown device 24db
      +-1f.3  Intel Corp.: Unknown device 24d3
      +-1f.5  Intel Corp.: Unknown device 24d5
      \-1f.6  Intel Corp.: Unknown device 24d6

# lspci -vvv -s 02:0a.0
02:0a.0 FireWire (IEEE 1394): Texas Instruments: Unknown device 8023 (prog-if 10 [OHCI])
        Subsystem: Uniwill Computer Corp: Unknown device 7000
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (500ns min, 1000ns max), cache line size 08
        Interrupt: pin A routed to IRQ 18
        Region 0: Memory at ffdff800 (32-bit, non-prefetchable) [size=2K]
        Region 1: Memory at ffdf8000 (32-bit, non-prefetchable) [size=16K]
        Capabilities: [44] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0+,D1+,D2+,D3hot+,D3cold-)
                Status: D0 PME-Enable- DSel=0 DScale=0 PME+



# cat /proc/pci
.........
  Bus  2, device  10, function  0:
    FireWire (IEEE 1394): Texas Instruments TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link) (rev 0).
      IRQ 18.
      Master Capable.  Latency=64.  Min Gnt=2.Max Lat=4.
      Non-prefetchable 32 bit memory at 0xffdff800 [0xffdfffff].
      Non-prefetchable 32 bit memory at 0xffdf8000 [0xffdfbfff].
.........


-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



