From: Olaf Hering <olh@suse.de>
Subject: 2.6 sbp2 runs only at half speed
Message-ID: <20040426085920.GA26119@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 02:00:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I get only 6mb with hdparm on ppc32, 2.4 gives 17mb. This happens with
all kernels so far. tested on ibook2 and ibook G4

Anyone else seeing this?=20

d82:~ # hdparm -tT /dev/sda

/dev/sda:
 Timing buffer-cache reads:   800 MB in  2.01 seconds =3D 398.47 MB/sec
 Timing buffered disk reads:   16 MB in  3.10 seconds =3D   5.17 MB/sec


Total memory =3D 640MB; using 2048kB for hash table (at c0600000)
Linux version 2.6.5-usbtest-200404260610 (abuild@blackberry) (gcc version 3=
.3.3 (SuSE Linux)) #1 Mon Apr 26 06:35:55 UTC 2004
Found UniNorth memory controller & host bridge, revision: 210
Mapped at 0xfdf00000
Found a Intrepid mac-io controller, rev: 0, mapped at 0xfde80000
Processor NAP mode on idle enabled.
PowerMac motherboard: iBook G4
via-pmu: Server Mode is disabled
PMU driver 2 initialized for Core99, firmware: 0c
Found UniNorth PCI host bridge at 0xf0000000. Firmware bus number: 0->0
Found UniNorth PCI host bridge at 0xf2000000. Firmware bus number: 0->0
Found UniNorth PCI host bridge at 0xf4000000. Firmware bus number: 0->0
nvram: Checking bank 0...
nvram: gen0=3D504, gen1=3D505
nvram: Active bank is: 1
nvram: OF partition at 0x410
nvram: XP partition at 0x1020
nvram: NR partition at 0x1120
On node 0 totalpages: 163840
  DMA zone: 163840 pages, LIFO batch:16
  Normal zone: 0 pages, LIFO batch:1
  HighMem zone: 0 pages, LIFO batch:1
Built 1 zonelists
Kernel command line: root=3D/dev/hda6 3
PowerMac using OpenPIC irq controller at 0x80040000
OpenPIC Version 1.2 (4 CPUs and 64 IRQ sources) at fc62e000
OpenPIC timer frequency is 4.166666 MHz
PID hash table entries: 4096 (order 12: 32768 bytes)
GMT Delta read from XPRAM: 0 minutes, DST: off
time_init: decrementer frequency =3D 18.432000 MHz
Console: colour dummy device 80x25
serial8250_console_init: nothing to do on PowerMac
Memory: 640832k available (2784k kernel code, 1724k data, 188k init, 0k hig=
hmem)
System.map loaded at 0xc1a00000 for debugger, size: 786433 bytes
AGP special page: 0xe7fff000
Calibrating delay loop... 761.85 BogoMIPS
Security Scaffold v1.0.0 initialized
SELinux:  Initializing.
SELinux:  Starting in permissive mode
There is already a security framework initialized, register_security failed.
Failure registering capabilities with the kernel
selinux_register_security:  Registering secondary module capability
Capability LSM initialized
Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
POSIX conformance testing by UNIFIX
NET: Registered protocol family 16
PCI: Probing PCI hardware
Registering openpic with sysfs...
Linux Plug and Play Support v0.97 (c) Adam Belay
usbcore: registered new driver usbfs
usbcore: registered new driver hub
PCI: Enabling device 0000:00:10.0 (0006 -> 0007)
radeonfb: Invalid ROM signature 0 should be 0xaa55
radeonfb: Retreived PLL infos from Open Firmware
radeonfb: Reference=3D27.00 MHz (RefDiv=3D12) Memory=3D190.00 Mhz, System=
=3D183.00 MHz
radeonfb: Monitor 1 type LCD found
radeonfb: EDID probed
radeonfb: Monitor 2 type no found
radeonfb: Power Management enabled for Mobility chipsets
Registered "mnca" backlight controller, level: 15/15
radeonfb: ATI Radeon \c  DDR SGRAM 32 MB
Thermal assist unit not available
ikconfig 0.7 with /proc/config*
audit: initializing netlink socket (disabled)
audit(1082969309.986:0): initialized
VFS: Disk quotas dquot_6.5.1
SELinux:  Registering netfilter hooks
Initializing Cryptographic API
isapnp: ISA Plug & Play support disabled
Console: switching to colour frame buffer device 128x48
Generic RTC Driver v1.07
Macintosh non-volatile memory driver v1.1
serial8250_init: nothing to do on PowerMac
pmac_zilog: 0.6 (Benjamin Herrenschmidt <benh@kernel.crashing.org>)
ttyS0 at MMIO 0x80013020 (irq =3D 22) is a Z85c30 ESCC - Serial port
ttyS1 at MMIO 0x80013000 (irq =3D 23) is a Z85c30 ESCC - Serial port
floppy_init: nothing to do on PowerMac
RAMDISK driver initialized: 16 RAM disks of 123456K size 1024 blocksize
loop: loaded (max 8 devices)
MacIO PCI driver attached to Intrepid chipset
input: Macintosh mouse button emulation
apm_emu: APM Emulation 0.5 initialized.
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=3D=
xx
PCI: Enabling device 0002:02:0d.0 (0000 -> 0002)
adb: starting probe task...
adb devices: [2]: 2 c4 [3]: 3 1 [7]: 7 1f
ADB keyboard at 2, handler 1
Detected ADB keyboard, type ISO, swapping keys.
input: ADB keyboard on adb2:2.c4/input
input: ADB Powerbook buttons on adb7:7.1f/input
ADB mouse at 3, handler set to 4 (trackpad)
input: ADB mouse on adb3:3.01/input
adb: finished probe task...
ide0: Found Apple UniNorth ATA-6 controller, bus ID 3, irq 39
Probing IDE interface ide0...
hda: FUJITSU MHT2060AT, ATA DISK drive
hda: Enabling Ultra DMA 5
Using anticipatory io scheduler
ide0 at 0xea104000-0xea104007,0xea104160 on irq 39
ide1: Found Apple KeyLargo ATA-3 controller, bus ID 0, irq 24
Probing IDE interface ide1...
hdc: MATSHITACD-RW CW-8123, ATAPI CD/DVD-ROM drive
hdc: MDMA, cycleTime: 120, accessTime: 90, recTime: 30
hdc: Set MDMA timing for mode 2, reg: 0x00011d26
hdc: Enabling MultiWord DMA 2
ide1 at 0xea107000-0xea107007,0xea107160 on irq 24
hda: max request size: 1024KiB
hda: 117210240 sectors (60011 MB) w/8192KiB Cache, CHS=3D16383/255/63, UDMA=
(100)
 hda: [mac] hda1 hda2 hda3 hda4 hda5 hda6 hda7 hda8 hda9
hdc: ATAPI 24X DVD-ROM CD-R/RW drive, 2048kB Cache, (U)DMA
Uniform CD-ROM driver Revision: 3.20
ohci_hcd: 2004 Feb 02 USB 1.1 'Open' Host Controller (OHCI) Driver (PCI)
ohci_hcd: block sizes: ed 64 td 64
PCI: Enabling device 0001:01:18.0 (0000 -> 0002)
ohci_hcd 0001:01:18.0: Found HC with no IRQ.  Check BIOS/PCI 0001:01:18.0 s=
etup!
PCI: Enabling device 0001:01:19.0 (0000 -> 0002)
ohci_hcd 0001:01:19.0: Found HC with no IRQ.  Check BIOS/PCI 0001:01:19.0 s=
etup!
PCI: Enabling device 0001:01:1a.0 (0000 -> 0002)
ohci_hcd 0001:01:1a.0: OHCI Host Controller
ohci_hcd 0001:01:1a.0: irq 29, pci mem ea10c000
ohci_hcd 0001:01:1a.0: new USB bus registered, assigned bus number 1
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
PCI: Enabling device 0001:01:1b.0 (0000 -> 0002)
ohci_hcd 0001:01:1b.0: OHCI Host Controller
ohci_hcd 0001:01:1b.0: irq 63, pci mem ea10e000
ohci_hcd 0001:01:1b.0: new USB bus registered, assigned bus number 2
hub 2-0:1.0: USB hub found
hub 2-0:1.0: 3 ports detected
PCI: Enabling device 0001:01:1b.1 (0000 -> 0002)
ohci_hcd 0001:01:1b.1: OHCI Host Controller
ohci_hcd 0001:01:1b.1: irq 63, pci mem ea110000
ohci_hcd 0001:01:1b.1: new USB bus registered, assigned bus number 3
hub 3-0:1.0: USB hub found
hub 3-0:1.0: 2 ports detected
usbcore: registered new driver hiddev
usbcore: registered new driver hid
drivers/usb/input/hid-core.c: v2.0:USB HID core driver
mice: PS/2 mouse device common for all mice
pcspkr_init: nothing to do on PowerMac
i8042_platform_init: nothing to do on PowerMac
md: md driver 0.90.0 MAX_MD_DEVS=3D256, MD_SB_DISKS=3D27
NET: Registered protocol family 2
IP: routing cache hash table of 8192 buckets, 64Kbytes
TCP: Hash tables configured (established 262144 bind 65536)
NET: Registered protocol family 1
NET: Registered protocol family 17
checking if image is initramfs... it is
Freeing initrd memory: 1152k freed
Freeing unused kernel memory: 188k init 4k chrp 32k prep
found reiserfs format "3.6" with standard journal
reiserfs: using ordered data mode
Reiserfs journal params: device hda6, size 8192, journal first block 18, ma=
x trans len 1024, max batch 900, max commit age 30, max trans age 30
reiserfs: checking transaction log (hda6) for (hda6)
Using r5 hash to sort names
Adding 1048568k swap on /dev/hda5.  Priority:42 extents:1
md: Autodetecting RAID arrays.
md: autorun ...
md: ... autorun DONE.
device-mapper: 4.1.0-ioctl (2003-12-10) initialised: dm@uk.sistina.com
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda7, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
ts: Compaq touchscreen protocol output
PCI: Enabling device 0001:01:1b.2 (0004 -> 0006)
ehci_hcd 0001:01:1b.2: EHCI Host Controller
ehci_hcd 0001:01:1b.2: irq 63, pci mem ea260000
ehci_hcd 0001:01:1b.2: new USB bus registered, assigned bus number 4
ehci_hcd 0001:01:1b.2: USB 2.0 enabled, EHCI 1.00, driver 2003-Dec-29
hub 4-0:1.0: USB hub found
hub 4-0:1.0: 5 ports detected
ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1203 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0002:02:0e.0 (0000 -> 0002)
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=3D[40]  MMIO=3D[f5000000-f5000=
7ff]  Max Packet=3D[2048]
sungem.c:v0.98 8/24/03 David S. Miller (davem@redhat.com)
eth0: Sun GEM (PCI) 10/100/1000BaseT Ethernet 00:0a:95:aa:0c:fa=20
PHY ID: 4061e4, addr: 0
eth0: Found BCM5221 PHY
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000a95fffeaa0cfa]
eth0: Link is up at 100 Mbps, full-duplex.
eth0: Pause is disabled
NET: Registered protocol family 10
Disabled Privacy Extensions on device c0342860(lo)
IPv6 over IPv4 tunneling driver
Disabled Privacy Extensions on device e7a40c00(sit0)
nfs warning: mount version older than kernel
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[00010410100036e0]
ieee1394: The root node is not cycle master capable; selecting a new root n=
ode and resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
SCSI subsystem initialized
sbp2: $Rev: 1205 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Node 0-00:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sda: 58605120 512-byte hdwr sectors (30006 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: [mac] sda1 sda2 sda3 sda4 sda5
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00010410100036e0]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[00010410100036e0]
ieee1394: The root node is not cycle master capable; selecting a new root n=
ode and resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Node 0-00:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sda: 58605120 512-byte hdwr sectors (30006 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: [mac] sda1 sda2 sda3 sda4 sda5
Attached scsi disk sda at scsi1, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi1, channel 0, id 0, lun 0,  type 0

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



