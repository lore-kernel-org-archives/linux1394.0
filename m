From: Phil <phil@seaforn.dircon.co.uk>
Subject: Dlink , DFB A5, firewire/usb combo, Weird PCI?
Message-ID: <Pine.LNX.4.44.0311141657480.31720-100000@seaforn.home.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 14 09:03:03 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

	Hi,

I just got a Dlink DFB-AF firewire/usb combo card, and I cannot seem to
figure out if it is supported at all. The lspci -vv entry looks like:

02:07.0 Class 0080: Gammagraphx, Inc.: Unknown device 0080 (rev 08)
        Subsystem: Unknown device 002c:0080
        Control: I/O- Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B-
        Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=fast >TAbort-
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 0 (32000ns min), cache line size 0c
        Region 0: Memory at <ignored> (32-bit, non-prefetchable)
[disabled]
        Region 1: Memory at <ignored> (64-bit, non-prefetchable)
[disabled]
        Region 3: Memory at <ignored> (64-bit, prefetchable) [disabled]
        Region 5: Memory at <invalid-64bit-slot> (64-bit,
non-prefetchable) [disabled]


	Any one any ideas how to get started on this? There are windoze
drivers....:-)

	Kernel is  Suse-9.0   2.4.21-112.

	Cheers

	PHiL




