Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <20040812035516.GA18258@phunnypharm.org>
References: <1FC14574-EBB9-11D8-B6C1-000393CEEFF6@lc475.net> <20040812035516.GA18258@phunnypharm.org>
Message-Id: <9AC3D3BC-F063-11D8-9DB6-000393CEEFF6@lc475.net>
From: Michel DEPEIGE <michel.depeige@lc475.net>
Subject: Re: PROBLEM: SBP-2 driver doesn't wait drives to be detected for md driver
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 17 09:08:01 2004
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>>
>
> It's not as easy as the way a scsi driver works. Where as with SCSI,  
> the
> one driver is responsible for detecting the PCI chip, probing it,
> setting it up, scanning it for drives, configuring those, and
> communicating with the drives.
>

Ok. it is somewhat more complex than i thinked...

> I guess you could put some non-module code in the add_host stuff so
> that it waits on a semaphore until the initial probe is done, but  
> that's
> asking for all kinds of deadlocks in cases like a bus reset never
> occuring. Yes some other sort of wait call with a timeout would work,
> but what's a reasonable timeout and what happens if you have a dozen
> cards in the system and they all timeout? You just increased your boot
> time by a minute or two.

Hmmmm time boot isn't a problem for me. I've one system with two SCSI  
cards, the first driver waits 10 seconds and the other 20. I thinked to  
an option in .config

I didn't know anything about kernel programming and C, but I found one  
solution :
i hacked /drivers/md/md.c and put a couple of printk(); and one  
msleep(); It's works as espected, but this sucks. With single root fs  
on firewire (no raid stuff), adding this on top of populate_root_fs();  
should work too. But anyway it sucks.

I STFW and found one doc from IBM :
http://www-106.ibm.com/developerworks/linux/library/l-fireboot.html? 
ca=dgr-lnxw06FireBoot

I think that this initrd. hack will not work for me because I need some  
raid tools.

I found this too :
http://sourceforge.net/mailarchive/forum.php? 
thread_id=5345962&forum_id=5389

With built-in firewire stuff, this is the same problem i have. But  
populate_root_fs() will be called before the SBP-2 thread will be able  
to detect drives.

This is what i think. it's probably wrong, because i don't have enough  
skill to be sure. Anyway, a big thanks for your help.

Regards

	Michel DEPEIGE

P.S. : one dmesg with my hugly hack. msleep(); call is between the  
"[BB]"

Linux version 2.6.8.1-bluebox (demik@BlueBox) (version gcc 3.3.4  
(Debian 1:3.3.4-6sarge1)) #3 Mon Aug 16 17:38:53 CEST 2004
BIOS-provided physical RAM map:
  BIOS-e820: 0000000000000000 - 000000000009f400 (usable)
  BIOS-e820: 000000000009f400 - 00000000000a0000 (reserved)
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
Kernel command line: BOOT_IMAGE=DEB ro root=900 RAID1
Initializing CPU#0
PID hash table entries: 1024 (order 10: 8192 bytes)
Detected 232.674 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x25
Dentry cache hash table entries: 32768 (order: 5, 131072 bytes)
Inode-cache hash table entries: 16384 (order: 4, 65536 bytes)
Memory: 191456k/196608k available (1637k kernel code, 4496k reserved,  
670k data, 204k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor  
mode... Ok.
Calibrating delay loop... 457.72 BogoMIPS
Security Scaffold v1.0.0 initialized
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU: After generic identify, caps: 008001bf 008005bf 00000000 00000000
CPU: After vendor identify, caps:  008001bf 008005bf 00000000 00000000
CPU: L1 I Cache: 32K (32 bytes/line), D cache 32K (32 bytes/line)
CPU: After all inits, caps:        008001bf 008005bf 00000000 00000000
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
     ide0: BM-DMA at 0xffa0-0xffa7, BIOS settings: hda:pio, hdb:pio
     ide1: BM-DMA at 0xffa8-0xffaf, BIOS settings: hdc:DMA, hdd:DMA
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
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[5]   
MMIO=[80000000-800007ff]  Max Packet=[2048]
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
md: raid1 personality registered as nr 3
md: raid5 personality registered as nr 4
raid5: measuring checksumming speed
    8regs     :   300.000 MB/sec
    8regs_prefetch:   244.000 MB/sec
    32regs    :   140.000 MB/sec
    32regs_prefetch:   136.000 MB/sec
    pII_mmx   :   332.000 MB/sec
    p5_mmx    :   308.000 MB/sec
raid5: using function: pII_mmx (332.000 MB/sec)
md: md driver 0.90.0 MAX_MD_DEVS=256, MD_SB_DISKS=27
EISA: Probing bus 0 at eisa0
NET: Registered protocol family 2
IP: routing cache hash table of 2048 buckets, 16Kbytes
TCP: Hash tables configured (established 16384 bind 32768)
[BB]: Waiting for hotplug drives...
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
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]
   Vendor: HDS72258  Model: 0VLAT20           Rev: V32O
   Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sdb: 160836480 512-byte hdwr sectors (82348 MB)
sdb: asking for cache data failed
sdb: assuming drive cache: write through
  sdb: sdb1 sdb2 < sdb5 sdb6 sdb7 sdb8 >
Attached scsi disk sdb at scsi1, channel 0, id 0, lun 0
[BB]: Ok, let's rock...
md: Autodetecting RAID arrays.
md: autorun ...
md: considering sdb8 ...
md:  adding sdb8 ...
md: sdb7 has different UUID to sdb8
md: sdb6 has different UUID to sdb8
md: sdb1 has different UUID to sdb8
md:  adding sda8 ...
md: sda7 has different UUID to sdb8
md: sda6 has different UUID to sdb8
md: sda1 has different UUID to sdb8
md: created md3
md: bind<sda8>
md: bind<sdb8>
md: running: <sdb8><sda8>
raid1: raid set md3 active with 2 out of 2 mirrors
md: considering sdb7 ...
md:  adding sdb7 ...
md: sdb6 has different UUID to sdb7
md: sdb1 has different UUID to sdb7
md:  adding sda7 ...
md: sda6 has different UUID to sdb7
md: sda1 has different UUID to sdb7
md: created md2
md: bind<sda7>
md: bind<sdb7>
md: running: <sdb7><sda7>
raid1: raid set md2 active with 2 out of 2 mirrors
md: considering sdb6 ...
md:  adding sdb6 ...
md: sdb1 has different UUID to sdb6
md:  adding sda6 ...
md: sda1 has different UUID to sdb6
md: created md1
md: bind<sda6>
md: bind<sdb6>
md: running: <sdb6><sda6>
raid1: raid set md1 active with 2 out of 2 mirrors
md: considering sdb1 ...
md:  adding sdb1 ...
md:  adding sda1 ...
md: created md0
md: bind<sda1>
md: bind<sdb1>
md: running: <sdb1><sda1>
raid1: raid set md0 active with 2 out of 2 mirrors
md: ... autorun DONE.
kjournald starting.  Commit interval 5 seconds
EXT3-fs: mounted filesystem with ordered data mode.
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 204k freed
NET: Registered protocol family 1
Adding 128480k swap on /dev/sda5.  Priority:-1 extents:1
Adding 128480k swap on /dev/sdb5.  Priority:-2 extents:1
EXT3 FS on md0, internal journal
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
usb usb1: Manufacturer: Linux 2.6.8.1-bluebox uhci_hcd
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
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda1, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on md1, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on md2, internal journal
EXT3-fs: mounted filesystem with writeback data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on md3, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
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






