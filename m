From: Olaf Hering <olh@suse.de>
Subject: Re: PCILynx driver on big-endian
Message-ID: <20040306144215.GA23771@suse.de>
References: <20040305235832.GA1082@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="sm4nu43k4a2Rpi4c"
Content-Disposition: inline
In-Reply-To: <20040305235832.GA1082@phunnypharm.org>
Content-Transfer-Encoding: 7bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  6 06:58:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--sm4nu43k4a2Rpi4c
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

 On Fri, Mar 05, Ben Collins wrote:

> Finally got myself a PCILynx card and put it in my UltraSPARC. Works
> like shit. Any one else tried to use a PCILynx card on a big-endian
> machine?

yes, but not the latest and createst.

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG

--sm4nu43k4a2Rpi4c
Content-Type: message/rfc822
Content-Disposition: inline
Content-Transfer-Encoding: 7bit

Return-Path: <linux1394-devel-admin@lists.sourceforge.net>
From: Olaf Hering <olh@suse.de>
To: linux1394-devel@lists.sourceforge.net
Subject: pcilynx crash in 2.6
Message-ID: <20040107213309.GA19835@suse.de>
Mime-Version: 1.0
X-DOS: I got your 640K Real Mode Right Here Buddy!
X-Homeland-Security: You are not supposed to read this line! You are a terrorist!
User-Agent: Mutt und vi sind doch schneller als Notes
X-Spam-Score: 0.0 (/)
Sender: linux1394-devel-admin@lists.sourceforge.net
Errors-To: linux1394-devel-admin@lists.sourceforge.net
X-BeenThere: linux1394-devel@lists.sourceforge.net
X-Mailman-Version: 2.0.9-sf.net
Precedence: bulk
List-Unsubscribe: <https://lists.sourceforge.net/lists/listinfo/linux1394-devel>,
	<mailto:linux1394-devel-request@lists.sourceforge.net?subject=unsubscribe>
List-Id: Linux IEEE 1394 development list <linux1394-devel.lists.sourceforge.net>
List-Post: <mailto:linux1394-devel@lists.sourceforge.net>
List-Help: <mailto:linux1394-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux1394-devel>,
	<mailto:linux1394-devel-request@lists.sourceforge.net?subject=subscribe>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum=linux1394-devel>
X-Original-Date: Wed, 7 Jan 2004 22:33:09 +0100
Date: Wed, 7 Jan 2004 22:33:09 +0100
X-Spam-Score: 0.0 (/)
X-Spam-Checker-Version: SpamAssassin 2.61 (1.212.2.1-2003-12-09-exp) on 
	wotan.suse.de
X-Spam-Level: 
X-Spam-Status: No, hits=-4.9 required=5.0 tests=BAYES_00 autolearn=ham 
	version=2.61
X-my-mailinglist-tag: linux1394-devel.lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

I'm not sure if the firewire controller in the Blue&White G3 PowerMacs
is a lost cause. This is what happens right now.


pear:~ # modprobe -v pcilynx
insmod /lib/modules/2.6.1-rc1-ben1-olh/kernel/drivers/i2c/i2c-core.ko=20
insmod /lib/modules/2.6.1-rc1-ben1-olh/kernel/drivers/i2c/algos/i2c-algo-bi=
t.ko=20
insmod /lib/modules/2.6.1-rc1-ben1-olh/kernel/drivers/ieee1394/ieee1394.ko=
=20
insmod /lib/modules/2.6.1-rc1-ben1-olh/kernel/drivers/ieee1394/pcilynx.ko=20
Bus error

pcilynx0: remapped memory spaces reg 0xd2222000, rom 0xd225d000, ram 0xd223=
b000, aux 0xd224c000
Machine check in kernel mode.
Caused by (from SRR1=3D41030): Transfer error ack signal
Oops: machine check, sig: 7 [#1]
NIP: D2234164 LR: D2235BC0 SP: CB081B10 REGS: cb081a60 TRAP: 0200    Not ta=
inted
MSR: 00041030 EE: 0 PR: 0 FP: 0 ME: 1 IR/DR: 11
TASK =3D cf44da00[5313] 'modprobe' Last syscall: 128=20
GPR00: 82000000 CB081B10 CF44DA00 FFFFFFFF 00000200 00000000 00000002 019D6=
412=20
GPR08: 01A68BD1 D2222F0C 00000000 D2222000 C0290000 1001CDE0 00000001 00000=
000=20
GPR16: 00000000 00000000 00000000 10001744 100189E0 100161CC 00000000 00000=
001=20
GPR24: 10019400 00000000 00000000 CB00C000 00000005 C1878C00 00009032 CB00D=
C8C=20
Call trace:
 [d2235bc0] add_card+0x358/0xa4c [pcilynx]
 [c00d58f0] pci_device_probe_static+0x64/0x80
 [c00d595c] __pci_device_probe+0x50/0x70
 [c00d59ac] pci_device_probe+0x30/0x60
 [c00f8e70] bus_match+0x50/0x8c
 [c00f8ff0] driver_attach+0x88/0xc8
 [c00f9388] bus_add_driver+0xa4/0xf4
 [c00f981c] driver_register+0x30/0x40
 [c00d5c3c] pci_register_driver+0x70/0xac
 [d213f024] pcilynx_init+0x24/0xd0 [pcilynx]
 [c0033824] sys_init_module+0x1ac/0x33c
 [c000794c] ret_from_syscall+0x0/0x4c

Total memory =3D 256MB; using 512kB for hash table (at c0300000)
Linux version 2.6.1-rc1-ben1-olh (olaf@nectarine) (gcc version 3.2.3 (SuSE=
 Linux)) #2 Wed Jan 7 13:51:45 CET 2004
Found a Paddington mac-io controller, rev: 0, mapped at 0xfdf80000
PowerMac motherboard: Blue&White G3
Found Grackle (MPC106) PCI host bridge at 0x80000000. Firmware bus number: =
0->1
nvram: OF partition at 0x140
nvram: XP partition at 0xffffffff
nvram: NR partition at 0xffffffff
On node 0 totalpages: 65536
  DMA zone: 65536 pages, LIFO batch:16
  Normal zone: 0 pages, LIFO batch:1
  HighMem zone: 0 pages, LIFO batch:1
Building zonelist for node : 0
Kernel command line: root=3D/dev/hdc11=20
System has 64 possible interrupts
PID hash table entries: 2048 (order 11: 16384 bytes)
GMT Delta read from XPRAM: 0 minutes, DST: on
via_calibrate_decr: ticks per jiffy =3D 24934 (1496093 ticks)
Console: colour dummy device 80x25
Memory: 254912k available (1756k kernel code, 1136k data, 144k init, 0k hig=
hmem)
Calibrating delay loop... 696.32 BogoMIPS
Dentry cache hash table entries: 32768 (order: 5, 131072 bytes)
Inode-cache hash table entries: 16384 (order: 4, 65536 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
checking if image is initramfs... it is
Freeing initrd memory: 630k freed
POSIX conformance testing by UNIFIX
bus type 'platform' registered
mounting sysfs on /sysdo_initcalls
init_elf_binfmt
NET: Registered protocol family 16
bus type 'of_platform' registered
bus type 'pci' registered
bus type 'macio' registered
PCI: Probing PCI hardware
 ... the first call_usermodehelper: pci
bus pci: add device 0000:00:00.0
bus pci: add device 0000:00:0d.0
bus pci: add device 0000:00:10.0
bus pci: add device 0000:01:00.0
bus pci: add device 0000:01:01.0
bus pci: add device 0000:01:05.0
bus pci: add device 0000:01:06.0
PCI: bridge rsrc 0..7fffff (100), parent c020f870
PCI: bridge rsrc 80000000..fcffffff (200), parent c020f88c
PCI: bridge rsrc fd000000..fdffffff (200), parent c020f88c
PCI: bridge rsrc 1000..1fff (101), parent c02f8038
PCI: bridge rsrc 80800000..808fffff (200), parent c02f8054
PCI:0000:00:10.0: Resource 0: 88000000-8bffffff (f=3D1208)
PCI:0000:00:10.0: Resource 2: 80900000-80903fff (f=3D200)
PCI:0000:01:01.0: Resource 0: 00001090-00001097 (f=3D101)
PCI:0000:01:01.0: Resource 1: 00001080-00001083 (f=3D101)
PCI:0000:01:01.0: Resource 2: 00001070-00001077 (f=3D101)
PCI:0000:01:01.0: Resource 3: 00001060-00001063 (f=3D101)
PCI:0000:01:01.0: Resource 4: 00001050-0000105f (f=3D101)
PCI:0000:01:05.0: Resource 0: 80800000-8087ffff (f=3D200)
PCI:0000:01:06.0: Resource 0: 80880000-80880fff (f=3D200)
PCI:0000:00:10.0: Resource 1: 00002000-000020ff (f=3D101)
PCI:0000:01:00.0: Resource 0: 80881000-80881fff (f=3D200)
PCI:0000:01:00.0: Resource 1: 808b0000-808bffff (f=3D200)
PCI:0000:01:00.0: Resource 2: 808a0000-808affff (f=3D200)
Registering pmac pic with sysfs...
bus pci: add driver aty128fb
PCI: Enabling device 0000:00:10.0 (0086 -> 0087)
aty128fb: Rage128 RE (PCI) [chip rev 0x2] 16M 128-bit SDR SGRAM (1:1)
fb0: ATY Rage128 frame buffer device on Rage128 RE (PCI)
bound device '0000:00:10.0' to driver 'aty128fb'
bus pci: add driver radeonfb
bus of_platform: add driver platinumfb
bus pci: add driver imsttfb
Thermal assist unit using timers, shrink_timer: 2000 jiffies
ikconfig 0.7 with /proc/config*
Initializing Cryptographic API
Console: switching to colour frame buffer device 128x48
pty: 256 Unix98 ptys configured
Generic RTC Driver v1.07
Macintosh non-volatile memory driver v1.1
pmac_zilog.c 0.5a (Benjamin Herrenschmidt <benh@kernel.crashing.org>)
ttyS0 at MMIO 0x80813020 (irq =3D 15) is a PowerMac Zilog
ttyS1 at MMIO 0x80813000 (irq =3D 16) is a PowerMac Zilog
bus macio: add driver pmac_zilog
RAMDISK driver initialized: 16 RAM disks of 123456K size 1024 blocksize
bus pci: add driver macio
MacIO PCI driver attached to Paddington chipset
preparing mdev @c1827000, ofdev @c1827008, dev @c1827018, kobj @c1827040
bus macio: add device 0.80800000:mac-io
preparing mdev @c09e6c00, ofdev @c09e6c08, dev @c09e6c18, kobj @c09e6c40
bus macio: add device 0.00000010:interrup
preparing mdev @c09e6800, ofdev @c09e6808, dev @c09e6818, kobj @c09e6840
bus macio: add device 0.00010000:scsi
preparing mdev @c09e6400, ofdev @c09e6408, dev @c09e6418, kobj @c09e6440
bus macio: add device 0.00013000:escc
preparing mdev @c09e6000, ofdev @c09e6008, dev @c09e6018, kobj @c09e6040
bus macio: add device 0.00014000:davbus
preparing mdev @c09dbc00, ofdev @c09dbc08, dev @c09dbc18, kobj @c09dbc40
Can't request resource 0 for MacIO device 0.00000000:power-mg
bus macio: add device 0.00000000:power-mg
preparing mdev @c09db800, ofdev @c09db808, dev @c09db818, kobj @c09db840
bus macio: add device 0.00015000:fdc
preparing mdev @c09db400, ofdev @c09db408, dev @c09db418, kobj @c09db440
bus macio: add device 0.00016000:via-cuda
preparing mdev @c09db000, ofdev @c09db008, dev @c09db018, kobj @c09db040
bus macio: add device 0.00020000:ata-3
preparing mdev @c09d3c00, ofdev @c09d3c08, dev @c09d3c18, kobj @c09d3c40
bus macio: add device 0.00011000:ethernet
preparing mdev @c09d3800, ofdev @c09d3808, dev @c09d3818, kobj @c09d3840
bus macio: add device 0.00060000:nvram
preparing mdev @c09d3400, ofdev @c09d3408, dev @c09d3418, kobj @c09d3440
bus macio: add device 0.00013020:ch-a
bound device '0.00013020:ch-a' to driver 'pmac_zilog'
preparing mdev @c09d3000, ofdev @c09d3008, dev @c09d3018, kobj @c09d3040
bus macio: add device 0.00013000:ch-b
bound device '0.00013000:ch-b' to driver 'pmac_zilog'
bound device '0000:01:05.0' to driver 'macio'
bus macio: add driver media-bay
input: Macintosh mouse button emulation
Macintosh CUDA driver v0.5 for Unified ADB.
apm_emu: Requires a machine with a PMU.
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=3D=
xx
bus type 'ide' registered
bus pci: add driver PCI IDE
bus macio: add driver ide-pmac
adb: starting probe task...
adb devices:
adb: finished probe task...
ide0: Found Apple Heathrow ATA controller, bus ID 0
Probing IDE interface ide0...
hda: MATSHITADVD-ROM SR-8583, ATAPI CD/DVD-ROM drive
hda: MDMA, cycleTime: 120, accessTime: 75, recTime: 45
hda: Set MDMA timing for mode 2, reg: 0x00211526
hda: Enabling MultiWord DMA 2
Using anticipatory io scheduler
ide0 at 0xd2013000-0xd2013007,0xd2013160 on irq 13
bus ide: add device 0.0
bound device '0.00020000:ata-3' to driver 'ide-pmac'
bus pci: add driver ide-pmac
Console: switching to colour frame buffer device 128x48
mice: PS/2 mouse device common for all mice
md: md driver 0.90.0 MAX_MD_DEVS=3D256, MD_SB_DISKS=3D27
NET: Registered protocol family 2
IP: routing cache hash table of 2048 buckets, 16Kbytes
TCP: Hash tables configured (established 16384 bind 32768)
Freeing unused kernel memory: 144k init 4k chrp 8k prep
bus type 'usb' registered
bus usb: add driver usbfs
drivers/usb/core/usb.c: registered new driver usbfs
bus usb: add driver hub
drivers/usb/core/usb.c: registered new driver hub
bus usb: add driver usb
ohci_hcd: 2003 Oct 13 USB 1.1 'Open' Host Controller (OHCI) Driver (PCI)
ohci_hcd: block sizes: ed 64 td 64
bus pci: add driver ohci_hcd
ohci_hcd 0000:01:06.0: OHCI Host Controller
ohci_hcd 0000:01:06.0: irq 28, pci mem d2018000
ohci_hcd 0000:01:06.0: new USB bus registered, assigned bus number 1
ohci_hcd 0000:01:06.0: WARNING: OPTi workarounds unavailable
bus usb: add device usb1
bound device 'usb1' to driver 'usb'
bus usb: add device 1-0:1.0
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
bound device '1-0:1.0' to driver 'hub'
bound device '0000:01:06.0' to driver 'ohci_hcd'
bus usb: add driver hiddev
drivers/usb/core/usb.c: registered new driver hiddev
bus usb: add driver hid
drivers/usb/core/usb.c: registered new driver hid
drivers/usb/input/hid-core.c: v2.0:USB HID core driver
bus pci: add driver gem
NET: Registered protocol family 1
NET: Registered protocol family 17
bus type 'scsi' registered
SCSI subsystem initialized
bus scsi: add driver sd
bus scsi: add driver sr
st: Version 20031228, fixed bufsize 32768, s/g segs 256
bus scsi: add driver st
bus macio: add driver bmac
 00:50:e4:20:f0:73<6>eth0: BMAC+ at
bound device '0.00011000:ethernet' to driver 'bmac'
ide-scsi is deprecated for cd burning! Use ide-cd and give dev=3D/dev/hdX a=
s device
scsi0 : SCSI host adapter emulation for IDE ATAPI devices
  Vendor: MATSHITA  Model: DVD-ROM SR-8583   Rev: D54A
  Type:   CD-ROM                             ANSI SCSI revision: 02
bus scsi: add device 0:0:0:0
sr0: scsi3-mmc drive: 32x/32x cd/rw xa/form2 cdda tray
Uniform CD-ROM driver Revision: 3.12
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 0, lun 0
bound device '0:0:0:0' to driver 'sr'
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 5
bus ide: add driver ide-scsi
bus pci: add driver CMD64x IDE
CMD646: IDE controller at PCI slot 0000:01:01.0
CMD646: chipset revision 7
CMD646: chipset revision 0x07, UltraDMA Capable
CMD646: 100% native mode on irq 26
    ide1: BM-DMA at 0x1050-0x1057, BIOS settings: hdc:pio, hdd:pio
    ide2: BM-DMA at 0x1058-0x105f, BIOS settings: hde:pio, hdf:pio
Probing IDE interface ide1...
hdc: Maxtor 90648D3, ATA DISK drive
Unhandled interrupt 1a, disabled
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=3D=
xx
ide1 at 0x1090-0x1097,0x1082 on irq 26
bus ide: add device 1.0
Probing IDE interface ide2...
ide2: Wait for ready failed before probe !
Module cmd64x cannot be unloaded due to unsafe usage in include/linux/modul=
e.h:483
bound device '0000:01:01.0' to driver 'CMD64x IDE'
hdc: max request size: 128KiB
hdc: 12656448 sectors (6480 MB) w/512KiB Cache, CHS=3D12556/16/63, UDMA(33)
 hdc:<6>hub 1-0:1.0: new USB device on port 1, assigned address 2
 [mac] hdc1 hdc2 hdc3 hdc4 hdc5 hdc6 hdc7 hdc8 hdc9 hdc10 hdc11
bus usb: add device 1-1
bound device '1-1' to driver 'usb'
bus ide: add driver ide-disk
bus usb: add device 1-1:1.0
hub 1-1:1.0: USB hub found
hub 1-1:1.0: 4 ports detected
bound device '1-1:1.0' to driver 'hub'
hub 1-1:1.0: new USB device on port 1, assigned address 3
bus usb: add device 1-1.1
bound device '1-1.1' to driver 'usb'
bus usb: add device 1-1.1:1.0
input: USB HID v1.00 Keyboard [Alps Electric M2452] on usb-0000:01:06.0-1.1
bound device '1-1.1:1.0' to driver 'hid'
hub 1-1:1.0: new USB device on port 2, assigned address 4
bus usb: add device 1-1.2
bound device '1-1.2' to driver 'usb'
bus usb: add device 1-1.2:1.0
input: USB HID v1.00 Mouse [Logitech M4848] on usb-0000:01:06.0-1.2
bound device '1-1.2:1.0' to driver 'hid'
VFS: Can't find ext2 filesystem on dev hdc11.
cramfs: wrong magic
VFS: Can't find a Minix or Minix V2 filesystem on device hdc11.
found reiserfs format "3.6" with standard journal
Reiserfs journal params: device hdc11, size 8192, journal first block 18, m=
ax trans len 1024, max batch 900, max commit age 30, max trans age 30
reiserfs: checking transaction log (hdc11) for (hdc11)
Using r5 hash to sort names
md: Autodetecting RAID arrays.
md: autorun ...
md: ... autorun DONE.
device-mapper: 4.0.0-ioctl (2003-06-04) initialised: dm@uk.sistina.com
Adding 190336k swap on /dev/hdc8.  Priority:42 extents:1
phy registers:
 1100 7829 7810 0001 00a1 45e1 0003 0000
 0000 0000 0000 0000 0000 0000 0000 0000
 0000 0000 4000 0000 2ffb 0010 0000 0002
 0001 0000 0000 0000 0000 0000 0000 0000
request_module: failed /sbin/modprobe -- net-pf-10. error =3D 256
request_module: failed /sbin/modprobe -- autofs. error =3D 256
request_module: failed /sbin/modprobe -- block-major-2-0. error =3D 256
request_module: failed /sbin/modprobe -- block-major-2-0. error =3D 256
usb 1-1.1: USB disconnect, address 3
bus usb: remove device 1-1.1:1.0
bus usb: remove device 1-1.1
usb 1-1.2: USB disconnect, address 4
bus usb: remove device 1-1.2:1.0
bus usb: remove device 1-1.2
hub 1-1:1.0: new USB device on port 1, assigned address 5
bus usb: add device 1-1.1
bound device '1-1.1' to driver 'usb'
bus usb: add device 1-1.1:1.0
input: USB HID v1.00 Keyboard [Alps Electric M2452] on usb-0000:01:06.0-1.1
bound device '1-1.1:1.0' to driver 'hid'
hub 1-1:1.0: new USB device on port 2, assigned address 6
bus usb: add device 1-1.2
bound device '1-1.2' to driver 'usb'
bus usb: add device 1-1.2:1.0
input: USB HID v1.00 Mouse [Logitech M4848] on usb-0000:01:06.0-1.2
bound device '1-1.2:1.0' to driver 'hid'
request_module: failed /sbin/modprobe -- net-pf-10. error =3D 256
request_module: failed /sbin/modprobe -- net-pf-10. error =3D 256
usb 1-1.1: USB disconnect, address 5
bus usb: remove device 1-1.1:1.0
bus usb: remove device 1-1.1
usb 1-1.2: USB disconnect, address 6
bus usb: remove device 1-1.2:1.0
bus usb: remove device 1-1.2
hub 1-1:1.0: new USB device on port 1, assigned address 7
bus usb: add device 1-1.1
bound device '1-1.1' to driver 'usb'
bus usb: add device 1-1.1:1.0
input: USB HID v1.00 Keyboard [Alps Electric M2452] on usb-0000:01:06.0-1.1
bound device '1-1.1:1.0' to driver 'hid'
hub 1-1:1.0: new USB device on port 2, assigned address 8
bus usb: add device 1-1.2
bound device '1-1.2' to driver 'usb'
bus usb: add device 1-1.2:1.0
input: USB HID v1.00 Mouse [Logitech M4848] on usb-0000:01:06.0-1.2
bound device '1-1.2:1.0' to driver 'hid'
usb 1-1.1: USB disconnect, address 7
bus usb: remove device 1-1.1:1.0
bus usb: remove device 1-1.1
usb 1-1.2: USB disconnect, address 8
bus usb: remove device 1-1.2:1.0
bus usb: remove device 1-1.2
hub 1-1:1.0: new USB device on port 1, assigned address 9
bus usb: add device 1-1.1
bound device '1-1.1' to driver 'usb'
bus usb: add device 1-1.1:1.0
input: USB HID v1.00 Keyboard [Alps Electric M2452] on usb-0000:01:06.0-1.1
bound device '1-1.1:1.0' to driver 'hid'
hub 1-1:1.0: new USB device on port 2, assigned address 10
bus usb: add device 1-1.2
bound device '1-1.2' to driver 'usb'
bus usb: add device 1-1.2:1.0
input: USB HID v1.00 Mouse [Logitech M4848] on usb-0000:01:06.0-1.2
bound device '1-1.2:1.0' to driver 'hid'
usb 1-1.1: USB disconnect, address 9
bus usb: remove device 1-1.1:1.0
bus usb: remove device 1-1.1
usb 1-1.2: USB disconnect, address 10
bus usb: remove device 1-1.2:1.0
bus usb: remove device 1-1.2
hub 1-1:1.0: new USB device on port 1, assigned address 11
bus usb: add device 1-1.1
bound device '1-1.1' to driver 'usb'
bus usb: add device 1-1.1:1.0
input: USB HID v1.00 Keyboard [Alps Electric M2452] on usb-0000:01:06.0-1.1
bound device '1-1.1:1.0' to driver 'hid'
hub 1-1:1.0: new USB device on port 2, assigned address 12
bus usb: add device 1-1.2
bound device '1-1.2' to driver 'usb'
bus usb: add device 1-1.2:1.0
input: USB HID v1.00 Mouse [Logitech M4848] on usb-0000:01:06.0-1.2
bound device '1-1.2:1.0' to driver 'hid'
bus type 'i2c' registered
bus i2c: add driver i2c_adapter
bus type 'ieee1394' registered
bus ieee1394: add driver ieee1394_host
bus ieee1394: add driver ieee1394_node
bus pci: add driver pcilynx
PCI: Enabling device 0000:01:00.0 (0014 -> 0016)
bus ieee1394: add device fw-host0
bound device 'fw-host0' to driver 'ieee1394_host'
pcilynx0: allocated PCL memory 4096 Bytes @ 0xcb1a5000
pcilynx0: allocated interrupt 21
pcilynx0: remapped memory spaces reg 0xd2222000, rom 0xd225d000, ram 0xd223=
b000, aux 0xd224c000
Machine check in kernel mode.
Caused by (from SRR1=3D41030): Transfer error ack signal
Oops: machine check, sig: 7 [#1]
NIP: D2234164 LR: D2235BC0 SP: CB081B10 REGS: cb081a60 TRAP: 0200    Not ta=
inted
MSR: 00041030 EE: 0 PR: 0 FP: 0 ME: 1 IR/DR: 11
TASK =3D cf44da00[5313] 'modprobe' Last syscall: 128=20
GPR00: 82000000 CB081B10 CF44DA00 FFFFFFFF 00000200 00000000 00000002 019D6=
412=20
GPR08: 01A68BD1 D2222F0C 00000000 D2222000 C0290000 1001CDE0 00000001 00000=
000=20
GPR16: 00000000 00000000 00000000 10001744 100189E0 100161CC 00000000 00000=
001=20
GPR24: 10019400 00000000 00000000 CB00C000 00000005 C1878C00 00009032 CB00D=
C8C=20
Call trace:
 [d2235bc0] add_card+0x358/0xa4c [pcilynx]
 [c00d58f0] pci_device_probe_static+0x64/0x80
 [c00d595c] __pci_device_probe+0x50/0x70
 [c00d59ac] pci_device_probe+0x30/0x60
 [c00f8e70] bus_match+0x50/0x8c
 [c00f8ff0] driver_attach+0x88/0xc8
 [c00f9388] bus_add_driver+0xa4/0xf4
 [c00f981c] driver_register+0x30/0x40
 [c00d5c3c] pci_register_driver+0x70/0xac
 [d213f024] pcilynx_init+0x24/0xd0 [pcilynx]
 [c0033824] sys_init_module+0x1ac/0x33c
 [c000794c] ret_from_syscall+0x0/0x4c

0000:00:00.0 Host bridge: Motorola MPC106 [Grackle] (rev 40)
	Flags: bus master, fast devsel, latency 0

0000:00:0d.0 PCI bridge: Digital Equipment Corporation DECchip 21154 (rev 0=
2) (prog-if 00 [Normal decode])
	Flags: bus master, 66Mhz, medium devsel, latency 64
	Bus: primary=3D00, secondary=3D01, subordinate=3D01, sec-latency=3D32
	I/O behind bridge: 00001000-00001fff
	Memory behind bridge: 80800000-808fffff
	Expansion ROM at 00001000 [disabled] [size=3D4K]
	Capabilities: [dc] Power Management version 1

0000:00:10.0 VGA compatible controller: ATI Technologies Inc Rage 128 RE/SG=
 (prog-if 00 [VGA])
	Subsystem: Unknown device b530:0408
	Flags: bus master, stepping, 66Mhz, medium devsel, latency 16, IRQ 22
	Memory at 88000000 (32-bit, prefetchable) [size=3D80920000]
	I/O ports at 2000 [size=3D256]
	Memory at 80900000 (32-bit, non-prefetchable) [size=3D16K]
	Expansion ROM at 00020000 [disabled]
	Capabilities: [5c] Power Management version 1

0000:01:00.0 FireWire (IEEE 1394): Texas Instruments PCILynx/PCILynx2 IEEE =
1394 Link Layer Controller (rev 02) (prog-if 00 [Generic])
	Subsystem: Apple Computer Inc.: Unknown device 001c
	Flags: bus master, medium devsel, latency 16, IRQ 21
	Memory at 80881000 (32-bit, non-prefetchable) [size=3D80890000]
	Memory at 808b0000 (32-bit, non-prefetchable) [size=3D64K]
	Memory at 808a0000 (32-bit, non-prefetchable) [size=3D64K]
	Expansion ROM at 00010000 [disabled]

0000:01:01.0 IDE interface: CMD Technology Inc PCI0646 (rev 07) (prog-if 8f=
 [Master SecP SecO PriP PriO])
	Subsystem: CMD Technology Inc PCI0646
	Flags: bus master, medium devsel, latency 64, IRQ 26
	I/O ports at 1090
	I/O ports at 1080 [size=3D4]
	I/O ports at 1070 [size=3D8]
	I/O ports at 1060 [size=3D4]
	I/O ports at 1050 [size=3D16]
	Capabilities: [60] Power Management version 1

0000:01:05.0 Class ff00: Apple Computer Inc. Paddington Mac I/O
	Flags: bus master, medium devsel, latency 16
	Memory at 80800000 (32-bit, non-prefetchable)

0000:01:06.0 USB Controller: OPTi Inc. 82C861 (rev 10) (prog-if 10 [OHCI])
	Subsystem: OPTi Inc. 82C861
	Flags: bus master, medium devsel, latency 16, IRQ 28
	Memory at 80880000 (32-bit, non-prefetchable)

pear:~ # lsmod
Module                  Size  Used by
pcilynx                22240  1=20
ieee1394              314272  1 pcilynx
i2c_algo_bit           11976  1 pcilynx
i2c_core               29540  2 pcilynx,i2c_algo_bit
autofs                 18816  2=20
dm_mod                 48932  0=20
reiserfs              293748  1=20
ide_disk               20608  3=20
cmd64x                 13880  1 [unsafe]
ide_scsi               18468  0=20
bmac                   18480  0=20
st                     43284  0=20
sr_mod                 22464  0=20
sg                     36560  0=20
sd_mod                 20736  0=20
scsi_mod              146688  5 ide_scsi,st,sr_mod,sg,sd_mod
cdrom                  42460  1 sr_mod
netlink_dev             4388  0=20
af_packet              24168  2=20
unix                   31764  168=20
sungem                 36416  0=20
sungem_phy             10112  1 sungem
hid                    40192  0=20
ohci_hcd               22016  0=20
usbcore               133068  4 hid,ohci_hcd


--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG


-------------------------------------------------------
This SF.net email is sponsored by: Perforce Software.
Perforce is the Fast Software Configuration Management System offering
advanced branching capabilities and atomic changes on 50+ platforms.
Free Eval! http://www.perforce.com/perforce/loadprog.html
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--sm4nu43k4a2Rpi4c--



