Message-ID: <47FF9005.8020908@inrialpes.fr>
Date: Fri, 11 Apr 2008 18:21:25 +0200
From: Clement Menier <Clement.Menier@inrialpes.fr>
MIME-Version: 1.0
Subject: Corrupted frames when using FireWire 800 with IOI FWB1GLC-PCIE10
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net

Dear all,

   We have been working for years with FireWire A, and have decided
since last year to shift to FireWire B.

    We have encountered an issue while using the host card IOI FireWire B
with a TI TSB82AA2B and a PCI to PCI-Express bridge PEX 8111.  When
the camera is put in B mode, ISO 800, corrupted frames appear. Their
appearance is rather random though it is HIGHLY augmented when we
change any parameter of the camera (brightness, shutter, ....) [ meaning,
during the slider movement more corrupted frames are captured ].

    We have detected this issue on DELL Precision 690 machines (two dual
Xeon + 4 Go RAM) with different linux distributions:
   * Fedora Core 6 64 bits
   * Ubuntu 7.10  32 bits and 64 bits
   * Ubuntu 8.04 beta (as of today)
    We have tested 16 of those cards and 10 of those computers and they
all showed the same issue.

    We have also noted that some other model of PCs (like a DELL Precision
380) do not have this issue, and others have this issue (like a DELL
PowerEdge 2950).

   According to some tests, the issue does not appear on Windows (even
XP 64 bits).

   We have tested different libdc2 version (from libdc2 rc5 to 
libdc2.0.1) to
no avail.

    The issue is not present with a similar card but WITHOUT the PCI to
PCI-express bridge (the same card but in PCI-X). So it seems that it
is linked to this feature but we don't see exactly how....

    We have tested with another FireWire B PCI-Express card with
an Agere (LSI) ship and it did work fine.

    Have you ever heard of such an issue? We are at your disposal if you 
need
any additional information or if you want us to test different things.

     We have added at the end of this post, more information on our card and
system.

Thank you very much for your help,
Clement Menier
INRIA Grenoble

Here are the informations on the last install (Ubuntu 8.04 64 bits):

* coriander 2.0.0-rc6 (compiled by ourselves)
* libraw1394-8 version 1.3.0-2
* libdc1394 2.0.1 (compiled by ourselves)
* kernel 2.6.24-15-generic

 > lspci
00:00.0 Host bridge: Intel Corporation 5000X Chipset Memory Controller 
Hub (rev 12)
00:02.0 PCI bridge: Intel Corporation 5000 Series Chipset PCI Express x4 
Port 2 (rev 12)
00:03.0 PCI bridge: Intel Corporation 5000 Series Chipset PCI Express x4 
Port 3 (rev 12)
00:04.0 PCI bridge: Intel Corporation 5000X Chipset PCI Express x16 Port 
4-7 (rev 12)
00:05.0 PCI bridge: Intel Corporation 5000 Series Chipset PCI Express x4 
Port 5 (rev 12)
00:06.0 PCI bridge: Intel Corporation 5000 Series Chipset PCI Express x4 
Port 6 (rev 12)
00:07.0 PCI bridge: Intel Corporation 5000 Series Chipset PCI Express x4 
Port 7 (rev 12)
00:10.0 Host bridge: Intel Corporation 5000 Series Chipset FSB Registers 
(rev 12)
00:10.1 Host bridge: Intel Corporation 5000 Series Chipset FSB Registers 
(rev 12)
00:10.2 Host bridge: Intel Corporation 5000 Series Chipset FSB Registers 
(rev 12)
00:11.0 Host bridge: Intel Corporation 5000 Series Chipset Reserved 
Registers (rev 12)
00:13.0 Host bridge: Intel Corporation 5000 Series Chipset Reserved 
Registers (rev 12)
00:15.0 Host bridge: Intel Corporation 5000 Series Chipset FBD Registers 
(rev 12)
00:16.0 Host bridge: Intel Corporation 5000 Series Chipset FBD Registers 
(rev 12)
00:1c.0 PCI bridge: Intel Corporation 631xESB/632xESB/3100 Chipset PCI 
Express Root Port 1 (rev 09)
00:1d.0 USB Controller: Intel Corporation 631xESB/632xESB/3100 Chipset 
UHCI USB Controller #1 (rev 09)
00:1d.1 USB Controller: Intel Corporation 631xESB/632xESB/3100 Chipset 
UHCI USB Controller #2 (rev 09)
00:1d.2 USB Controller: Intel Corporation 631xESB/632xESB/3100 Chipset 
UHCI USB Controller #3 (rev 09)
00:1d.3 USB Controller: Intel Corporation 631xESB/632xESB/3100 Chipset 
UHCI USB Controller #4 (rev 09)
00:1d.7 USB Controller: Intel Corporation 631xESB/632xESB/3100 Chipset 
EHCI USB2 Controller (rev 09)
00:1e.0 PCI bridge: Intel Corporation 82801 PCI Bridge (rev d9)
00:1f.0 ISA bridge: Intel Corporation 631xESB/632xESB/3100 Chipset LPC 
Interface Controller (rev 09)
00:1f.1 IDE interface: Intel Corporation 631xESB/632xESB IDE Controller 
(rev 09)
00:1f.2 SATA controller: Intel Corporation 631xESB/632xESB SATA AHCI 
Controller (rev 09)
00:1f.3 SMBus: Intel Corporation 631xESB/632xESB/3100 Chipset SMBus 
Controller (rev 09)
01:00.0 PCI bridge: Intel Corporation 6311ESB/6321ESB PCI Express 
Upstream Port (rev 01)
01:00.3 PCI bridge: Intel Corporation 6311ESB/6321ESB PCI Express to 
PCI-X Bridge (rev 01)
02:00.0 PCI bridge: Intel Corporation 6311ESB/6321ESB PCI Express 
Downstream Port E1 (rev 01)
02:01.0 PCI bridge: Intel Corporation 6311ESB/6321ESB PCI Express 
Downstream Port E2 (rev 01)
04:00.0 PCI bridge: PLX Technology, Inc. PEX 8111 PCI Express-to-PCI 
Bridge (rev 21)
05:00.0 FireWire (IEEE 1394): Texas Instruments TSB82AA2 IEEE-1394b Link 
Layer Controller (rev 01)
08:00.0 VGA compatible controller: nVidia Corporation NV44 [Quadro NVS 
285] (rev a1)
0c:00.0 Ethernet controller: Broadcom Corporation NetXtreme BCM5752 
Gigabit Ethernet PCI Express (rev 02)
0d:0a.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22/A 
IEEE-1394a-2000 Controller (PHY/Link)

 > cat /proc/interrupts
          CPU0       CPU1       CPU2       CPU3      
  0:        126          0          1          0   IO-APIC-edge      timer
  1:          1          0          1          0   IO-APIC-edge      i8042
  8:          0          0          0          1   IO-APIC-edge      rtc
  9:          0          0          0          0   IO-APIC-fasteoi   acpi
 14:      18546      18553      18599      18569   IO-APIC-edge      libata
 15:          0          0          0          0   IO-APIC-edge      libata
 16:     127968     127936     127918     127828   IO-APIC-fasteoi   nvidia
 17:         22         22         22         23   IO-APIC-fasteoi   
ohci1394
 18:         46         49         47         48   IO-APIC-fasteoi   
ohci1394, uhci_hcd:usb3
 20:          0          0          0          0   IO-APIC-fasteoi   ahci
 21:       1137       1139       1170       1211   IO-APIC-fasteoi   
uhci_hcd:usb1, ehci_hcd:usb5
 22:          0          0          0          0   IO-APIC-fasteoi   
uhci_hcd:usb2
 23:          0          0          0          0   IO-APIC-fasteoi   
uhci_hcd:usb4
502:       1292       1314       1256       1332   PCI-MSI-edge      eth0
NMI:          0          0          0          0   Non-maskable interrupts
LOC:      81611      74504     115367      50480   Local timer interrupts
RES:       1912       1905       2006       2620   Rescheduling interrupts
CAL:        353        308        385        244   function call interrupts
TLB:       2616       1064       1146       1225   TLB shootdowns
TRM:          0          0          0          0   Thermal event interrupts
THR:          0          0          0          0   Threshold APIC interrupts
SPU:          0          0          0          0   Spurious interrupts
ERR:          0

 > lsmod | grep 1394
raw1394                31624  0
video1394              22248  0
ohci1394               36532  1 video1394
ieee1394              106968  4 sbp2,raw1394,video1394,ohci1394

 > lspci -v [ Cropped to the card ]

04:00.0 PCI bridge: PLX Technology, Inc. PEX 8111 PCI Express-to-PCI 
Bridge (rev 21) (prog-if 00 [Normal decode])
        Flags: bus master, fast devsel, latency 0
        Bus: primary=04, secondary=05, subordinate=05, sec-latency=64
        Memory behind bridge: fad00000-fadfffff
        Capabilities: [40] Power Management version 2
        Capabilities: [50] Message Signalled Interrupts: Mask- 64bit+ 
Queue=0/0 Enable-
        Capabilities: [60] Express PCI/PCI-X Bridge IRQ 0

05:00.0 FireWire (IEEE 1394): Texas Instruments TSB82AA2 IEEE-1394b Link 
Layer Controller (rev 01) (prog-if 10 [OHCI])
        Subsystem: IOI Technology Corp Unknown device 802b
        Flags: bus master, medium devsel, latency 64, IRQ 17
        Memory at fadfb800 (32-bit, non-prefetchable) [size=2K]
        Memory at fadfc000 (32-bit, non-prefetchable) [size=16K]
        Capabilities: [44] Power Management version 2




