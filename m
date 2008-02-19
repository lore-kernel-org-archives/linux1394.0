Message-ID: <47BB547E.8080900@s5r6.in-berlin.de>
Date: Tue, 19 Feb 2008 23:13:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 4172] video camera not recognized in 2.6; works in 2.4
References: <20080219215429.27304108010@picon.linux-foundation.org>
In-Reply-To: <20080219215429.27304108010@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know:

There was an old problem in ohci1394 which lead to "SelfID received, but 
NodeID invalid" when devices were plugged in, and devices therefore not 
being recognized.  I hoped that the different bus reset handling in 
firewire-ohci would correct that --- but alas it doesn't.

(If anybody wants to comment, he can Cc: 
bugme-daemon@bugzilla.kernel.org to get the reply copied into the tracker.)

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=4172
> 
> 
> ------- Comment #34 from piergiorgio.sartor@nexgo.de  2008-02-19 13:54 -------
> (In reply to comment #33)
>> Fedora 8 kernels should be fine for purposes of this bug here, i.e. "SelfID
>> received, but NodeID invalid", unless we would get to a point where there would
>> be patches for you to test.
>>
>> So this bug does at least not hit on your TI OHCI 1.1 + firewire-ohci.  On the
>> other hand, you reported bug 6945 for the TI OHCI 1.0 controller.  I would like
>> to know about that one:
>>   - messages in dmesg when firewire-ohci is loaded, and when the camera is
>> plugged in/ switched on (and whether the sysfs files = actually symlinks
>> appear);
>>   - whether the SBP-2 device works on the OHCI 1.0 controller; if not, same
>> questions as about the camera.
> 
> Here we go:
> 
> 1) modprobe firewire-ohci (after rmmod, since the module is auto loaded)
> 
> ACPI: PCI Interrupt 0000:02:09.0[A] -> GSI 21 (level, low) -> IRQ 16
> firewire_ohci: Added fw-ohci device 0000:02:09.0, OHCI version 1.0
> firewire_core: created device fw0: GUID 08002856000008da, S400
> 
> 2) camera on, the two new files appear in /sys/..., but:
> 
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: created device fw1: GUID 08004601029441d8, S100
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> ...
> 
> and this goes on forever...
> 
> 3) SBP2 HD plugged:
> 
> firewire_core: giving up on config rom for node id ffc0
> firewire_ohci: node ID not valid, new bus reset in progress
> 
> this is stuck here, i.e. only these lines are printed and no new files appear
> in /sys/..., the device does not show up in any way.
> 
> 
> Following is the lspci -vv of the 1394 for this PC:
> 
> 02:09.0 FireWire (IEEE 1394): Texas Instruments TSB12LV23 IEEE-1394 Controller
> (prog-if 10 [OHCI])
>         Subsystem: Texas Instruments Unknown device 8010
>         Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr-
> Stepping- SERR- FastB2B- DisINTx-
>         Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort-
> <TAbort- <MAbort- >SERR- <PERR- INTx-
>         Latency: 32 (750ns min, 1000ns max), Cache Line Size: 32 bytes
>         Interrupt: pin A routed to IRQ 16
>         Region 0: Memory at ed800000 (32-bit, non-prefetchable) [size=2K]
>         Region 1: Memory at ed000000 (32-bit, non-prefetchable) [size=16K]
>         Capabilities: [44] Power Management version 1
>                 Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA
> PME(D0-,D1-,D2+,D3hot+,D3cold-)
>                 Status: D0 PME-Enable- DSel=0 DScale=0 PME-
>         Kernel driver in use: firewire_ohci
>         Kernel modules: firewire-ohci
> 
> 
> Final note. A couple of times, an hotplug of a firewire device resulted in a
> complete PC lock-up (with both PCs), without any log reported and with only a
> physical reset possible (no sysrq).
> 
> Hope this helps.
> 
> pg
> 
> 


-- 
Stefan Richter
-=====-==--- --=- =--==
http://arcgraph.de/sr/



