From: Jody McIntyre <scjody@modernduck.com>
Subject: Broken ISO receive on a VIA-based CardBus adaptor
Message-ID: <20060213040813.GF3072@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 12 20:09:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I just bought a new CardBus adaptor for my laptop, based on a VIA
chipset.  Unfortunately, ISO receive does not work.  My userland program
(using the legacy API) doesn't ever see any input.  The program works
fine on other machines.  ISO send works fine.

I'll continue debugging this but has anyone seen this before?  Any
ideas?

Cheers,
Jody

dmesg:

ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[5] MMIO=[c4000000-c40007ff]  Max Packet=[1024]  IR/IT contexts=[4/8]

lspci -vvv:

0000:07:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46) (prog-if 10 [OHCI])
        Subsystem: VIA Technologies, Inc. IEEE 1394 Host Controller
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping+ SERR- FastB2B-
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (8000ns max)
        Interrupt: pin A routed to IRQ 5
        Region 0: Memory at c4000000 (32-bit, non-prefetchable) [size=2K]
        Region 1: I/O ports at 4800 [size=128]
        Region 2: Memory at c4000800 (32-bit, non-prefetchable) [size=256]
        Capabilities: <available only to root>




