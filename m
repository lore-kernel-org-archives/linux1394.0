From: Ben Collins <bcollins@debian.org>
Subject: Re: ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
Message-ID: <20050713181750.GB16665@phunnypharm.org>
References: <42D547D9.1080500@softhome.net>
Mime-Version: 1.0
In-Reply-To: <42D547D9.1080500@softhome.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 13 11:20:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Guzman <david_aaron@softhome.net>
Cc: linux1394-devel@lists.sourceforge.net

Never seen this error triggered before. Google doesn't show anything about
anyone ever reporting this bug.

Sounds like the ide dma is conflicting with the ohci1394 dma. This may be
something in your bios (are the ide and ohci both builtin, or is the ohci
a PCI card?), or it could be a bug in one of the drivers.

Are you using generic DMA, or DMA support specific to your ide chipset?
Can you send the relevant dmesg output for your ide chipset too.

On Wed, Jul 13, 2005 at 12:56:57PM -0400, David Guzman wrote:
> Hello,
> 
> I am currently trying to set-up my Firewire Sound Interface under Linux 
> using FreeBob, after successfully getting sound in and out, I tried to 
> include DMA support for my IDE-HD to improve the performance. However, I 
> got the following error message and the sound transfer stops:
> 
> ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
> 
> I tried different kernel configurations, but only disabling DMA, the 
> transfer works. Then I did one more test, disabling the automatic use of 
> DMA, starting FreeBob and Jackd to transfer audio, after this enabling 
> DMA for my HD, then the transfer continues until I start any other task 
> that requires reading something else from disk, then the sound transfer 
> crashes.
> How can I obtain further info, what is happening??? ieee1394 and HD 
> DMA-enabled are compatible???
> 
> This is my system:
> 
> Kernel: 2.6.12.2 (ieee1394 from kernel sources, not SVN, this belongs to 
> ohci1394 Rev:1250)
> libraw1394 SVN rev160
> libiec61883 SVN rev59
> 
> bash-3.00# lspci -vv (FireWire section)
> 00:0d.0 FireWire (IEEE 1394): Lucent Microelectronics FW323 (rev 04) 
> (prog-if 10 [OHCI])
>       Subsystem: Risq Modular Systems, Inc.: Unknown device 5811
>       Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- 
> ParErr- Stepping- SERR- FastB2B-
>       Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- 
> <TAbort- <MAbort- >SERR- <PERR-
>       Latency: 32 (3000ns min, 6000ns max), cache line size 08
>       Interrupt: pin A routed to IRQ 16
>       Region 0: Memory at e5800000 (32-bit, non-prefetchable) [size=4K]
>       Capabilities: [44] Power Management version 2
>               Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA 
> PME(D0+,D1+,D2+,D3hot+,D3cold-)
>               Status: D0 PME-Enable- DSel=0 DScale=0 PME+
> 
> My conflicting IDE interface (also from lspci -vv):
> 00:07.1 IDE interface: VIA Technologies, Inc. VT82C586/B/686A/B PIPC Bus 
> Master IDE (rev 06) (prog-if 8a [Master SecP PriP])
>       Subsystem: Asustek Computer, Inc.: Unknown device 80e7
>       Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- 
> ParErr- Stepping+ SERR- FastB2B-
>       Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- 
> <TAbort- <MAbort- >SERR- <PERR-
>       Latency: 32
>       Interrupt: pin A routed to IRQ 11
>       Region 4: I/O ports at d800 [size=16]
>       Capabilities: [c0] Power Management version 2
>               Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA 
> PME(D0-,D1-,D2-,D3hot-,D3cold-)
>               Status: D0 PME-Enable- DSel=0 DScale=0 PME-
> 
> [root@guzman svn]# cat /proc/interrupts
>          CPU0       0:    3023294    IO-APIC-edge  timer
> 1:         11    IO-APIC-edge  i8042
> 9:          0   IO-APIC-level  acpi
> 14:      51959    IO-APIC-edge  ide0
> 15:      32937    IO-APIC-edge  ide1
> 16:     851141   IO-APIC-level  ohci1394
> 17:       2885   IO-APIC-level  eth0
> 18:     108579   IO-APIC-level  nvidia
> 21:      38878   IO-APIC-level  uhci_hcd:usb1, uhci_hcd:usb2
> 22:          0   IO-APIC-level  VIA686A
> NMI:          0
> LOC:    3023469
> ERR:          0
> MIS:          0
> 
> And the dmesg... :-(
> ieee1394: Initialized config rom entry `ip1394'
> ohci1394: $Rev: 1250 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: Unexpected PCI resource length of 1000!
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[16]  
> MMIO=[e5800000-e58007ff]  Max Packet=[2048]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00051600004186ed]
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0040ab0000c21b2c]
> ieee1394: raw1394: /dev/raw1394 device initialized
> ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
> 
> The message from /var/log/errors.log
> Jul 10 15:14:33 guzman ieee1394: Error parsing configrom for node 0-00:1023
> Jul 10 15:16:06 guzman ohci1394: fw-host0: IT DMA error - OHCI error 
> code 0x04
> 
> I will appreciate any advice or further info or direction
> Thanks
> 
>                          David
> 
> 
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



