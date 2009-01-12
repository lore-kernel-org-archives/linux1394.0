Message-ID: <27dd34e60901121355j6494f28cweb87883802cda672@mail.gmail.com>
Date: Mon, 12 Jan 2009 13:55:48 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Fwd: [ kino-Bugs-2492640 ] dvgrab Error:no DV with Panasonic
	NV-MX500EG
In-Reply-To: <E1LMU18-0000mr-5w@565xhf1.ch3.sourceforge.com>
MIME-Version: 1.0
References: <E1LMU18-0000mr-5w@565xhf1.ch3.sourceforge.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan, do you remember how I asked you about this issue where
strangely async consistently fails but not iso? Well, the reporter
seems to have uncovered a regression that either you already know
about or should know about. Would you please take a look at this?

https://sourceforge.net/tracker/?func=3Ddetail&atid=3D114103&aid=3D2492640&=
group_id=3D14103


---------- Forwarded message ----------
From: SourceForge.net <noreply@lists.sourceforge.net>
Date: Mon, Jan 12, 2009 at 1:08 PM
Subject: [ kino-Bugs-2492640 ] dvgrab Error:no DV with Panasonic NV-MX500EG
To: noreply@lists.sourceforge.net


Bugs item #2492640, was opened at 2009-01-07 21:08
Message generated for change (Comment added) made by mbeilstein
You can respond by visiting:
https://sourceforge.net/tracker/?func=3Ddetail&atid=3D114103&aid=3D2492640&=
group_id=3D14103

Please note that this message will contain a full copy of the comment threa=
d,
including the initial issue submission, for this request,
not just the latest update.
Category: dvgrab
Group: None
Status: Open
Resolution: Works For Me
Priority: 5
Private: No
Submitted By: Mathias Beilstein (mbeilstein)
Assigned to: Dan Dennedy (ddennedy)
Summary: dvgrab Error:no DV with Panasonic NV-MX500EG

Initial Comment:
Hello Maintainer,

while using my Panasonic DV Camera NV-MX-500EG I got trouble doing a
capture with dvgrab using Ubuntu 8.10.
The version is:

apt-cache policy dvgrab
dvgrab:
 Installiert: 3.1-2
 Kandidat: 3.1-2
 Versions-Tabelle:
 *** 3.1-2 0
       500 cdrom://Ubuntu-Studio 8.10 _Intrepid Ibex_ - Release i386
(20081028) intrepid/universe Packages
       500 http://de.archive.ubuntu.com intrepid/universe Packages
       100 /var/lib/dpkg/status

The command does not start the playback on the camera to do an capture.
Here is the output:

 dvgrab -f dv1 test-1-
send oops
send oops
send oops
send oops
send oops
send oops
rom1394_0 warning: read failed: 0x0000fffff000040c
Found AV/C device with GUID 0x2800c5bf1117b97c
Warning: Cannot set RR-scheduler
Warning: Cannot disable swapping
send oops
send oops
"" 0.00 MiB 0 frames
Capture Stopped
Error: no DV

I have crosschecked with a NV-GS400. With the NV-GS400 capture works.
The problem is related to the avc Camera controlling.

dvgrab can not start the Camera playback.

 If I start the playback by pressing play on the camera the capturing
works. I tested the version above, 3.2 from Ubuntu 9.04 and the
original tar.

In the past with older version it works fine. I tried dynebolic 2.5.2
and it works fine.
Here some info about the versions that dynebolic use:
dvcont version 0.4
dvgrab version 3.0
libavc1394 version 0.3.0

Linux dyne-000D60E83DCC 2.6.18-ck1-dyne #7 SMP Sat Oct 13 01:16:05 UTC
2007 i686 pentium4 i386 GNU/Linux

The av/c works fine using gscanbus from Ubuntu 8.10.
I also compiled and tried today the version 3.2 of dvgrab from Ubuntu
9.04 with the same bad result (see above)

The first version that works fine for me with this camera was dvgrab 1.5.

Here the output from testlibraw:

mathias2@ibm:~/libavc1394/dyne$ testlibraw
successfully got handle
current generation number: 1
1 card(s) found
 nodes on bus: 1, card name: ohci1394
using first card found: 1 nodes on bus, local ID is 0, IRM is 0

doing transactions with custom tag handler
trying to send read request to node 0... completed with value 0xd8fb8916

using standard tag handler and synchronous calls
trying to read from node 0... completed with value 0x6d228a16

testing FCP monitoring on local node
got fcp command from node 0 of 8 bytes: 01 23 45 67 89 ab cd ef
got fcp response from node 0 of 8 bytes: 01 23 45 67 89 ab cd ef
testing config rom stuff
get_config_rom returned 0, romsize 64, rom_version 4
here are the first 10 quadlets:
0. quadlet: 0x8a020404
1. quadlet: 0x34393331
2. quadlet: 0x32a264e0
3. quadlet: 0x014c0000
4. quadlet: 0x36000000
5. quadlet: 0x32c90300
6. quadlet: 0x4c000003
7. quadlet: 0x02000081
8. quadlet: 0xc083000c
9. quadlet: 0x2a2c0600
update_config_rom returned 0

polling for leftover messages
mathias2@ibm:~/libavc1394/dyne$

and from gscanbus:
SelfID Info
-----------
Physical ID: 0
Link active: Yes
Gap Count: 63
PHY Speed: S100
PHY Delay: <=3D144ns
IRM Capable: Yes
Power Class: None
Port 0: Connected to parent node
Init. reset: No

CSR ROM Info
------------
GUID: 0x008045801117B97C
Node Capabilities: 0x000083C0
Vendor ID: 0x00008045
Unit Spec ID: 0x0000A02D
Unit SW Version: 0x00010001
Model ID: 0x00000000
Nr. Textual Leafes: 1

Vendor: MATSUSHITA ELECTRIC IND. CO
Textual Leafes:
Panasonic

AV/C Subunits
-------------
Tape Recorder: 1
Video Camera: 1
Vendor Unique: 1

Here output from lspci:

mathias2@ibm:~/libavc1394$ lspci
00:00.0 Host bridge: Intel Corporation 82865G/PE/P DRAM
Controller/Host-Hub Interface (rev 02)
00:02.0 VGA compatible controller: Intel Corporation 82865G Integrated
Graphics Controller (rev 02)
00:1d.0 USB Controller: Intel Corporation 82801EB/ER (ICH5/ICH5R) USB
UHCI Controller #1 (rev 02)
00:1d.1 USB Controller: Intel Corporation 82801EB/ER (ICH5/ICH5R) USB
UHCI Controller #2 (rev 02)
00:1d.2 USB Controller: Intel Corporation 82801EB/ER (ICH5/ICH5R) USB
UHCI Controller #3 (rev 02)
00:1d.3 USB Controller: Intel Corporation 82801EB/ER (ICH5/ICH5R) USB
UHCI Controller #4 (rev 02)
00:1d.7 USB Controller: Intel Corporation 82801EB/ER (ICH5/ICH5R) USB2
EHCI Controller (rev 02)
00:1e.0 PCI bridge: Intel Corporation 82801 PCI Bridge (rev c2)
00:1f.0 ISA bridge: Intel Corporation 82801EB/ER (ICH5/ICH5R) LPC
Interface Bridge (rev 02)
00:1f.1 IDE interface: Intel Corporation 82801EB/ER (ICH5/ICH5R) IDE
Controller (rev 02)
00:1f.3 SMBus: Intel Corporation 82801EB/ER (ICH5/ICH5R) SMBus
Controller (rev 02)
00:1f.5 Multimedia audio controller: Intel Corporation 82801EB/ER
(ICH5/ICH5R) AC'97 Audio Controller (rev 02)
03:09.0 FireWire (IEEE 1394): NEC Corporation uPD72874 IEEE1394 OHCI
1.1 3-port PHY-Link Ctrlr (rev 01)
03:0a.0 Multimedia controller: Philips Semiconductors
SAA7134/SAA7135HL Video Broadcast Decoder (rev 01)
03:0b.0 Ethernet controller: Intel Corporation 82541EI Gigabit
Ethernet Controller

Here the output from dmesg:
mathias2@ibm:/media/wechselrahmen/DV$ dmesg
[    0.000000] Initializing cgroup subsys cpuset
[    0.000000] Initializing cgroup subsys cpu
[    0.000000] Linux version 2.6.27-9-generic (buildd@rothera) (gcc
version 4.3.2 (Ubuntu 4.3.2-1ubuntu11) ) #1 SMP Thu Nov 20 21:57:00
UTC 2008 (Ubuntu 2.6.27-9.19-generic)
[    0.000000] BIOS-provided physical RAM map:
[    0.000000]  BIOS-e820: 0000000000000000 - 000000000009f800 (usable)
[    0.000000]  BIOS-e820: 000000000009f800 - 00000000000a0000 (reserved)
[    0.000000]  BIOS-e820: 00000000000e0000 - 0000000000100000 (reserved)
[    0.000000]  BIOS-e820: 0000000000100000 - 000000005df70000 (usable)
[    0.000000]  BIOS-e820: 000000005df70000 - 000000005df7a000 (ACPI data)
[    0.000000]  BIOS-e820: 000000005df7a000 - 000000005df80000 (ACPI NVS)
[    0.000000]  BIOS-e820: 000000005df80000 - 0000000060000000 (reserved)
[    0.000000]  BIOS-e820: 00000000fec00000 - 00000000fec10000 (reserved)
[    0.000000]  BIOS-e820: 00000000fee00000 - 00000000fee01000 (reserved)
[    0.000000]  BIOS-e820: 00000000ff800000 - 0000000100000000 (reserved)
[    0.000000] last_pfn =3D 0x5df70 max_arch_pfn =3D 0x100000
[    0.000000] kernel direct mapping tables up to 38000000 @ 7000-c000
[    0.000000] RAMDISK: 3781b000 - 37fef78c
[    0.000000] DMI present.
[    0.000000] ACPI: RSDP 000F64A0, 0014 (r0 PTLTD )
[    0.000000] ACPI: RSDT 5DF7509C, 0038 (r1 PTLTD    RSDT    60400D0
LTP        0)
[    0.000000] ACPI: FACP 5DF79E93, 0074 (r1 IBM    THINKCEN  60400D0
PTL         1)
[    0.000000] ACPI: DSDT 5DF750D4, 4DBF (r1    IBM THINKCEN  60400D0
MSFT  100000E)
[    0.000000] ACPI: FACS 5DF7AFC0, 0040
[    0.000000] ACPI: TCPA 5DF79F07, 0032 (r1 IBM    THINKCEN  60400D0
PTL         1)
[    0.000000] ACPI: APIC 5DF79F39, 0068 (r1 PTLTD       APIC
60400D0  LTP        0)
[    0.000000] ACPI: BOOT 5DF79FA1, 0028 (r1 PTLTD  $SBFTBL$  60400D0
LTP        1)
[    0.000000] ACPI: SSDT 5DF79FC9, 0037 (r1 PTLTD  ACPIHT    60400D0
LTP        1)
[    0.000000] 607MB HIGHMEM available.
[    0.000000] 896MB LOWMEM available.
[    0.000000]   mapped low ram: 0 - 38000000
[    0.000000]   low ram: 00000000 - 38000000
[    0.000000]   bootmap 00008000 - 0000f000
[    0.000000] (9 early reservations) =3D=3D> bootmem [0000000000 - 0038000=
000]
[    0.000000]   #0 [0000000000 - 0000001000]   BIOS data page =3D=3D>
[0000000000 - 0000001000]
[    0.000000]   #1 [0000001000 - 0000002000]    EX TRAMPOLINE =3D=3D>
[0000001000 - 0000002000]
[    0.000000]   #2 [0000006000 - 0000007000]       TRAMPOLINE =3D=3D>
[0000006000 - 0000007000]
[    0.000000]   #3 [0000100000 - 00005c0a20]    TEXT DATA BSS =3D=3D>
[0000100000 - 00005c0a20]
[    0.000000]   #4 [003781b000 - 0037fef78c]          RAMDISK =3D=3D>
[003781b000 - 0037fef78c]
[    0.000000]   #5 [00005c1000 - 00005c4000]    INIT_PG_TABLE =3D=3D>
[00005c1000 - 00005c4000]
[    0.000000]   #6 [000009f800 - 0000100000]    BIOS reserved =3D=3D>
[000009f800 - 0000100000]
[    0.000000]   #7 [0000007000 - 0000008000]          PGTABLE =3D=3D>
[0000007000 - 0000008000]
[    0.000000]   #8 [0000008000 - 000000f000]          BOOTMAP =3D=3D>
[0000008000 - 000000f000]
[    0.000000] found SMP MP-table at [c00f63f0] 000f63f0
[    0.000000] Zone PFN ranges:
[    0.000000]   DMA      0x00000000 -> 0x00001000
[    0.000000]   Normal   0x00001000 -> 0x00038000
[    0.000000]   HighMem  0x00038000 -> 0x0005df70
[    0.000000] Movable zone start PFN for each node
[    0.000000] early_node_map[2] active PFN ranges
[    0.000000]     0: 0x00000000 -> 0x0000009f
[    0.000000]     0: 0x00000100 -> 0x0005df70
[    0.000000] On node 0 totalpages: 384783
[    0.000000] free_area_init_node: node 0, pgdat c048a580,
node_mem_map c1000000
[    0.000000]   DMA zone: 3963 pages, LIFO batch:0
[    0.000000]   Normal zone: 223300 pages, LIFO batch:31
[    0.000000]   HighMem zone: 154137 pages, LIFO batch:31
[    0.000000] ACPI: PM-Timer IO Port: 0x1008
[    0.000000] ACPI: Local APIC address 0xfee00000
[    0.000000] ACPI: LAPIC (acpi_id[0x00] lapic_id[0x00] enabled)
[    0.000000] ACPI: LAPIC (acpi_id[0x01] lapic_id[0x01] enabled)
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x00] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x01] high edge lint[0x1])
[    0.000000] ACPI: IOAPIC (id[0x02] address[0xfec00000] gsi_base[0])
[    0.000000] IOAPIC[0]: apic_id 2, version 32, address 0xfec00000, GSI 0-=
23
[    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 high edge)
[    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
[    0.000000] ACPI: IRQ0 used by override.
[    0.000000] ACPI: IRQ2 used by override.
[    0.000000] ACPI: IRQ9 used by override.
[    0.000000] Enabling APIC mode:  Flat.  Using 1 I/O APICs
[    0.000000] Using ACPI (MADT) for SMP configuration information
[    0.000000] SMP: Allowing 2 CPUs, 0 hotplug CPUs
[    0.000000] mapped APIC to ffffb000 (fee00000)
[    0.000000] mapped IOAPIC to ffffa000 (fec00000)
[    0.000000] PM: Registered nosave memory: 000000000009f000 - 00000000000=
a0000
[    0.000000] PM: Registered nosave memory: 00000000000a0000 - 00000000000=
e0000
[    0.000000] PM: Registered nosave memory: 00000000000e0000 - 00000000001=
00000
[    0.000000] Allocating PCI resources starting at 70000000 (gap:
60000000:9ec00000)
[    0.000000] PERCPU: Allocating 41628 bytes of per cpu data
[    0.000000] NR_CPUS: 64, nr_cpu_ids: 2, nr_node_ids 1
[    0.000000] Built 1 zonelists in Zone order, mobility grouping on.
Total pages: 381400
[    0.000000] Kernel command line:
root=3DUUID=3D2f980b1b-8e01-4b9c-b3d6-20f03b6d9e8d ro splash vga=3D795
[    0.000000] Enabling fast FPU save and restore... done.
[    0.000000] Enabling unmasked SIMD FPU exception support... done.
[    0.000000] Initializing CPU#0
[    0.000000] PID hash table entries: 4096 (order: 12, 16384 bytes)
[    0.000000] TSC: PIT calibration confirmed by PMTIMER.
[    0.000000] TSC: using PMTIMER calibration value
[    0.000000] Detected 3191.987 MHz processor.
[    0.004000] Console: colour dummy device 80x25
[    0.004000] console [tty0] enabled
[    0.004000] Dentry cache hash table entries: 131072 (order: 7, 524288 by=
tes)
[    0.004000] Inode-cache hash table entries: 65536 (order: 6, 262144 byte=
s)
[    0.004000] Memory: 1510908k/1539520k available (2572k kernel code,
27372k reserved, 1160k data, 424k init, 622016k highmem)
[    0.004000] virtual kernel memory layout:
[    0.004000]     fixmap  : 0xffc77000 - 0xfffff000   (3616 kB)
[    0.004000]     pkmap   : 0xff400000 - 0xff800000   (4096 kB)
[    0.004000]     vmalloc : 0xf8800000 - 0xff3fe000   ( 107 MB)
[    0.004000]     lowmem  : 0xc0000000 - 0xf8000000   ( 896 MB)
[    0.004000]       .init : 0xc04ab000 - 0xc0515000   ( 424 kB)
[    0.004000]       .data : 0xc038335a - 0xc04a5680   (1160 kB)
[    0.004000]       .text : 0xc0100000 - 0xc038335a   (2572 kB)
[    0.004000] Checking if this processor honours the WP bit even in
supervisor mode...Ok.
[    0.004000] CPA: page pool initialized 1 of 1 pages preallocated
[    0.004000] SLUB: Genslabs=3D12, HWalign=3D128, Order=3D0-3,
MinObjects=3D0, CPUs=3D2, Nodes=3D1
[    0.004021] Calibrating delay loop (skipped), value calculated
using timer frequency.. 6383.97 BogoMIPS (lpj=3D12767948)
[    0.004056] Security Framework initialized
[    0.004071] SELinux:  Disabled at boot.
[    0.004109] AppArmor: AppArmor initialized
[    0.004129] Mount-cache hash table entries: 512
[    0.004403] Initializing cgroup subsys ns
[    0.004413] Initializing cgroup subsys cpuacct
[    0.004418] Initializing cgroup subsys memory
[    0.004446] CPU: Trace cache: 12K uops, L1 D cache: 16K
[    0.004453] CPU: L2 cache: 1024K
[    0.004457] CPU: Physical Processor ID: 0
[    0.004464] using mwait in idle threads.
[    0.004484] Checking 'hlt' instruction... OK.
[    0.022650] ACPI: Core revision 20080609
[    0.025813] ACPI: Checking initramfs for custom DSDT
[    0.331686] ENABLING IO-APIC IRQs
[    0.331874] ..TIMER: vector=3D0x31 apic1=3D0 pin1=3D2 apic2=3D-1 pin2=3D=
-1
[    0.371569] CPU0: Intel(R) Pentium(R) 4 CPU 3.20GHz stepping 01
[    0.372023] Booting processor 1/1 ip 6000
[    0.004000] Initializing CPU#1
[    0.004000] Calibrating delay using timer specific routine..
6383.84 BogoMIPS (lpj=3D12767685)
[    0.004000] CPU: Trace cache: 12K uops, L1 D cache: 16K
[    0.004000] CPU: L2 cache: 1024K
[    0.004000] CPU: Physical Processor ID: 0
[    0.456429] CPU1: Intel(R) Pentium(R) 4 CPU 3.20GHz stepping 01
[    0.456481] checking TSC synchronization [CPU#0 -> CPU#1]: passed.
[    0.460070] Brought up 2 CPUs
[    0.460079] Total of 2 processors activated (12767.81 BogoMIPS).
[    0.460107] CPU0 attaching sched-domain:
[    0.460110]  domain 0: span 0-1 level SIBLING
[    0.460115]   groups: 0 1
[    0.460121]   domain 1: span 0-1 level CPU
[    0.460124]    groups: 0-1
[    0.460131] CPU1 attaching sched-domain:
[    0.460133]  domain 0: span 0-1 level SIBLING
[    0.460136]   groups: 1 0
[    0.460140]   domain 1: span 0-1 level CPU
[    0.460143]    groups: 0-1
[    0.460269] net_namespace: 840 bytes
[    0.460269] Booting paravirtualized kernel on bare hardware
[    0.481238] Time: 19:27:12  Date: 01/07/09
[    0.481281] NET: Registered protocol family 16
[    0.481316] EISA bus registered
[    0.481316] ACPI: bus type pci registered
[    0.481316] PCI: PCI BIOS revision 2.10 entry at 0xfd98d, last bus=3D3
[    0.481316] PCI: Using configuration type 1 for base access
[    0.484678] ACPI: EC: Look up EC in DSDT
[    0.504031] ACPI: Interpreter enabled
[    0.504031] ACPI: (supports S0 S1 S3 S4 S5)
[    0.504031] ACPI: Using IOAPIC for interrupt routing
[    0.548145] ACPI: PCI Root Bridge [PCI0] (0000:00)
[    0.548145] PCI: 0000:00:00.0 reg 10 32bit mmio: [e0000000, efffffff]
[    0.548145] PCI: 0000:00:02.0 reg 10 32bit mmio: [d8000000, dfffffff]
[    0.548145] PCI: 0000:00:02.0 reg 14 32bit mmio: [d0000000, d007ffff]
[    0.548150] PCI: 0000:00:02.0 reg 18 io port: [1800, 1807]
[    0.548251] PCI: 0000:00:1d.0 reg 20 io port: [1820, 183f]
[    0.548306] PCI: 0000:00:1d.1 reg 20 io port: [1840, 185f]
[    0.548360] PCI: 0000:00:1d.2 reg 20 io port: [1860, 187f]
[    0.548413] PCI: 0000:00:1d.3 reg 20 io port: [1880, 189f]
[    0.548475] PCI: 0000:00:1d.7 reg 10 32bit mmio: [d0080000, d00803ff]
[    0.548530] pci 0000:00:1d.7: PME# supported from D0 D3hot D3cold
[    0.548540] pci 0000:00:1d.7: PME# disabled
[    0.548624] pci 0000:00:1f.0: Force enabled HPET at 0xfed00000
[    0.548632] pci 0000:00:1f.0: quirk: region 1000-107f claimed by
ICH4 ACPI/GPIO/TCO
[    0.548640] pci 0000:00:1f.0: quirk: region 1180-11bf claimed by ICH4 GP=
IO
[    0.548664] PCI: 0000:00:1f.1 reg 10 io port: [0, 7]
[    0.548672] PCI: 0000:00:1f.1 reg 14 io port: [0, 3]
[    0.548680] PCI: 0000:00:1f.1 reg 18 io port: [0, 7]
[    0.548687] PCI: 0000:00:1f.1 reg 1c io port: [0, 3]
[    0.548694] PCI: 0000:00:1f.1 reg 20 io port: [1810, 181f]
[    0.548702] PCI: 0000:00:1f.1 reg 24 32bit mmio: [0, 3ff]
[    0.548754] PCI: 0000:00:1f.3 reg 20 io port: [18a0, 18bf]
[    0.548800] PCI: 0000:00:1f.5 reg 10 io port: [1c00, 1cff]
[    0.548808] PCI: 0000:00:1f.5 reg 14 io port: [18c0, 18ff]
[    0.548814] PCI: 0000:00:1f.5 reg 18 32bit mmio: [d0080c00, d0080dff]
[    0.548821] PCI: 0000:00:1f.5 reg 1c 32bit mmio: [d0080800, d00808ff]
[    0.548849] pci 0000:00:1f.5: PME# supported from D0 D3hot D3cold
[    0.548857] pci 0000:00:1f.5: PME# disabled
[    0.548907] PCI: 0000:03:09.0 reg 10 32bit mmio: [d0120000, d0120fff]
[    0.548948] pci 0000:03:09.0: supports D1
[    0.548950] pci 0000:03:09.0: supports D2
[    0.548953] pci 0000:03:09.0: PME# supported from D0 D1 D2 D3hot
[    0.548960] pci 0000:03:09.0: PME# disabled
[    0.548991] PCI: 0000:03:0a.0 reg 10 32bit mmio: [d0121000, d01213ff]
[    0.549034] pci 0000:03:0a.0: supports D1
[    0.549036] pci 0000:03:0a.0: supports D2
[    0.549077] PCI: 0000:03:0b.0 reg 10 32bit mmio: [d0100000, d011ffff]
[    0.549090] PCI: 0000:03:0b.0 reg 18 io port: [2000, 203f]
[    0.549129] pci 0000:03:0b.0: PME# supported from D0 D3hot D3cold
[    0.549137] pci 0000:03:0b.0: PME# disabled
[    0.549165] pci 0000:00:1e.0: transparent bridge
[    0.549173] PCI: bridge 0000:00:1e.0 io port: [2000, 2fff]
[    0.549178] PCI: bridge 0000:00:1e.0 32bit mmio: [d0100000, d01fffff]
[    0.549190] bus 00 -> node 0
[    0.549199] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0._PRT]
[    0.549482] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.SLOT._PRT]
[    0.648221] ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 5 7 9 10 *11 12 14=
 15)
[    0.648410] ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 5 7 *9 10 11 12 14=
 15)
[    0.648588] ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 *5 7 9 10 11 12 14=
 15)
[    0.648765] ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 5 7 9 *10 11 12 14=
 15)
[    0.648950] ACPI: PCI Interrupt Link [LNKE] (IRQs 3 4 5 7 9 10 11
12 14 15) *0, disabled.
[    0.649139] ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 5 7 9 10 *11 12 14=
 15)
[    0.649325] ACPI: PCI Interrupt Link [LNKG] (IRQs 3 4 5 7 9 10 11 12 14 =
*15)
[    0.649511] ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 5 7 *9 10 11 12 14=
 15)
[    0.649615] Linux Plug and Play Support v0.97 (c) Adam Belay
[    0.649615] pnp: PnP ACPI init
[    0.649615] ACPI: bus type pnp registered
[    0.697460] pnp: PnP ACPI: found 15 devices
[    0.697475] ACPI: ACPI bus type pnp unregistered
[    0.697484] PnPBIOS: Disabled by ACPI PNP
[    0.697556] PCI: Using ACPI for IRQ routing
[    0.700052] NET: Registered protocol family 8
[    0.700058] NET: Registered protocol family 20
[    0.700086] NetLabel: Initializing
[    0.700086] NetLabel:  domain hash size =3D 128
[    0.700086] NetLabel:  protocols =3D UNLABELED CIPSOv4
[    0.700094] NetLabel:  unlabeled traffic allowed by default
[    0.700180] hpet clockevent registered
[    0.700186] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
[    0.700196] hpet0: 3 64-bit timers, 14318180 Hz
[    0.701872] tracer: 772 pages allocated for 65536 entries of 48 bytes
[    0.701878]    actual entries 65620
[    0.702050] AppArmor: AppArmor Filesystem Enabled
[    0.702076] ACPI: RTC can wake from S4
[    0.704550] system 00:01: ioport range 0x4d0-0x4d1 has been reserved
[    0.704557] system 00:01: ioport range 0x800-0x87f has been reserved
[    0.704563] system 00:01: ioport range 0x1000-0x107f has been reserved
[    0.704568] system 00:01: ioport range 0x1100-0x111f has been reserved
[    0.704574] system 00:01: ioport range 0x1180-0x11bf has been reserved
[    0.704580] system 00:01: ioport range 0xe000-0xe00f has been reserved
[    0.704585] system 00:01: ioport range 0xfe00-0xfe00 has been reserved
[    0.704591] system 00:01: ioport range 0xfe10-0xfe11 has been reserved
[    0.704597] system 00:01: iomem range 0xfed20000-0xfed8ffff has been res=
erved
[    0.704603] system 00:01: iomem range 0xfed90000-0xfed903ff has been res=
erved
[    0.740142] pci 0000:00:1e.0: PCI bridge, secondary bus 0000:03
[    0.740151] pci 0000:00:1e.0:   IO window: 0x2000-0x2fff
[    0.740160] pci 0000:00:1e.0:   MEM window: 0xd0100000-0xd01fffff
[    0.740168] pci 0000:00:1e.0:   PREFETCH window: disabled
[    0.740188] pci 0000:00:1e.0: setting latency timer to 64
[    0.740194] bus: 00 index 0 io port: [0, ffff]
[    0.740198] bus: 00 index 1 mmio: [0, ffffffff]
[    0.740203] bus: 03 index 0 io port: [2000, 2fff]
[    0.740208] bus: 03 index 1 mmio: [d0100000, d01fffff]
[    0.740212] bus: 03 index 2 mmio: [0, 0]
[    0.740216] bus: 03 index 3 io port: [0, ffff]
[    0.740220] bus: 03 index 4 mmio: [0, ffffffff]
[    0.740236] NET: Registered protocol family 2
[    0.752593] IP route cache hash table entries: 32768 (order: 5, 131072 b=
ytes)
[    0.753025] TCP established hash table entries: 131072 (order: 8,
1048576 bytes)
[    0.753855] TCP bind hash table entries: 65536 (order: 7, 524288 bytes)
[    0.754603] TCP: Hash tables configured (established 131072 bind 65536)
[    0.754609] TCP reno registered
[    0.756681] NET: Registered protocol family 1
[    0.756875] checking if image is initramfs... it is
[    1.200547] Switched to high resolution mode on CPU 1
[    1.204060] Switched to high resolution mode on CPU 0
[    1.400405] Freeing initrd memory: 8017k freed
[    1.400982] Simple Boot Flag at 0x35 set to 0x1
[    1.402385] audit: initializing netlink socket (disabled)
[    1.402414] type=3D2000 audit(1231356432.401:1): initialized
[    1.407576] highmem bounce pool size: 64 pages
[    1.407591] HugeTLB registered 4 MB page size, pre-allocated 0 pages
[    1.411358] VFS: Disk quotas dquot_6.5.1
[    1.411497] Dquot-cache hash table entries: 1024 (order 0, 4096 bytes)
[    1.411668] msgmni has been set to 1753
[    1.411854] io scheduler noop registered
[    1.411860] io scheduler anticipatory registered
[    1.411864] io scheduler deadline registered
[    1.411881] io scheduler cfq registered (default)
[    1.411903] pci 0000:00:02.0: Boot video device
[    1.412683] isapnp: Scanning for PnP cards...
[    1.764368] isapnp: No Plug & Play device found
[    1.823341] Serial: 8250/16550 driver4 ports, IRQ sharing enabled
[    1.823518] serial8250: ttyS0 at I/O 0x3f8 (irq =3D 4) is a 16550A
[    1.823724] serial8250: ttyS1 at I/O 0x2f8 (irq =3D 3) is a 16550A
[    1.824772] 00:0c: ttyS0 at I/O 0x3f8 (irq =3D 4) is a 16550A
[    1.825195] 00:0d: ttyS1 at I/O 0x2f8 (irq =3D 3) is a 16550A
[    1.828442] brd: module loaded
[    1.828568] input: Macintosh mouse button emulation as
/devices/virtual/input/input0
[    1.828793] PNP: PS/2 Controller [PNP0303:KBC,PNP0f13:PSM] at
0x60,0x64 irq 1,12
[    1.830434] serio: i8042 KBD port at 0x60,0x64 irq 1
[    1.830447] serio: i8042 AUX port at 0x60,0x64 irq 12
[    1.833200] mice: PS/2 mouse device common for all mice
[    1.833432] rtc_cmos 00:04: rtc core: registered rtc_cmos as rtc0
[    1.833459] rtc0: alarms up to one month, y3k, hpet irqs
[    1.833690] EISA: Probing bus 0 at eisa.0
[    1.833700] Cannot allocate resource for EISA slot 1
[    1.833706] Cannot allocate resource for EISA slot 2
[    1.833734] EISA: Detected 0 cards.
[    1.833740] cpuidle: using governor ladder
[    1.833744] cpuidle: using governor menu
[    1.834494] TCP cubic registered
[    1.834538] Using IPI No-Shortcut mode
[    1.834873] registered taskstats version 1
[    1.835004]   Magic number: 9:435:495
[    1.835204] rtc_cmos 00:04: setting system clock to 2009-01-07
19:27:13 UTC (1231356433)
[    1.835212] BIOS EDD facility v0.16 2004-Jun-25, 0 devices found
[    1.835216] EDD information not available.
[    1.835747] Freeing unused kernel memory: 424k freed
[    1.835811] Write protecting the kernel text: 2576k
[    1.835850] Write protecting the kernel read-only data: 936k
[    1.852068] input: AT Translated Set 2 keyboard as
/devices/platform/i8042/serio0/input/input1
[    1.917482] vesafb: framebuffer at 0xd8000000, mapped to
0xf8880000, using 10240k, total 32576k
[    1.917496] vesafb: mode is 1280x1024x32, linelength=3D5120, pages=3D5
[    1.917501] vesafb: scrolling: redraw
[    1.917506] vesafb: Truecolor: size=3D8:8:8:8, shift=3D24:16:8:0
[    1.917888] Console: switching to colour frame buffer device 160x64
[    1.985010] fb0: VESA VGA frame buffer device
[    2.223560] fuse init (API version 7.9)
[    2.249267] processor ACPI0007:00: registered as cooling_device0
[    2.249279] ACPI: Processor [CPU0] (supports 8 throttling states)
[    2.249424] processor ACPI0007:01: registered as cooling_device1
[    2.249434] ACPI: Processor [CPU1] (supports 8 throttling states)
[    2.253495] thermal LNXTHERM:01: registered as thermal_zone0
[    2.254682] ACPI: Thermal Zone [THM0] (65 C)
[    2.541640] usbcore: registered new interface driver usbfs
[    2.541687] usbcore: registered new interface driver hub
[    2.554261] usbcore: registered new device driver usb
[    2.560349] USB Universal Host Controller Interface driver v3.0
[    2.560441] uhci_hcd 0000:00:1d.0: PCI INT A -> GSI 16 (level, low) -> I=
RQ 16
[    2.560460] uhci_hcd 0000:00:1d.0: setting latency timer to 64
[    2.560467] uhci_hcd 0000:00:1d.0: UHCI Host Controller
[    2.560564] uhci_hcd 0000:00:1d.0: new USB bus registered, assigned
bus number 1
[    2.560609] uhci_hcd 0000:00:1d.0: irq 16, io base 0x00001820
[    2.560971] usb usb1: configuration #1 chosen from 1 choice
[    2.561025] hub 1-0:1.0: USB hub found
[    2.561041] hub 1-0:1.0: 2 ports detected
[    2.668516] uhci_hcd 0000:00:1d.1: PCI INT B -> GSI 19 (level, low) -> I=
RQ 19
[    2.668536] uhci_hcd 0000:00:1d.1: setting latency timer to 64
[    2.668542] uhci_hcd 0000:00:1d.1: UHCI Host Controller
[    2.668582] uhci_hcd 0000:00:1d.1: new USB bus registered, assigned
bus number 2
[    2.668623] uhci_hcd 0000:00:1d.1: irq 19, io base 0x00001840
[    2.668787] usb usb2: configuration #1 chosen from 1 choice
[    2.668830] hub 2-0:1.0: USB hub found
[    2.668845] hub 2-0:1.0: 2 ports detected
[    2.772482] uhci_hcd 0000:00:1d.2: PCI INT C -> GSI 18 (level, low) -> I=
RQ 18
[    2.772500] uhci_hcd 0000:00:1d.2: setting latency timer to 64
[    2.772507] uhci_hcd 0000:00:1d.2: UHCI Host Controller
[    2.772555] uhci_hcd 0000:00:1d.2: new USB bus registered, assigned
bus number 3
[    2.772596] uhci_hcd 0000:00:1d.2: irq 18, io base 0x00001860
[    2.772763] usb usb3: configuration #1 chosen from 1 choice
[    2.772814] hub 3-0:1.0: USB hub found
[    2.772828] hub 3-0:1.0: 2 ports detected
[    2.876494] uhci_hcd 0000:00:1d.3: PCI INT A -> GSI 16 (level, low) -> I=
RQ 16
[    2.876514] uhci_hcd 0000:00:1d.3: setting latency timer to 64
[    2.876521] uhci_hcd 0000:00:1d.3: UHCI Host Controller
[    2.876569] uhci_hcd 0000:00:1d.3: new USB bus registered, assigned
bus number 4
[    2.876601] uhci_hcd 0000:00:1d.3: irq 16, io base 0x00001880
[    2.876776] usb usb4: configuration #1 chosen from 1 choice
[    2.876826] hub 4-0:1.0: USB hub found
[    2.876840] hub 4-0:1.0: 2 ports detected
[    2.921209] Intel(R) PRO/1000 Network Driver - version 7.3.20-k3-NAPI
[    2.921220] Copyright (c) 1999-2006 Intel Corporation.
[    2.965570] No dock devices found.
[    2.980654] ehci_hcd 0000:00:1d.7: PCI INT D -> GSI 23 (level, low) -> I=
RQ 23
[    2.980685] ehci_hcd 0000:00:1d.7: setting latency timer to 64
[    2.980694] ehci_hcd 0000:00:1d.7: EHCI Host Controller
[    2.980750] ehci_hcd 0000:00:1d.7: new USB bus registered, assigned
bus number 5
[    2.984689] ehci_hcd 0000:00:1d.7: debug port 1
[    2.984704] ehci_hcd 0000:00:1d.7: cache line size of 128 is not support=
ed
[    2.984733] ehci_hcd 0000:00:1d.7: irq 23, io mem 0xd0080000
[    3.000112] ehci_hcd 0000:00:1d.7: USB 2.0 started, EHCI 1.00,
driver 10 Dec 2004
[    3.000516] usb usb5: configuration #1 chosen from 1 choice
[    3.000578] hub 5-0:1.0: USB hub found
[    3.000598] hub 5-0:1.0: 8 ports detected
[    3.060533] SCSI subsystem initialized
[    3.148446] libata version 3.00 loaded.
[    3.211399] ohci1394 0000:03:09.0: PCI INT A -> GSI 21 (level, low) -> I=
RQ 21
[    3.263271] ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=3D[21]
MMIO=3D[d0120000-d01207ff]  Max Packet=3D[2048]  IR/IT contexts=3D[4/4]
[    3.270374] pata_acpi 0000:00:1f.1: enabling device (0005 -> 0007)
[    3.270390] pata_acpi 0000:00:1f.1: PCI INT A -> GSI 18 (level,
low) -> IRQ 18
[    3.270454] pata_acpi 0000:00:1f.1: setting latency timer to 64
[    3.270480] pata_acpi 0000:00:1f.1: PCI INT A disabled
[    3.270828] e1000 0000:03:0b.0: PCI INT A -> GSI 16 (level, low) -> IRQ =
16
[    3.369104] usb 5-5: new high speed USB device using ehci_hcd and addres=
s 2
[    3.632395] e1000: 0000:03:0b.0: e1000_probe: (PCI:33MHz:32-bit)
00:0d:60:e8:3d:cc
[    3.705656] usb 5-5: configuration #1 chosen from 1 choice
[    3.719377] usbcore: registered new interface driver libusual
[    3.730558] Initializing USB Mass Storage driver...
[    3.731144] scsi0 : SCSI emulation for USB Mass Storage devices
[    3.732077] usbcore: registered new interface driver usb-storage
[    3.732087] USB Mass Storage support registered.
[    3.732304] usb-storage: device found at 2
[    3.732309] usb-storage: waiting for device to settle before scanning
[    3.931455] e1000: eth0: e1000_probe: Intel(R) PRO/1000 Network Connecti=
on
[    3.937573] ata_piix 0000:00:1f.1: version 2.12
[    3.937599] ata_piix 0000:00:1f.1: PCI INT A -> GSI 18 (level, low) -> I=
RQ 18
[    3.937678] ata_piix 0000:00:1f.1: setting latency timer to 64
[    3.937985] scsi1 : ata_piix
[    3.938964] scsi2 : ata_piix
[    3.940972] ata1: PATA max UDMA/100 cmd 0x1f0 ctl 0x3f6 bmdma 0x1810 irq=
 14
[    3.940977] ata2: PATA max UDMA/100 cmd 0x170 ctl 0x376 bmdma 0x1818 irq=
 15
[    4.124284] ata1.00: HPA unlocked: 78156288 -> 78165360, native 78165360
[    4.124292] ata1.00: ATA-5: WDC WD400BB-23DEA0, 05.03E05, max UDMA/100
[    4.124296] ata1.00: 78165360 sectors, multi 16: LBA
[    4.124515] ata1.01: ATA-8: Hitachi HDP725032GLAT80, GM3OA42A, max UDMA/=
133
[    4.124520] ata1.01: 625142448 sectors, multi 16: LBA48
[    4.141321] ata1.00: configured for UDMA/100
[    4.156423] ata1.01: configured for UDMA/100
[    4.156478] ata2: port disabled. ignoring.
[    4.156649] scsi 1:0:0:0: Direct-Access     ATA      WDC
WD400BB-23DE 05.0 PQ: 0 ANSI: 5
[    4.156942] scsi 1:0:0:0: Attached scsi generic sg0 type 0
[    4.157074] scsi 1:0:1:0: Direct-Access     ATA      Hitachi
HDP72503 GM3O PQ: 0 ANSI: 5
[    4.157198] scsi 1:0:1:0: Attached scsi generic sg1 type 0
[    4.189372] Driver 'sd' needs updating - please use bus_type methods
[    4.189565] sd 1:0:0:0: [sda] 78165360 512-byte hardware sectors (40021 =
MB)
[    4.189605] sd 1:0:0:0: [sda] Write Protect is off
[    4.189610] sd 1:0:0:0: [sda] Mode Sense: 00 3a 00 00
[    4.189672] sd 1:0:0:0: [sda] Write cache: enabled, read cache:
enabled, doesn't support DPO or FUA
[    4.189801] sd 1:0:0:0: [sda] 78165360 512-byte hardware sectors (40021 =
MB)
[    4.189836] sd 1:0:0:0: [sda] Write Protect is off
[    4.189842] sd 1:0:0:0: [sda] Mode Sense: 00 3a 00 00
[    4.189904] sd 1:0:0:0: [sda] Write cache: enabled, read cache:
enabled, doesn't support DPO or FUA
[    4.189913]  sda: sda1 sda2 < sda5 sda6 sda7 sda8 >
[    4.265069] sd 1:0:0:0: [sda] Attached SCSI disk
[    4.265215] sd 1:0:1:0: [sdb] 625142448 512-byte hardware sectors (32007=
3 MB)
[    4.265246] sd 1:0:1:0: [sdb] Write Protect is off
[    4.265250] sd 1:0:1:0: [sdb] Mode Sense: 00 3a 00 00
[    4.265301] sd 1:0:1:0: [sdb] Write cache: enabled, read cache:
enabled, doesn't support DPO or FUA
[    4.265395] sd 1:0:1:0: [sdb] 625142448 512-byte hardware sectors (32007=
3 MB)
[    4.265422] sd 1:0:1:0: [sdb] Write Protect is off
[    4.265426] sd 1:0:1:0: [sdb] Mode Sense: 00 3a 00 00
[    4.265476] sd 1:0:1:0: [sdb] Write cache: enabled, read cache:
enabled, doesn't support DPO or FUA
[    4.265481]  sdb: sdb1
[    4.278111] sd 1:0:1:0: [sdb] Attached SCSI disk
[    4.541015] ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00004c01000000=
36]
[    4.772786] PM: Starting manual resume from disk
[    4.772794] PM: Resume from partition 8:7
[    4.772796] PM: Checking hibernation image.
[    4.772986] PM: Resume from disk failed.
[    4.824157] kjournald starting.  Commit interval 5 seconds
[    4.824184] EXT3-fs: mounted filesystem with ordered data mode.
[    8.728295] usb-storage: device scan complete
[    8.731253] scsi 0:0:0:0: CD-ROM            HL-DT-ST DVDRAM
GSA-H12L  VL02 PQ: 0 ANSI: 0
[    8.732076] scsi 0:0:0:0: Attached scsi generic sg2 type 5
[   11.721673] udevd version 124 started
[   12.410366] Linux agpgart interface v0.103
[   12.476858] agpgart-intel 0000:00:00.0: Intel 865 Chipset
[   12.477350] agpgart-intel 0000:00:00.0: detected 32636K stolen memory
[   12.505059] agpgart-intel 0000:00:00.0: AGP aperture is 128M @ 0xd8000000
[   12.585868] pci_hotplug: PCI Hot Plug PCI Core version: 0.5
[   12.640377] intel_rng: Firmware space is locked read-only. If you can't =
or
[   12.640381] intel_rng: don't want to disable this in firmware setup, and=
 if
[   12.640384] intel_rng: you are certain that your system has a functional
[   12.640386] intel_rng: RNG, try using the 'no_fwh_detect' option.
[   12.667056] shpchp: Standard Hot Plug PCI Controller Driver version: 0.4
[   12.733849] iTCO_vendor_support: vendor-support=3D0
[   12.737111] iTCO_wdt: Intel TCO WatchDog Timer Driver v1.03 (30-Apr-2008)
[   12.737294] iTCO_wdt: Found a ICH5 or ICH5R TCO device (Version=3D1,
TCOBASE=3D0x1060)
[   12.737530] iTCO_wdt: initialized. heartbeat=3D30 sec (nowayout=3D0)
[   12.801468] input: PC Speaker as /devices/platform/pcspkr/input/input2
[   12.817655] input: Power Button (FF) as
/devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
[   12.845065] ACPI: Power Button (FF) [PWRF]
[   12.845284] input: Power Button (CM) as
/devices/LNXSYSTM:00/device:00/PNP0A03:00/PNP0C0C:00/input/input4
[   12.877055] ACPI: Power Button (CM) [PWRB]
[   13.849846] Linux video capture interface: v2.00
[   14.054462] saa7130/34: v4l2 driver version 0.2.14 loaded
[   14.054537] saa7134 0000:03:0a.0: PCI INT A -> GSI 22 (level, low) -> IR=
Q 22
[   14.054547] saa7134[0]: found at 0000:03:0a.0, rev: 1, irq: 22,
latency: 132, mmio: 0xd0121000
[   14.054559] saa7134[0]: subsystem: 5168:0138, board: LifeView
FlyVIDEO3000 [card=3D2,autodetected]
[   14.054573] saa7134[0]: board init: gpio is 39000
[   14.054578] saa7134[0]: there are different flyvideo cards with
different tuners
[   14.054581] saa7134[0]: out there, you might have to use the
tuner=3D<nr> insmod
[   14.054583] saa7134[0]: option to override the default value.
[   14.056373] input: saa7134 IR (LifeView FlyVIDEO30 as
/devices/pci0000:00/0000:00:1e.0/0000:03:0a.0/input/input5
[   14.119852] input: ImPS/2 Generic Wheel Mouse as
/devices/platform/i8042/serio1/input/input6
[   14.234009] saa7134[0]: i2c eeprom 00: 68 51 38 01 10 28 ff ff ff
ff ff ff ff ff ff ff
[   14.234038] saa7134[0]: i2c eeprom 10: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234062] saa7134[0]: i2c eeprom 20: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234086] saa7134[0]: i2c eeprom 30: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234109] saa7134[0]: i2c eeprom 40: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234132] saa7134[0]: i2c eeprom 50: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234156] saa7134[0]: i2c eeprom 60: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234179] saa7134[0]: i2c eeprom 70: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234202] saa7134[0]: i2c eeprom 80: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234225] saa7134[0]: i2c eeprom 90: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234248] saa7134[0]: i2c eeprom a0: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234271] saa7134[0]: i2c eeprom b0: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234294] saa7134[0]: i2c eeprom c0: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234317] saa7134[0]: i2c eeprom d0: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234339] saa7134[0]: i2c eeprom e0: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.234364] saa7134[0]: i2c eeprom f0: ff ff ff ff ff ff ff ff ff
ff ff ff ff ff ff ff
[   14.432096] tuner' 0-0061: chip found @ 0xc2 (saa7134[0])
[   14.571098] parport_pc 00:0e: reported by Plug and Play ACPI
[   14.571154] parport0: PC-style at 0x378 (0x778), irq 7, dma 3
[PCSPP,TRISTATE,COMPAT,ECP,DMA]
[   14.748238] tuner-simple 0-0061: creating new instance
[   14.748249] tuner-simple 0-0061: type set to 5 (Philips PAL_BG
(FI1216 and compatibles))
[   14.774351] saa7134[0]: registered device video0 [v4l2]
[   14.774445] saa7134[0]: registered device vbi0
[   14.774510] saa7134[0]: registered device radio0
[   14.785099] Intel ICH 0000:00:1f.5: PCI INT B -> GSI 17 (level,
low) -> IRQ 17
[   14.785147] Intel ICH 0000:00:1f.5: setting latency timer to 64
[   14.820155] saa7134 ALSA driver for DMA sound loaded
[   14.821510] saa7134[0]/alsa: saa7134[0] at 0xd0121000 irq 22
registered as card -2
[   14.864295] Driver 'sr' needs updating - please use bus_type methods
[   14.883013] sr0: scsi3-mmc drive: 48x/48x writer dvd-ram cd/rw
xa/form2 cdda tray
[   14.883026] Uniform CD-ROM driver Revision: 3.20
[   14.883222] sr 0:0:0:0: Attached scsi CD-ROM sr0
[   15.205046] intel8x0_measure_ac97_clock: measured 54785 usecs
[   15.205054] intel8x0: clocking to 48000
[   17.654591] loop: module loaded
[   17.683173] lp0: using parport0 (interrupt-driven).
[   17.743198] ieee1394: raw1394: /dev/raw1394 device initialized
[   17.774159] smsc47m1: Found SMSC LPC47M292
[   18.017603] Adding 1951856k swap on /dev/sda7.  Priority:-1
extents:1 across:1951856k
[   18.631261] EXT3 FS on sda8, internal journal
[   19.634351] kjournald starting.  Commit interval 5 seconds
[   19.635549] EXT3 FS on sdb1, internal journal
[   19.635556] EXT3-fs: mounted filesystem with ordered data mode.
[   20.017716] type=3D1505 audit(1231352851.547:2):
operation=3D"profile_load" name=3D"/usr/share/gdm/guest-session/Xsession"
name2=3D"default" pid=3D4181
[   20.220477] type=3D1505 audit(1231352851.751:3):
operation=3D"profile_load" name=3D"/usr/lib/cups/backend/cups-pdf"
name2=3D"default" pid=3D4186
[   20.220844] type=3D1505 audit(1231352851.751:4):
operation=3D"profile_load" name=3D"/usr/sbin/cupsd" name2=3D"default"
pid=3D4186
[   20.273421] type=3D1505 audit(1231352851.803:5):
operation=3D"profile_load" name=3D"/usr/sbin/mysqld" name2=3D"default"
pid=3D4190
[   20.457990] ip_tables: (C) 2000-2006 Netfilter Core Team
[   20.883630] RPC: Registered udp transport module.
[   20.883637] RPC: Registered tcp transport module.
[   22.055147] ACPI: WMI: Mapper loaded
[   23.315844] warning: `avahi-daemon' uses 32-bit capabilities
(legacy support in use)
[   23.523645] NET: Registered protocol family 10
[   23.526444] lo: Disabled Privacy Extensions
[   26.345823] IBM machine detected. Enabling interrupts during APM calls.
[   26.345833] apm: BIOS version 1.2 Flags 0x03 (Driver version 1.16ac)
[   26.345836] apm: disabled - APM is not SMP safe.
[   26.703314] ppdev: user-space parallel port driver
[   28.921696] Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
[   29.049439] NFSD: Using /var/lib/nfs/v4recovery as the NFSv4 state
recovery directory
[   29.061514] NFSD: starting 90-second grace period
[   36.784132] Bluetooth: Core ver 2.13
[   36.784897] NET: Registered protocol family 31
[   36.784903] Bluetooth: HCI device and connection manager initialized
[   36.784934] Bluetooth: HCI socket layer initialized
[   36.802773] Bluetooth: L2CAP ver 2.11
[   36.802781] Bluetooth: L2CAP socket layer initialized
[   36.817540] Bluetooth: SCO (Voice Link) ver 0.6
[   36.817548] Bluetooth: SCO socket layer initialized
[   36.830305] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   36.830312] Bluetooth: BNEP filters: protocol multicast
[   36.852955] Bridge firewalling registered
[   36.853513] pan0: Dropping NETIF_F_UFO since no NETIF_F_HW_CSUM feature.
[   36.922479] Bluetooth: RFCOMM socket layer initialized
[   36.924153] Bluetooth: RFCOMM TTY layer initialized
[   36.924168] Bluetooth: RFCOMM ver 1.10
[   40.124543] [drm] Initialized drm 1.1.0 20060810
[   40.134201] pci 0000:00:02.0: PCI INT A -> GSI 16 (level, low) -> IRQ 16
[   40.134214] pci 0000:00:02.0: setting latency timer to 64
[   40.134523] [drm] Initialized i915 1.6.0 20060119 on minor 0
[   41.089606] ADDRCONF(NETDEV_UP): eth0: link is not ready
[   41.094083] e1000: eth0: e1000_watchdog: NIC Link is Up 100 Mbps
Full Duplex, Flow Control: RX/TX
[   41.094413] ADDRCONF(NETDEV_CHANGE): eth0: link becomes ready
[   41.457789] NET: Registered protocol family 17
[   51.772008] eth0: no IPv6 routers present
[ 2174.233686] ieee1394: Node added: ID:BUS[0-00:1023]  GUID[008045801117b9=
7c]
[ 2174.233857] ieee1394: Node changed: 0-00:1023 -> 0-01:1023
[ 2174.308848] NOTE: The dv1394 driver is unsupported and may be
removed in a future Linux release. Use raw1394 instead.
[ 2327.816309] ppdev0: registered pardevice
[ 2327.864312] ppdev0: unregistered pardevice
[ 2328.220547] ppdev0: registered pardevice
[ 2328.268437] ppdev0: unregistered pardevice
[ 2328.368262] ppdev0: registered pardevice
[ 2328.417047] ppdev0: unregistered pardevice
[ 4122.326936] dvgrab[8663]: segfault at afd3c010 ip 080713ea sp
bfe66044 error 4 in dvgrab[8048000+3f000]
[ 4859.320147] ieee1394: Node changed: 0-01:1023 -> 0-00:1023
[ 4859.320163] ieee1394: Node suspended: ID:BUS[0-00:1023]
GUID[008045801117b97c]

I have entered this bug on lauchpad, but until now there is no action
done on lauchpad. The Bug with ID #313009 is unassigned there for six
days :-((.


I hope we will find the bug.
If you need more Information please feel free to contact me by email.

Happy new year!!

from Berlin/Germany
Mathias

----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-12 22:08

Message:
Hi Dan,

I catch this CAT.



As I believe for a while this problem is a kernel problem.



Today I read the changelog starting with version 2.6.18. I read that a lot
was changed in the ieee1394 subsystem. So I searched for a debian version
2.6.18 and get linux-image-2.6.18-6-686_2.6.18.dfsg.1-23etch1_i386.deb

With this version everything works fine!!!!!!!!!!!!!!!!!!!!!!!!!


mathias2@ibm:~$ dvgrab tt
Found AV/C device with GUID 0x008045801117b97c
Warning: Cannot set RR-scheduler
Warning: Cannot disable swapping
Capture Started
"tt001.dv":    11.40 MiB 83 frames timecode 00:02:07.13 date 2008.12.24
17:22:21
Capture Stopped

mathias2@ibm:~$ uname -a
Linux ibm 2.6.18-6-686 #1 SMP Fri Dec 12 16:48:28 UTC 2008 i686 GNU/Linux

No "send-oops" or something bad. I see in the 2.6.29-rc1 a lot of changes
to the firewire subsystem.


Will you contact the kernel Maintainer????



My camera is a S100 device.
I guess it may be my NV-MX500EG can only communicate at S100 speed.

I found in the changelog of version 2.6.23:

commit f1397490017e337446c6a8b0562b584679a604a6
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sun Jun 10 21:31:36 2007 +0200

   firewire: support S100B...S400B and link slower than PHY

   Use a speed probe to determine the speed over 1394b buses and of nodes
   which report a link speed less than their PHY speed.

   Log the effective maximum speed of newly created nodes in dmesg.

   Also, read the config ROM (except bus info block) at the maximum speed
   rather than S100.  This isn't a real optimization though because we
   still only use quadlet read requests for the entire ROM.

   The patch also adds support for S1600 and S3200, although such
hardware
   does not exist yet.

   Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
   Signed-off-by: Kristian H=C3=B8gsberg <krh@redhat.com>

That means if this appears also to non 1394b -- that commands are send
with phy speed. If the camera can not handle S400 -- the commands didn' t
have any result (no AVC).

I got today an Panasonic NV-GS300 it works fine with kernel 2.6.18 and the
Ubuntu kernel 2.6.27-9-generic.

mathias2@ibm:~$ dvgrab tt
Found AV/C device with GUID 0x008045803163758f
Warning: Cannot set RR-scheduler
Warning: Cannot disable swapping
Capture Started
^C"tt003.dv":    13.60 MiB 99 frames timecode 00:16:19.07 date 2008.12.24
17:14:51
Capture Stopped



The maintainers of the firewiresystem I found:

FIREWIRE SUBSYSTEM (drivers/firewire, <linux/firewire*.h>)
P:      Kristian Hoegsberg, Stefan Richter
M:      krh@redhat.com, stefanr@s5r6.in-berlin.de
L:      linux1394-devel@lists.sourceforge.net
W:      http://www.linux1394.org/
T:      git kernel.org:/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
S:      Maintained

If Stefan Richter live in Berlin we can meet to test this THING.

So long Mathias





----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-10 23:45

Message:
Hi Dan,

I compiled these libs an dvgrab 3.2 under Ubuntu
libavc1394-0.5.3.tar.gz
libdv-1.0.0.tar.gz
libiec61883-1.1.0.tar.gz
libraw1394-2.0.0.tar.gz

But nothing changed.

Then I checked again under dynebolic. everything works fine. Kernel is
2.6.18-ck1 I found some logs while working:

in /var/log/meJan 10 22:37:33 (none) syslog.notice logger:  .  updating
existing windowmaker dock
Jan 10 22:37:45 (none) user.notice ieee1394.agent[8214]: ... no drivers
for IEEE1394 product 0x/0x/0x
Jan 10 22:37:45 (none) user.notice ieee1394.agent[8220]: ... no drivers
for IEEE1394 product 0x/0x/0x


Here the output from dvgrab:
[d:b] /mnt/hd2/1/test #dvgrab -f dv2 --opendml ttt
22:44
Found AV/C device with GUID 0x008045801117b97c
Capture Started
"ttt001.avi":    25.44 MB 175 frames timecode 00:02:17.20 date 2008.12.24
17:22:51
Capture Stopped

Everything  is fine.

I think next I give Suse 11.1 a try, to check  if there is something
wrong.

So  long
Mathias






----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-09 23:27

Message:
Hi Dan,
I will take a look at libavc1394. I think I try to compile libavc1394 and
libiec61883 by myself, to have a clean state. There I found an open bug in
the libavc1394 tracker with ID 1613303. Is this fixed in the SVN.

I try to get a firewire controller. Is one with a cheap VIA-chipset ok?

I agree that the combination of software and hardware may cause the
problem. I=B4m sure that we catch the cat.
I=B4m organizing more camcorder to test. This and the firewirecard takes
some days.

I think about to give suse 11.1 a try, because the versions looks very
current.

I will do a try on the blue box with the live cd.

So long Mathias

----------------------------------------------------------------------

Comment By: Dan Dennedy (ddennedy)
Date: 2009-01-09 02:26

Message:
The send oops comes from libavc1394. It happens when raw1394_write returns
an error. You could locate that code in libavc1394/avc1394_simple.c and
change it to 'perror("send oops")' to try to get more information.

There is a possibility to sniff the firewire bus, but it requires a
special pcilynx non-OHCI adapater and special software called nosy:
http://bitplanet.net/nosy/
I do not recommend going down that avenue. If you recompile the kernel,
you can enable a verbose logging option for ieee1394.

Anyways, this is quite baffling and seems to be a problem specific to your
combination of camera, machine, Ubuntu 7 or 8, and IEEE 1394 asynchronous
protocol. Do you agree? It works fine if you just change camera to the
NV-GS400. It works fine if you just change the OS to Dynebolic. The IEEE
1394 isochronous protocol (provides the DV stream) works. Here are a couple
more basic tests:
1) Boot the blue machine into Ubuntu live CD, apt-get dvgrab, and test.
2) Change the firewire adapter in the black machine.


----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-09 00:52

Message:
Hi Dan,

inspired by my mistake I also checked the 7.10 realtimekernel but nothig
changed.

Can you tell me where the "send oops" comes from?


mathias2@ibm:~$ dvgrab tt
send oops
send oops
send oops
send oops
send oops
send oops
send oops
rom1394_0 warning: read failed: 0x0000fffff000040c
Found AV/C device with GUID 0xa837b5bf1117b97c
Warning: Cannot set RR-scheduler
Warning: Cannot disable swapping
send oops
""     0.00 MiB 0 frames
Capture Stopped
Error: no DV

mathias2@ibm:~$ uname -a
Linux ibm 2.6.22-16-rt #1 SMP PREEMPT RT Mon Nov 24 21:03:25 GMT 2008 i686
GNU/Linux
mathias2@ibm:~$

So long Mathias

----------------------------------------------------------------------

Comment By: Nobody/Anonymous (nobody)
Date: 2009-01-09 00:28

Message:
Hi Dan,

my mistake it was the kernel from 8.04
Linux ibm 2.6.24-22-rt #1 SMP PREEMPT RT Mon Nov 24 20:47:19 UTC 2008 i686
GNU/Linux

Everything the same

:-(((

So long  Mathias


----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-09 00:19

Message:
Hi Dan,

I compiled version 1.5 with LDFLAGS =3D -static on Suse 8.1 and it didn't
work on the f. Ubuntu.
Here the output:

 ./dvgrab tt
ieee1394io.cc:418: In function "virtual bool
raw1394Reader::StartReceive()": "raw1394_start_iso_rcv( handle, channel )"
evaluated to -1005
^Csend oops
""     0.00 MB 0 frames

Capture Stopped

Error: no DV

mathias2@ibm:~/dvgrab/dv-grab-1.5$ ./dvgrab tt
send oops
^C
mathias2@ibm:~/dvgrab/dv-grab-1.5$ ./dvgrab --dv1394
send oops
^C
mathias2@ibm:~/dvgrab/dv-grab-1.5$ sudo modprobe dv1394
mathias2@ibm:~/dvgrab/dv-grab-1.5$ ./dvgrab --dv1394
send oops
^C
mathias2@ibm:~/dvgrab/dv-grab-1.5$ ./dvgrab tt
send oops
^C

Can there something with the raw1394 kernel module ??

Here it is:

http://www.ubuntu-forum.org/showthread.php?s=3Da2e120c0a960ac108db4f91835b8=
3ac6&t=3D474756&highlight=3DSAA7133%2FSAA7135

Now I will try with the rt-Kernel from Ubuntu 7.10.

So long Mathias

----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-08 23:55

Message:
Hi Dan,
the captured video looks ok.
If I  say "AVC did not work", the camera does nothing if I pressed the
play or ff button in kino or start dvgrab.

Is there a possibility for sniffing on the  ieee1394 bus to see what is
transmitted, as I did it at work with ethereal for ethernet?

Now I try to compile version 1.5 of dvgrab static and give it a try under
ubuntu.

Is it possible to talk by phone? You can mail me your number if you like.
So I can call you. My TZ is Berlin/Germany MEZ.

So long Mathias


----------------------------------------------------------------------

Comment By: Dan Dennedy (ddennedy)
Date: 2009-01-08 22:47

Message:
You claimed in the last response a couple of times that AVC does not work.
However, when I look at the logs for dvcont status and timecode, it does
appear to be working as it does report a valid timecode and transport
state. It just looks like it is not working well. In the case of status and
timecode in the apps, these are continually issued and reported when
successful, but a command like Play gets sent with an assumption that it
works (I believe for 99% of users it works >99% of the time). In your case,
more than likely it fails.

I do not know why it is working so poorly for you. I feel stuck.
Do the captured videos look OK?

----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-08 22:26

Message:
Hello Dan,

thank you for the link, I searched a bit more in the new design of sf  and
found it.

a.)
I have tested with kino 1.3.0 from the ubuntu 8.10 repo (/usr/bin/kino)
and with 1.3.2 from sf.net (/usr/local/bin/kino). Capturing works with
manual control with the playback button on the panasonic camera. AVC did
not work with any of these both Versions.
The log are
log-kino-1.3.0.text
log-kino-1.3.2.text

I hope it is what you want. If not tell me please.


b.)
I did a "dvgrab tt" and in an other terminal ' while true; do dvcont
status; sleep 0.5; done' .

The log is: dvcont-while-capturing-with-dvgrab.text

c.)
I did some dvcont with the version 0.3.0 and always I got timeout

The log is: dvcont-0.3.0-log.text

d.)
I did some verbose testing with dvcont from Ubuntu 8.10 (dvcont version
0.4). The camera did not respond to  the avc requests. Now I compiled the
0.5.3 from sf.net and the results looks the same.

The log is: dvcont-test-log.text

Next I upload the logs

So long Mathias





----------------------------------------------------------------------

Comment By: Dan Dennedy (ddennedy)
Date: 2009-01-08 18:38

Message:
Mathias, I was just reviewing dvgrab code with respect to AV/C, and I see
something potentially a problem. Can you test with Kino on your black IBM
box when you get a chance?

here is the link to avc1394 0.3.0:
https://sourceforge.net/project/showfiles.php?group_id=3D26875&package_id=
=3D18568&release_id=3D48286

----------------------------------------------------------------------

Comment By: Mathias Beilstein (mbeilstein)
Date: 2009-01-08 15:00

Message:
Hello Dan,

now at work I can only answer some of your questions:

for 1.) Yes it is an AVC problem. This happens on my black IBM-box.
for 2.) I=B4m to stupid to find the 0.3.0 version of libavc1394 at sf.net.
Only 0.5.3 is for downloading. (I like the old sf.net, the new one I can=B4t
well handle) Did you have a download link?
for 3.) The Version 1.5 of dvgrab runs on my blue box under SuSE 8.1 and
kernel 2.4.33pre1.
for 4.) You=B4re right I disconnect the camera from the black box and
plugged in on the blue Box for capturing.

Many thanks for working with me on this problem

Mathias

----------------------------------------------------------------------

Comment By: Dan Dennedy (ddennedy)
Date: 2009-01-07 22:17

Message:
It works for me on a few different machines and devices, and there is not a
general trend with people reporting this problem (and they would report
something grotesque like this). However, I am not closing it yet because it
obviously does not work for you and you have supplied much data and did a
fair amount of investigation yourself.

Let's look at a couple of key points that you raise:

1.) It is an AVC problem. That should mean that using the dvgrab 3.x
--noavc option with manual control works fine. Please confirm. Also, does
the dvcont command supplied with Ubuntu work reliably? How about when you
run ' while true; do dvcont status; sleep 0.5; done' while capturing?

2.) dynebolic with libavc1394 version 0.3.0 works fine, and the latest
version of libavc1394 with Ubuntu is 0.5.3. I suppose there could be a
regression somewhere in libavc1394. If the dvcont test in 1) shows
problems, maybe you can build the 0.3.0 libavc1394 tarball (you do not need
to install it) and run the same test with the dvcont it builds.

3.) "The first version that works fine for me with this camera was dvgrab
1.5." I don't know what to make of that. Do you mean it is the latest
version that works fine on Ubuntu?

4.) Your dmesg shows a Node Suspended at the end. Did you turn off the
camera or unplug it, or did the device go "offline" on its own for some
mysterious reason?


----------------------------------------------------------------------

You can respond by visiting:
https://sourceforge.net/tracker/?func=3Ddetail&atid=3D114103&aid=3D2492640&=
group_id=3D14103



--=20
+-DRD-+



