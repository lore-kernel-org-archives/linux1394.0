Message-ID: <4B7B27F6.6000402@s5r6.in-berlin.de>
Date: Wed, 17 Feb 2010 00:19:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 15330] New: st-lab F-221 Via PCI Firewire 1394a 2 +1 Ports
	(VIA) VIA VT6307 chipset
References: <bug-15330-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-15330-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  This is not a 1394 driver bug though since the
PCI subsystem does not properly detect the device class.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=15330
> 
>            Summary: st-lab F-221 Via PCI Firewire 1394a 2 +1 Ports (VIA)
>                     VIA VT6307 chipset
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.32.8
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: vincentrome@gmail.com
>         Regression: No
> 
> 
> Hello, 
> I bought a firewire card of ST-lab:
> 
> F-221 Via PCI Firewire 1394a 2 +1 Port
> 
> I inserted the card into my motherboard but the system does not recognize it.
> Running the command lspci-vv I get:
> 
> 01:00.0 Non-VGA unclassified device: VIA Technologies, Inc. Device 3045 (rev
> 46) (prog-if 10)
>         !!! Invalid class 0000 for header type 01                               
>         Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr-
> Stepping- SERR- FastB2B- DisINTx-
>         Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort-
> <TAbort- <MAbort- >SERR- <PERR+ INTx-
>         Region 0: Memory at <ignored> (32-bit, non-prefetchable) [disabled]     
>         Region 1: I/O ports at <ignored> [disabled]                             
>         Bus: primary=00, secondary=00, subordinate=01, sec-latency=0            
>         I/O behind bridge: 00000000-00000fff                                    
>         !!! Unknown memory range types 0/1                                      
>         !!! Unknown prefetchable memory range types 0/1                         
>         Secondary status: 66MHz- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort-
> <MAbort- <SERR- <PERR-        
>         Expansion ROM at <ignored> [disabled]                                   
>         BridgeCtl: Parity+ SERR- NoISA- VGA- MAbort- >Reset- FastB2B-           
>                 PriDiscTmr- SecDiscTmr- DiscTmrStat- DiscTmrSERREn-             
>         Capabilities: [50] Power Management version 3                           
>                 Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA
> PME(D0-,D1-,D2+,D3hot+,D3cold+)                    
>                 Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME-          
>                 Bridge: PM- B3+ 
> 
> 
> The specifications of the card (F-221 Via PCI Firewire 1394a 2 +1 ports (VIA))
> that are on the site of st-lab are:
> 
> * VIA VT6307 chipset
> * PCI 32-bit 33MHz Interface
> * Compliant IEEE 1394-1995, 1394a (rev. 1.1) and OHCI Interface Specification
> 1.0 
> * Supports data transfer rates of 100, 200 and 400 Mbps
> * Hot-swapping features allows you to connect/disconnect devices 
>   without powering down your system
> * Adds three IEEE 1394 (FireWire) ports to your PC for high-speed 
>   I/O connectivity and support up to 63 devices
> * One (1) internal IEEE 1394 port (Sharing with first external IEEE 1394 port
> P2)
> 
> I tried to use the old and the new stack I manually loaded the driver but with
> the same result.
> I read that the VIA chip is running in some cases (at least I think).
> 
> Thanks for your support and your work in the kernel.
> 


-- 
Stefan Richter
-=====-==-=- --=- =---=
http://arcgraph.de/sr/



