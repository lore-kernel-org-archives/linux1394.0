Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <1FC14574-EBB9-11D8-B6C1-000393CEEFF6@lc475.net>
From: Michel DEPEIGE <michel.depeige@lc475.net>
Subject: PROBLEM: SBP-2 driver doesn't wait drives to be detected for md driver
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 11 10:32:15 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

PROBLEM: SBP-2 driver doesn't wait drives to be detected with md

My config is a bit strange so :
(i don't speak english that well, i'm sorry for that)

- hda is 171 Mb drive, with /boot and lilo.
- hdd is an old 20 Gb drive, wich is dying
- kernel 2.6.7 compiled with .tgz from kernel.org, no patches, md, 
firewire, SBP-2 are hard compiled (not modules)

I own two 80 Gb FireWire disks.
Raid-1 arrays on them, FS type are "Linux raid autodetect" (FD).
I moved hdd on this raid.

i'm trying to boot on the first raid-1 (md0) array on these two 
firewire disks, but i get kernel panic, see the dmesg below


---- START OF DMESG ----

Linux version 2.6.7 (demik@BlueBox) (version gcc 3.3.4 (Debian 
1:3.3.4-3)) #1 Tue Aug 3 22:44:58 CEST 2004
BIOS-provided physical RAM map:
  BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
  BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
  BIOS-e820: 00000000000e0000 - 0000000000100000 (reserved)
  BIOS-e820: 0000000000100000 - 000000000c000000 (usable)
  BIOS-e820: 00000000fffe0000 - 0000000100000000 (reserved)
192MB LOWMEM available.
On node 0 totalpages: 49152
   DMA zone: 4096 pages, LIFO batch:1
   Normal zone: 45056 pages, LIFO batch:11
   HighMem zone: 0 pages, LIFO batch:1
DMI not present.
ACPI: Unable to locate RSDP
Built 1 zonelists
Kernel command line: BOOT_IMAGE=DEB ro root=1641 2.6.7-1
Unknown boot option `2.6.7-1': ignoring
Initializing CPU#0
PID hash table entries: 1024 (order 10: 8192 bytes)
Detected 232.732 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x25
Memory: 191636k/196608k available (1622k kernel code, 4300k reserved, 
676k data, 208k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor 
mode... Ok.
Calibrating delay loop... 457.72 BogoMIPS
Security Scaffold v1.0.0 initialized
Dentry cache hash table entries: 32768 (order: 5, 131072 bytes)
Inode-cache hash table entries: 16384 (order: 4, 65536 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU:     After generic identify, caps: 008001bf 008005bf 00000000 
00000000
CPU:     After vendor identify, caps: 008001bf 008005bf 00000000 
00000000
Enabling old style K6 write allocation for 192 Mb
CPU: L1 I Cache: 32K (32 bytes/line), D cache 32K (32 bytes/line)
CPU:     After all inits, caps: 008001bf 008005bf 00000000 00000000
CPU: AMD-K6tm w/ multimedia extensions stepping 02
Checking 'hlt' instruction... OK.
NET: Registered protocol family 16
EISA bus registered
PCI: PCI BIOS revision 2.10 entry at 0xfd9ac, last bus=7
PCI: Using configuration type 1
mtrr: v2.0 (20020519)
Linux Plug and Play Support v0.97 (c) Adam Belay
pnp: the driver 'system' has been registered
SCSI subsystem initialized
PCI: Probing PCI hardware
PCI: Probing PCI hardware (bus 00)
VFS: Disk quotas dquot_6.5.1
Dquot-cache hash table entries: 1024 (order 0, 4096 bytes)
Initializing Cryptographic API
Limiting direct PCI/PCI transfers.
Activating ISA DMA hang workarounds.
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with 
idebus=xx
PIIX3: IDE controller at PCI slot 0000:00:01.1
PIIX3: chipset revision 0
PIIX3: not 100% native mode: will probe irqs later
     ide0: BM-DMA at 0xfff0-0xfff7, BIOS settings: hda:pio, hdb:pio
     ide1: BM-DMA at 0xfff8-0xffff, BIOS settings: hdc:pio, hdd:pio
hda: H3171-A2, ATA DISK drive
Using anticipatory io scheduler
ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
hdc: SAMSUNG CD-ROM SC-152L, ATAPI CD/DVD-ROM drive
hdd: WDC WD200BB-32CAA0, ATA DISK drive
ide1 at 0x170-0x177,0x376 on irq 15
hda: max request size: 128KiB
hda: 334560 sectors (171 MB) w/96KiB Cache, CHS=984/10/34
  hda: hda1
hdd: max request size: 128KiB
hdd: 39102336 sectors (20020 MB) w/2048KiB Cache, CHS=38792/16/63, 
(U)DMA
  hdd: hdd1 hdd2 < hdd5 hdd6 hdd7 >
ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
PCI: Setting latency timer of device 0000:00:0b.0 to 64
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[5]  
MMIO=[80000000-800007ff]  Max Packet=[2048]
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
md: raid1 personality registered as nr 3
md: md driver 0.90.0 MAX_MD_DEVS=256, MD_SB_DISKS=27
EISA: Probing bus 0 at eisa0
NET: Registered protocol family 2
IP: routing cache hash table of 2048 buckets, 16Kbytes
TCP: Hash tables configured (established 16384 bind 32768)
md: Autodetecting RAID arrays.
md: autorun ...
md: ... autorun DONE.
EXT3-fs : unable to read superblock
EXT2-fs : unable to read superblock
Kernel panic: VFS: Unable to mount root fs on md0

---- END OF DMESG ----

Ok, as you can see, the two drives aren't detected whereas the SBP-2 
driver is loaded. Therefore the md driver cannot autodetect arrays, 
because there is not any drive at this point.

Here is another dmesg (boot from /dev/hdd1)

---- START OF DMESG ----

Linux version 2.6.7 (demik@BlueBox) (version gcc 3.3.4 (Debian 
1:3.3.4-3)) #1 Tue Aug 3 22:44:58 CEST 2004
BIOS-provided physical RAM map:
  BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
  BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
  BIOS-e820: 00000000000e0000 - 0000000000100000 (reserved)
  BIOS-e820: 0000000000100000 - 000000000c000000 (usable)
  BIOS-e820: 00000000fffe0000 - 0000000100000000 (reserved)
192MB LOWMEM available.
On node 0 totalpages: 49152
   DMA zone: 4096 pages, LIFO batch:1
   Normal zone: 45056 pages, LIFO batch:11
   HighMem zone: 0 pages, LIFO batch:1
DMI not present.
ACPI: Unable to locate RSDP
Built 1 zonelists
Kernel command line: BOOT_IMAGE=DEB ro root=1641 2.6.7-1
Unknown boot option `2.6.7-1': ignoring
Initializing CPU#0
PID hash table entries: 1024 (order 10: 8192 bytes)
Detected 232.732 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x25
Memory: 191636k/196608k available (1622k kernel code, 4300k reserved, 
676k data, 208k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor 
mode... Ok.
Calibrating delay loop... 457.72 BogoMIPS
Security Scaffold v1.0.0 initialized
Dentry cache hash table entries: 32768 (order: 5, 131072 bytes)
Inode-cache hash table entries: 16384 (order: 4, 65536 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU:     After generic identify, caps: 008001bf 008005bf 00000000 
00000000
CPU:     After vendor identify, caps: 008001bf 008005bf 00000000 
00000000
Enabling old style K6 write allocation for 192 Mb
CPU: L1 I Cache: 32K (32 bytes/line), D cache 32K (32 bytes/line)
CPU:     After all inits, caps: 008001bf 008005bf 00000000 00000000
CPU: AMD-K6tm w/ multimedia extensions stepping 02
Checking 'hlt' instruction... OK.
NET: Registered protocol family 16
EISA bus registered
PCI: PCI BIOS revision 2.10 entry at 0xfd9ac, last bus=7
PCI: Using configuration type 1
mtrr: v2.0 (20020519)
Linux Plug and Play Support v0.97 (c) Adam Belay
pnp: the driver 'system' has been registered
SCSI subsystem initialized
PCI: Probing PCI hardware
PCI: Probing PCI hardware (bus 00)
VFS: Disk quotas dquot_6.5.1
Dquot-cache hash table entries: 1024 (order 0, 4096 bytes)
Initializing Cryptographic API
Limiting direct PCI/PCI transfers.
Activating ISA DMA hang workarounds.
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with 
idebus=xx
PIIX3: IDE controller at PCI slot 0000:00:01.1
PIIX3: chipset revision 0
PIIX3: not 100% native mode: will probe irqs later
     ide0: BM-DMA at 0xfff0-0xfff7, BIOS settings: hda:pio, hdb:pio
     ide1: BM-DMA at 0xfff8-0xffff, BIOS settings: hdc:pio, hdd:pio
hda: H3171-A2, ATA DISK drive
Using anticipatory io scheduler
ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
hdc: SAMSUNG CD-ROM SC-152L, ATAPI CD/DVD-ROM drive
hdd: WDC WD200BB-32CAA0, ATA DISK drive
ide1 at 0x170-0x177,0x376 on irq 15
hda: max request size: 128KiB
hda: 334560 sectors (171 MB) w/96KiB Cache, CHS=984/10/34
  hda: hda1
hdd: max request size: 128KiB
hdd: 39102336 sectors (20020 MB) w/2048KiB Cache, CHS=38792/16/63, 
(U)DMA
  hdd: hdd1 hdd2 < hdd5 hdd6 hdd7 >
ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
PCI: Setting latency timer of device 0000:00:0b.0 to 64
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[5]  
MMIO=[80000000-800007ff]  Max Packet=[2048]
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
md: raid1 personality registered as nr 3
md: md driver 0.90.0 MAX_MD_DEVS=256, MD_SB_DISKS=27
EISA: Probing bus 0 at eisa0
NET: Registered protocol family 2
IP: routing cache hash table of 2048 buckets, 16Kbytes
TCP: Hash tables configured (established 16384 bind 32768)
md: Autodetecting RAID arrays.
md: autorun ...
md: ... autorun DONE.
kjournald starting.  Commit interval 5 seconds
EXT3-fs: mounted filesystem with ordered data mode.
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 208k freed
NET: Registered protocol family 1
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001a3100000056a]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001d200e00d047f]
ieee1394: Host added: ID:BUS[0-02:1023]  GUID[0011060000008d1d]
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
   Vendor: ST380011  Model: A                 Rev: 0.01
   Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sda: 156301488 512-byte hdwr sectors (80026 MB)
SCSI device sda: drive cache: write through
  sda: sda1 sda2 < sda5 sda6 sda7 sda8 >
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Adding 124952k swap on /dev/hdd5.  Priority:-1 extents:1
Adding 128480k swap on /dev/sda5.  Priority:-2 extents:1
EXT3 FS on hdd1, internal journal
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]
   Vendor: HDS72258  Model: 0VLAT20           Rev: V32O
   Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sdb: 160836480 512-byte hdwr sectors (82348 MB)
sdb: asking for cache data failed
sdb: assuming drive cache: write through
  sdb: sdb1 sdb2 < sdb5 sdb6 sdb7 sdb8 >
Attached scsi disk sdb at scsi1, channel 0, id 0, lun 0
ne2k-pci.c:v1.03 9/22/2003 D. Becker/P. Gortmaker
   http://www.scyld.com/network/ne2k-pci.html
eth0: RealTek RTL-8029 found at 0x4400, IRQ 10, 00:A0:4B:04:C9:C0.
3c59x: Donald Becker and others. www.scyld.com/network/vortex.html
0000:00:07.0: 3Com PCI 3c905C Tornado at 0x4080. Vers LK1.1.19
usbcore: registered new driver usbfs
usbcore: registered new driver hub
USB Universal Host Controller Interface driver v2.2
uhci_hcd 0000:00:01.2: Intel Corp. 82371SB PIIX3 USB [Natoma/Triton II]
uhci_hcd 0000:00:01.2: irq 11, io base 00004420
uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
uhci_hcd 0000:00:01.2: detected 2 ports
usb usb1: new device strings: Mfr=3, Product=2, SerialNumber=1
usb usb1: default language 0x0409
usb usb1: Product: Intel Corp. 82371SB PIIX3 USB [Natoma/Triton II]
usb usb1: Manufacturer: Linux 2.6.7 uhci_hcd
usb usb1: SerialNumber: 0000:00:01.2
usb usb1: hotplug
usb usb1: adding 1-0:1.0 (config #1, interface 0)
usb 1-0:1.0: hotplug
hub 1-0:1.0: usb_probe_interface
hub 1-0:1.0: usb_probe_interface - got id
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
hub 1-0:1.0: standalone hub
hub 1-0:1.0: no power switching (usb 1.0)
hub 1-0:1.0: individual port over-current protection
hub 1-0:1.0: power on to power good time: 2ms
hub 1-0:1.0: local power source is good
NET: Registered protocol family 5
apm: BIOS version 1.1 Flags 0x03 (Driver version 1.16ac)
hdc: ATAPI 52X CD-ROM drive, 128kB Cache, DMA
Uniform CD-ROM driver Revision: 3.20
NET: Registered protocol family 10
IPv6 over IPv4 tunneling driver
device-mapper: 4.1.0-ioctl (2003-12-10) initialised: dm@uk.sistina.com
uhci_hcd 0000:00:01.2: suspend_hc
md: md0 stopped.
md: bind<sdb1>
md: bind<sda1>
raid1: raid set md0 active with 2 out of 2 mirrors
md: md1 stopped.
md: bind<sdb6>
md: bind<sda6>
raid1: raid set md1 active with 2 out of 2 mirrors
md: md2 stopped.
md: bind<sdb7>
md: bind<sda7>
raid1: raid set md2 active with 2 out of 2 mirrors
md: md3 stopped.
md: bind<sdb8>
md: bind<sda8>
raid1: raid set md3 active with 2 out of 2 mirrors
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda1, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3-fs warning: maximal mount count reached, running e2fsck is 
recommended
EXT3 FS on hdd6, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hdd7, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
Adding 128480k swap on /dev/sdb5.  Priority:-3 extents:1
ip_tables: (C) 2000-2002 Netfilter core team
ip_conntrack version 2.1 (1536 buckets, 12288 max) - 296 bytes per 
conntrack
CSLIP: code copyright 1989 Regents of the University of California
PPP generic driver version 2.4.2
NET: Registered protocol family 17
pnp: the driver 'parport_pc' has been registered
parport0: PC-style at 0x3bc [PCSPP]
lp0: using parport0 (polling).
eth1: no IPv6 routers present
eth0: no IPv6 routers present

---- END OF DMESG ----

Drives are detected when the system boots with root=/dev/hdd1. It seems 
that the SBP-2 driver takes a few seconds to detect them.
My idea : When the sdp-2 driver is loaded, then it should wait a few 
seconds while the FW drives are detected. (like some scsi low drivers 
do) and only if it isn't compiled as module
In this case, the raid driver should be able to see the disks, and 
mount /dev/md0 as root fs.

I would be glad to test patches and help you to find a solution, 
assuming you understood my problem.


Regards

	Michel DEPEIGE (michel.depeige_AT_lc475.net)

P.S. : i think that this problem propably exists with usb disks, but i 
havn't any usb disks to check this.




