Message-ID: <20040217064547.93940.qmail@web21405.mail.yahoo.com>
From: Secure Z <securez1984@yahoo.com>
Subject: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="0-1758760873-1077000347=:93711"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 16 22:50:03 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

--0-1758760873-1077000347=:93711
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

I have just reloaded my Toshiba laptop (model
Satellite 5105) with Fedora Core 1 and I'm unable to
get the Firewire disk to respond. The initial files,
"messages" and "dmesg", are attached. I have already
installed kernel 2.6.3-rc3 with the latest SVN update
to the ieee1394 drivers on 02/16/2004. I also took out
ACPI support from the kernel. The external Firewire
hard drive still does not show up. I know that the
other dual-booted side of the laptop running WinXP
supports this Firewire drive (ADS Tech Model DLX-185)
just fine.

Are there any obvious things I may have missed?

Thanks for your help in this matter.
Secure Z
########################################################
# lspci
00:00.0 Host bridge: Intel Corp. 82845 845 (Brookdale)
Chipset Host Bridge (rev 04)
00:01.0 PCI bridge: Intel Corp. 82845 845 (Brookdale)
Chipset AGP Bridge (rev 04)
00:1d.0 USB Controller: Intel Corp. 82801CA/CAM USB
(Hub #1) (rev 02)
00:1d.1 USB Controller: Intel Corp. 82801CA/CAM USB
(Hub #2) (rev 02)
00:1d.2 USB Controller: Intel Corp. 82801CA/CAM USB
(Hub #3) (rev 02)
00:1e.0 PCI bridge: Intel Corp. 82801BAM/CAM PCI
Bridge (rev 42)
00:1f.0 ISA bridge: Intel Corp. 82801CAM ISA Bridge
(LPC) (rev 02)
00:1f.1 IDE interface: Intel Corp. 82801CAM IDE U100
(rev 02)
00:1f.5 Multimedia audio controller: Intel Corp.
82801CA/CAM AC'97 Audio Controller (rev 02)
00:1f.6 Modem: Intel Corp. 82801CA/CAM AC'97 Modem
Controller (rev 02)
01:00.0 VGA compatible controller: nVidia Corporation
NV17 [GeForce4 440 Go] (rev a3)
02:07.0 FireWire (IEEE 1394): Texas Instruments
TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link)
02:08.0 Ethernet controller: Intel Corp. 82801CAM
(ICH3) PRO/100 VE (LOM) Ethernet Controller (rev 42)
02:0a.0 CardBus bridge: Texas Instruments PCI1410 PC
card Cardbus Controller (rev 01)
02:0b.0 CardBus bridge: Toshiba America Info Systems
ToPIC95 PCI to Cardbus Bridge with ZV Support (rev 32)
02:0b.1 CardBus bridge: Toshiba America Info Systems
ToPIC95 PCI to Cardbus Bridge with ZV Support (rev 32)
02:0c.0 System peripheral: Toshiba America Info
Systems TC6371AF SmartMedia Controller (rev 03)
02:0d.0 System peripheral: Toshiba America Info
Systems SD TypA Controller (rev 03)

# lsmod
Module                  Size  Used by
snd_pcm_oss            52900  0
snd_mixer_oss          19712  1 snd_pcm_oss
snd_intel8x0           32644  0
snd_ac97_codec         61700  1 snd_intel8x0
snd_pcm                97956  2
snd_pcm_oss,snd_intel8x0
snd_timer              25604  1 snd_pcm
snd_page_alloc         12164  2 snd_intel8x0,snd_pcm
snd_mpu401_uart         7936  1 snd_intel8x0
snd_rawmidi            24736  1 snd_mpu401_uart
snd_seq_device          8200  1 snd_rawmidi
snd                    53988  9
snd_pcm_oss,snd_mixer_oss,snd_intel8x0,snd_ac97_codec,snd_pcm,snd_timer,snd_mpu401_uart,snd_rawmidi,snd_seq_device
soundcore               9952  1 snd
sd_mod                 14112  0
raw1394                32620  0
sbp2                   25224  0
ohci1394               35716  0
ieee1394              312504  3 raw1394,sbp2,ohci1394
lp                     10180  0
parport                28384  1 lp
irda                  202048  0
autofs                 16896  0
orinoco_cs              9352  1
orinoco                43020  1 orinoco_cs
hermes                  8704  2 orinoco_cs,orinoco
ds                     16004  7 orinoco_cs
yenta_socket           17024  1
pcmcia_core            69344  3
orinoco_cs,ds,yenta_socket
e100                   61064  0
microcode               6816  0
ide_scsi               15108  1
ide_cd                 41348  0
sr_mod                 17060  1
scsi_mod               77228  4
sd_mod,sbp2,ide_scsi,sr_mod
cdrom                  38176  2 ide_cd,sr_mod
hid                    32448  0
rtc                    12728  0

__________________________________
Do you Yahoo!?
Yahoo! Finance: Get your refund fast by filing online.
http://taxes.yahoo.com/filing.html
--0-1758760873-1077000347=:93711
Content-Type: text/plain; name="dmesg.txt"
Content-Disposition: inline; filename="dmesg.txt"
Content-Description: dmesg.txt

Linux version 2.6.3-rc3 (root@noone) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Mon Feb 16 23:43:00 CST 2004
BIOS-provided physical RAM map:
 BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
 BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
 BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
 BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
 BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
 BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
 BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
 BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
 BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
 BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
 BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
767MB LOWMEM available.
On node 0 totalpages: 196560
  DMA zone: 4096 pages, LIFO batch:1
  Normal zone: 192464 pages, LIFO batch:16
  HighMem zone: 0 pages, LIFO batch:1
DMI 2.3 present.
Built 1 zonelists
Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb pci=usepirqmask
ide_setup: hdc=ide-scsi
No local APIC present or hardware disabled
Initializing CPU#0
PID hash table entries: 4096 (order 12: 32768 bytes)
Detected 1794.464 MHz processor.
Using tsc for high-res timesource
Console: colour VGA+ 80x25
Memory: 774176k/786240k available (2224k kernel code, 11316k reserved, 887k data, 140k init, 0k highmem)
Checking if this processor honours the WP bit even in supervisor mode... Ok.
Calibrating delay loop... 3547.13 BogoMIPS
Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
CPU:     After generic identify, caps: 3febf9ff 00000000 00000000 00000000
CPU:     After vendor identify, caps: 3febf9ff 00000000 00000000 00000000
CPU: Trace cache: 12K uops, L1 D cache: 8K
CPU: L2 cache: 512K
CPU:     After all inits, caps: 3febf9ff 00000000 00000000 00000080
Intel machine check architecture supported.
Intel machine check reporting enabled on CPU#0.
CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
CPU#0: Thermal monitoring enabled
CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Enabling fast FPU save and restore... done.
Enabling unmasked SIMD FPU exception support... done.
Checking 'hlt' instruction... OK.
POSIX conformance testing by UNIFIX
NET: Registered protocol family 16
EISA bus registered
PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
PCI: Using configuration type 1
mtrr: v2.0 (20020519)
Linux Plug and Play Support v0.97 (c) Adam Belay
Toshiba System Managment Mode driver v1.11 26/9/2001
drivers/usb/core/usb.c: registered new driver usbfs
drivers/usb/core/usb.c: registered new driver hub
PCI: Probing PCI hardware
PCI: Probing PCI hardware (bus 00)
Transparent bridge - 0000:00:1e.0
PCI: Using IRQ router PIIX/ICH [8086/248c] at 0000:00:1f.0
PCI: <NULL> IRQ 6 for device 0000:00:1d.2
PCI: Sharing IRQ 6 with 0000:00:1f.1
PCI: Found IRQ 11 for device 0000:02:0b.0
PCI: Sharing IRQ 11 with 0000:00:1d.0
PCI: Sharing IRQ 11 with 0000:02:0d.0
SBF: Simple Boot Flag extension found and enabled.
SBF: Setting boot flags 0x1
Machine check exception polling timer started.
Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
NTFS driver 2.1.6 [Flags: R/W DEBUG].
udf: registering filesystem
Initializing Cryptographic API
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
pty: 2048 Unix98 ptys configured
Linux agpgart interface v0.100 (c) Dave Jones
agpgart: Detected an Intel i845 Chipset.
agpgart: Maximum main memory to use for agp memory: 690M
agpgart: AGP aperture is 256M @ 0xe0000000
loop: loaded (max 8 devices)
Using anticipatory io scheduler
nbd: registered device at major 43
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
ICH3M: IDE controller at PCI slot 0000:00:1f.1
PCI: Assigned IRQ 11 for device 0000:00:1f.1
PCI: Sharing IRQ 11 with 0000:00:1d.2
ICH3M: chipset revision 2
ICH3M: not 100% native mode: will probe irqs later
    ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
    ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
hda: TOSHIBA MK6021GAS, ATA DISK drive
ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
ide1 at 0x170-0x177,0x376 on irq 15
hda: max request size: 128KiB
hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
 hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
PCI: Found IRQ 11 for device 0000:00:1d.0
PCI: Sharing IRQ 11 with 0000:02:0b.0
PCI: Sharing IRQ 11 with 0000:02:0d.0
uhci_hcd 0000:00:1d.0: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.0 to 64
uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
PCI: Assigned IRQ 11 for device 0000:00:1d.1
uhci_hcd 0000:00:1d.1: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.1 to 64
uhci_hcd 0000:00:1d.1: irq 11, io base 0000ef80
uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
hub 2-0:1.0: USB hub found
hub 2-0:1.0: 2 ports detected
PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
PCI: Found IRQ 11 for device 0000:00:1d.2
PCI: Sharing IRQ 11 with 0000:00:1f.1
uhci_hcd 0000:00:1d.2: UHCI Host Controller
PCI: Setting latency timer of device 0000:00:1d.2 to 64
uhci_hcd 0000:00:1d.2: irq 11, io base 00001000
uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
hub 3-0:1.0: USB hub found
hub 3-0:1.0: 2 ports detected
mice: PS/2 mouse device common for all mice
serio: i8042 AUX port at 0x60,0x64 irq 12
serio: i8042 KBD port at 0x60,0x64 irq 1
input: AT Translated Set 2 keyboard on isa0060/serio0
NET: Registered protocol family 2
IP: routing cache hash table of 8192 buckets, 64Kbytes
TCP: Hash tables configured (established 262144 bind 65536)
NET: Registered protocol family 1
NET: Registered protocol family 17
EXT3-fs: INFO: recovery required on readonly filesystem.
EXT3-fs: write access will be enabled during recovery.
usb 1-2: new full speed USB device using address 2
usb 2-2: new full speed USB device using address 2
kjournald starting.  Commit interval 5 seconds
EXT3-fs: hda5: orphan cleanup on readonly fs
ext3_orphan_cleanup: deleting unreferenced inode 2114502
ext3_orphan_cleanup: deleting unreferenced inode 2114501
ext3_orphan_cleanup: deleting unreferenced inode 2113637
EXT3-fs: hda5: 3 orphan inodes deleted
EXT3-fs: recovery complete.
EXT3-fs: mounted filesystem with ordered data mode.
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 140k freed
Real Time Clock Driver v1.12
drivers/usb/core/usb.c: registered new driver hiddev
input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
drivers/usb/core/usb.c: registered new driver hid
drivers/usb/input/hid-core.c: v2.0:USB HID core driver
EXT3 FS on hda5, internal journal
Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda2, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on hda6, internal journal
EXT3-fs: mounted filesystem with ordered data mode.
NTFS volume version 3.1.
SCSI subsystem initialized
ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
scsi0 : SCSI host adapter emulation for IDE ATAPI devices
  Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
  Type:   CD-ROM                             ANSI SCSI revision: 02
sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Uniform CD-ROM driver Revision: 3.20
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 0, lun 0
IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
microcode: error! Bad data in microcode data file
microcode: Error in the microcode data
ip_tables: (C) 2000-2002 Netfilter core team
Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Copyright (c) 2003 Intel Corporation

PCI: Assigned IRQ 11 for device 0000:02:08.0
e100: selftest OK.
e100: eth0: Intel(R) PRO/100 Network Connection
  Hardware receive checksums enabled

ip_tables: (C) 2000-2002 Netfilter core team
e100: eth0 NIC Link is Up 100 Mbps Full duplex
Linux Kernel Card Services
  options:  [pci] [cardbus] [pm]
PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
PCI: Assigned IRQ 11 for device 0000:02:0a.0
Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Yenta: Using CSCINT to route CSC interrupts to PCI
Yenta: Routing CardBus interrupts to PCI
spurious 8259A interrupt: IRQ7.
Yenta: ISA IRQ mask 0x0000, PCI irq 11
Socket status: 30000010
PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
PCI: Found IRQ 11 for device 0000:02:0b.0
PCI: Sharing IRQ 11 with 0000:00:1d.0
PCI: Sharing IRQ 11 with 0000:02:0d.0
Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Yenta: ISA IRQ mask 0x0408, PCI irq 11
Socket status: 30000007
PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
PCI: Assigned IRQ 11 for device 0000:02:0b.1
PCI: Sharing IRQ 11 with 0000:00:1f.5
PCI: Sharing IRQ 11 with 0000:00:1f.6
PCI: Sharing IRQ 11 with 0000:02:0c.0
Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Yenta: ISA IRQ mask 0x0408, PCI irq 11
Socket status: 30000007
cs: IO port probe 0x0c00-0x0cff: clean.
cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
cs: IO port probe 0x0a00-0x0aff: clean.
cs: memory probe 0xa0000000-0xa0ffffff: clean.
UDF-fs DEBUG fs/udf/lowlevel.c:57:udf_get_last_session: XA disk: no, vol_desc_start=0
UDF-fs DEBUG fs/udf/super.c:1544:udf_fill_super: Multi-session=0
UDF-fs DEBUG fs/udf/super.c:532:udf_vrs: Starting at sector 16 (2048 byte sectors)
orinoco.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
orinoco_cs.c 0.13e (David Gibson <hermes@gibson.dropbear.id.au> and others)
eth1: Station identity 001f:0001:0008:000a
eth1: Looks like a Lucent/Agere firmware version 8.10
eth1: Ad-hoc demo mode supported
eth1: IEEE standard IBSS ad-hoc mode supported
eth1: WEP supported, 104-bit key
eth1: MAC address 00:02:2D:6B:20:E9
eth1: Station name "HERMES I"
eth1: ready
eth1: index 0x01: Vcc 3.3, irq 11, io 0x0100-0x013f
UDF-fs DEBUG fs/udf/super.c:559:udf_vrs: ISO9660 Primary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:562:udf_vrs: ISO9660 Supplementary Volume Descriptor found
UDF-fs DEBUG fs/udf/super.c:568:udf_vrs: ISO9660 Volume Descriptor Set Terminator found
UDF-fs: No VRS found
ISO 9660 Extensions: Microsoft Joliet Level 3
ISO 9660 Extensions: RRIP_1991A
irda_init()
NET: Registered protocol family 23
lp: driver loaded but no devices found
ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
PCI: Assigned IRQ 11 for device 0000:02:07.0
PCI: Setting latency timer of device 0000:02:07.0 to 64
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
ieee1394: Node manager called hpsb_create_hostinfo when hostinfo already exists
ieee1394: NodeMgr: out of memory in add host
sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
PCI: Enabling device 0000:00:1f.5 (0000 -> 0001)
PCI: Found IRQ 11 for device 0000:00:1f.5
PCI: Sharing IRQ 11 with 0000:00:1f.6
PCI: Sharing IRQ 11 with 0000:02:0b.1
PCI: Sharing IRQ 11 with 0000:02:0c.0
PCI: Setting latency timer of device 0000:00:1f.5 to 64
MC'97 1 converters and GPIO not ready (0xf200)
intel8x0_measure_ac97_clock: measured 49503 usecs
intel8x0: clocking to 48000

--0-1758760873-1077000347=:93711
Content-Type: text/plain; name="messages.txt"
Content-Disposition: inline; filename="messages.txt"
Content-Description: messages.txt

Feb 17 00:17:27 noone syslogd 1.4.1: restart.
Feb 17 00:17:27 noone syslog: syslogd startup succeeded
Feb 17 00:17:27 noone kernel: klogd 1.4.1, log source = /proc/kmsg started.
Feb 17 00:17:27 noone kernel: Linux version 2.6.3-rc3 (root@noone.notme.org) (gcc version 3.3.2 20031022 (Red Hat Linux 3.3.2-1)) #1 Mon Feb 16 23:43:00 CST 2004
Feb 17 00:17:27 noone kernel: BIOS-provided physical RAM map:
Feb 17 00:17:27 noone kernel:  BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 000000000009fc00 - 00000000000a0000 (reserved)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 00000000000e0000 - 00000000000eee00 (reserved)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 00000000000eee00 - 00000000000ef000 (ACPI NVS)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 00000000000ef000 - 0000000000100000 (reserved)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 0000000000100000 - 000000002ffd0000 (usable)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 000000002ffd0000 - 000000002ffe0000 (ACPI data)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 000000002ffe0000 - 0000000030000000 (reserved)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 00000000feda0000 - 00000000fedc0000 (reserved)
Feb 17 00:17:27 noone syslog: klogd startup succeeded
Feb 17 00:17:27 noone kernel:  BIOS-e820: 00000000ffb80000 - 00000000ffc00000 (reserved)
Feb 17 00:17:27 noone kernel:  BIOS-e820: 00000000fff80000 - 0000000100000000 (reserved)
Feb 17 00:17:27 noone irqbalance: irqbalance startup succeeded
Feb 17 00:17:27 noone kernel: 767MB LOWMEM available.
Feb 17 00:17:27 noone kernel: On node 0 totalpages: 196560
Feb 17 00:17:27 noone kernel:   DMA zone: 4096 pages, LIFO batch:1
Feb 17 00:17:27 noone kernel:   Normal zone: 192464 pages, LIFO batch:16
Feb 17 00:17:27 noone kernel:   HighMem zone: 0 pages, LIFO batch:1
Feb 17 00:17:27 noone kernel: DMI 2.3 present.
Feb 17 00:17:27 noone kernel: Built 1 zonelists
Feb 17 00:17:27 noone kernel: Kernel command line: ro root=/dev/hda5 hdc=ide-scsi rhgb pci=usepirqmask
Feb 17 00:17:27 noone kernel: ide_setup: hdc=ide-scsi
Feb 17 00:17:27 noone portmap: portmap startup succeeded
Feb 17 00:17:27 noone kernel: No local APIC present or hardware disabled
Feb 17 00:17:27 noone kernel: Initializing CPU#0
Feb 17 00:17:27 noone random: Initializing random number generator:  succeeded
Feb 17 00:17:27 noone kernel: PID hash table entries: 4096 (order 12: 32768 bytes)
Feb 17 00:17:27 noone kernel: Detected 1794.464 MHz processor.
Feb 17 00:17:28 noone kernel: Using tsc for high-res timesource
Feb 17 00:17:28 noone kernel: Console: colour VGA+ 80x25
Feb 17 00:17:28 noone kernel: Memory: 774176k/786240k available (2224k kernel code, 11316k reserved, 887k data, 140k init, 0k highmem)
Feb 17 00:17:28 noone kernel: Checking if this processor honours the WP bit even in supervisor mode... Ok.
Feb 17 00:17:28 noone pcmcia: Starting PCMCIA services:
Feb 17 00:17:28 noone kernel: Calibrating delay loop... 3547.13 BogoMIPS
Feb 17 00:17:28 noone kernel: Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Feb 17 00:17:28 noone kernel: Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Feb 17 00:17:28 noone kernel: Mount-cache hash table entries: 512 (order: 0, 4096 bytes)
Feb 17 00:17:28 noone kernel: CPU: Trace cache: 12K uops, L1 D cache: 8K
Feb 17 00:17:28 noone kernel: CPU: L2 cache: 512K
Feb 17 00:17:28 noone kernel: Intel machine check architecture supported.
Feb 17 00:17:28 noone kernel: Intel machine check reporting enabled on CPU#0.
Feb 17 00:17:28 noone kernel: CPU#0: Intel P4/Xeon Extended MCE MSRs (12) available
Feb 17 00:17:28 noone kernel: CPU#0: Thermal monitoring enabled
Feb 17 00:17:28 noone kernel: CPU: Intel(R) Pentium(R) 4 Mobile CPU 1.80GHz stepping 04
Feb 17 00:17:28 noone kernel: Enabling fast FPU save and restore... done.
Feb 17 00:17:28 noone kernel: Enabling unmasked SIMD FPU exception support... done.
Feb 17 00:17:28 noone kernel: Checking 'hlt' instruction... OK.
Feb 17 00:17:28 noone kernel: POSIX conformance testing by UNIFIX
Feb 17 00:17:28 noone kernel: NET: Registered protocol family 16
Feb 17 00:17:28 noone kernel: EISA bus registered
Feb 17 00:17:28 noone kernel: PCI: PCI BIOS revision 2.10 entry at 0xfcd8a, last bus=5
Feb 17 00:17:28 noone kernel: PCI: Using configuration type 1
Feb 17 00:17:28 noone kernel: mtrr: v2.0 (20020519)
Feb 17 00:17:28 noone kernel: Linux Plug and Play Support v0.97 (c) Adam Belay
Feb 17 00:17:28 noone kernel: Toshiba System Managment Mode driver v1.11 26/9/2001
Feb 17 00:17:28 noone kernel: drivers/usb/core/usb.c: registered new driver usbfs
Feb 17 00:17:28 noone kernel: drivers/usb/core/usb.c: registered new driver hub
Feb 17 00:17:28 noone kernel: PCI: Probing PCI hardware
Feb 17 00:17:28 noone kernel: PCI: Probing PCI hardware (bus 00)
Feb 17 00:17:28 noone kernel: Transparent bridge - 0000:00:1e.0
Feb 17 00:17:28 noone kernel: PCI: Using IRQ router PIIX/ICH [8086/248c] at 0000:00:1f.0
Feb 17 00:17:28 noone kernel: PCI: <NULL> IRQ 6 for device 0000:00:1d.2
Feb 17 00:17:28 noone kernel: PCI: Sharing IRQ 6 with 0000:00:1f.1
Feb 17 00:17:28 noone kernel: PCI: Found IRQ 11 for device 0000:02:0b.0
Feb 17 00:17:28 noone kernel: PCI: Sharing IRQ 11 with 0000:00:1d.0
Feb 17 00:17:28 noone kernel: PCI: Sharing IRQ 11 with 0000:02:0d.0
Feb 17 00:17:28 noone kernel: SBF: Simple Boot Flag extension found and enabled.
Feb 17 00:17:28 noone kernel: SBF: Setting boot flags 0x1
Feb 17 00:17:28 noone kernel: Machine check exception polling timer started.
Feb 17 00:17:28 noone kernel: Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
Feb 17 00:17:28 noone kernel: NTFS driver 2.1.6 [Flags: R/W DEBUG].
Feb 17 00:17:28 noone kernel: udf: registering filesystem
Feb 17 00:17:28 noone kernel: Initializing Cryptographic API
Feb 17 00:17:28 noone kernel: isapnp: Scanning for PnP cards...
Feb 17 00:17:28 noone kernel: isapnp: No Plug & Play device found
Feb 17 00:17:28 noone kernel: pty: 2048 Unix98 ptys configured
Feb 17 00:17:28 noone kernel: Linux agpgart interface v0.100 (c) Dave Jones
Feb 17 00:17:28 noone kernel: agpgart: Detected an Intel i845 Chipset.
Feb 17 00:17:28 noone kernel: agpgart: Maximum main memory to use for agp memory: 690M
Feb 17 00:17:28 noone kernel: agpgart: AGP aperture is 256M @ 0xe0000000
Feb 17 00:17:28 noone kernel: loop: loaded (max 8 devices)
Feb 17 00:17:28 noone kernel: Using anticipatory io scheduler
Feb 17 00:17:28 noone kernel: nbd: registered device at major 43
Feb 17 00:17:28 noone kernel: Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
Feb 17 00:17:28 noone kernel: ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
Feb 17 00:17:28 noone kernel: ICH3M: IDE controller at PCI slot 0000:00:1f.1
Feb 17 00:17:28 noone kernel: PCI: Assigned IRQ 11 for device 0000:00:1f.1
Feb 17 00:17:28 noone kernel: PCI: Sharing IRQ 11 with 0000:00:1d.2
Feb 17 00:17:28 noone kernel: ICH3M: chipset revision 2
Feb 17 00:17:28 noone kernel: ICH3M: not 100%% native mode: will probe irqs later
Feb 17 00:17:28 noone kernel:     ide0: BM-DMA at 0xcfa0-0xcfa7, BIOS settings: hda:DMA, hdb:pio
Feb 17 00:17:28 noone kernel:     ide1: BM-DMA at 0xcfa8-0xcfaf, BIOS settings: hdc:DMA, hdd:pio
Feb 17 00:17:28 noone kernel: hda: TOSHIBA MK6021GAS, ATA DISK drive
Feb 17 00:17:28 noone kernel: ide0 at 0x1f0-0x1f7,0x3f6 on irq 14
Feb 17 00:17:28 noone kernel: hdc: UJDA730 DVD/CDRW, ATAPI CD/DVD-ROM drive
Feb 17 00:17:28 noone kernel: ide1 at 0x170-0x177,0x376 on irq 15
Feb 17 00:17:28 noone kernel: hda: max request size: 128KiB
Feb 17 00:17:28 noone kernel: hda: 117210240 sectors (60011 MB), CHS=65535/16/63, UDMA(100)
Feb 17 00:17:28 noone kernel:  hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
Feb 17 00:17:28 noone kernel: drivers/usb/host/uhci-hcd.c: USB Universal Host Controller Interface driver v2.1
Feb 17 00:17:28 noone kernel: PCI: Found IRQ 11 for device 0000:00:1d.0
Feb 17 00:17:28 noone kernel: PCI: Sharing IRQ 11 with 0000:02:0b.0
Feb 17 00:17:28 noone kernel: PCI: Sharing IRQ 11 with 0000:02:0d.0
Feb 17 00:17:28 noone kernel: uhci_hcd 0000:00:1d.0: UHCI Host Controller
Feb 17 00:17:28 noone kernel: uhci_hcd 0000:00:1d.0: irq 11, io base 0000efe0
Feb 17 00:17:28 noone kernel: uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 1
Feb 17 00:17:28 noone kernel: hub 1-0:1.0: USB hub found
Feb 17 00:17:28 noone kernel: hub 1-0:1.0: 2 ports detected
Feb 17 00:17:28 noone kernel: PCI: Assigned IRQ 11 for device 0000:00:1d.1
Feb 17 00:17:28 noone kernel: uhci_hcd 0000:00:1d.1: UHCI Host Controller
Feb 17 00:17:29 noone kernel: uhci_hcd 0000:00:1d.1: irq 11, io base 0000ef80
Feb 17 00:17:29 noone kernel: uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 2
Feb 17 00:17:29 noone kernel: hub 2-0:1.0: USB hub found
Feb 17 00:17:29 noone kernel: hub 2-0:1.0: 2 ports detected
Feb 17 00:17:29 noone kernel: PCI: Enabling device 0000:00:1d.2 (0000 -> 0001)
Feb 17 00:17:29 noone kernel: PCI: Found IRQ 11 for device 0000:00:1d.2
Feb 17 00:17:29 noone kernel: PCI: Sharing IRQ 11 with 0000:00:1f.1
Feb 17 00:17:29 noone kernel: uhci_hcd 0000:00:1d.2: UHCI Host Controller
Feb 17 00:17:29 noone kernel: uhci_hcd 0000:00:1d.2: irq 11, io base 00001000
Feb 17 00:17:29 noone kernel: uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 3
Feb 17 00:17:29 noone kernel: hub 3-0:1.0: USB hub found
Feb 17 00:17:29 noone kernel: hub 3-0:1.0: 2 ports detected
Feb 17 00:17:29 noone kernel: mice: PS/2 mouse device common for all mice
Feb 17 00:17:29 noone kernel: serio: i8042 AUX port at 0x60,0x64 irq 12
Feb 17 00:17:29 noone kernel: serio: i8042 KBD port at 0x60,0x64 irq 1
Feb 17 00:17:29 noone kernel: input: AT Translated Set 2 keyboard on isa0060/serio0
Feb 17 00:17:29 noone kernel: NET: Registered protocol family 2
Feb 17 00:17:29 noone kernel: IP: routing cache hash table of 8192 buckets, 64Kbytes
Feb 17 00:17:29 noone kernel: TCP: Hash tables configured (established 262144 bind 65536)
Feb 17 00:17:29 noone kernel: NET: Registered protocol family 1
Feb 17 00:17:29 noone kernel: NET: Registered protocol family 17
Feb 17 00:17:29 noone kernel: EXT3-fs: INFO: recovery required on readonly filesystem.
Feb 17 00:17:29 noone kernel: EXT3-fs: write access will be enabled during recovery.
Feb 17 00:17:29 noone kernel: usb 1-2: new full speed USB device using address 2
Feb 17 00:17:29 noone kernel: usb 2-2: new full speed USB device using address 2
Feb 17 00:17:29 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 00:17:29 noone kernel: EXT3-fs: hda5: orphan cleanup on readonly fs
Feb 17 00:17:29 noone kernel: EXT3-fs: hda5: 3 orphan inodes deleted
Feb 17 00:17:29 noone kernel: EXT3-fs: recovery complete.
Feb 17 00:17:29 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 00:17:29 noone kernel: VFS: Mounted root (ext3 filesystem) readonly.
Feb 17 00:17:29 noone kernel: Freeing unused kernel memory: 140k freed
Feb 17 00:17:29 noone kernel: Real Time Clock Driver v1.12
Feb 17 00:17:29 noone kernel: drivers/usb/core/usb.c: registered new driver hiddev
Feb 17 00:17:29 noone kernel: input: USB HID v1.00 Mouse [Synaptics Inc. Synaptics cPad] on usb-0000:00:1d.1-2
Feb 17 00:17:29 noone kernel: drivers/usb/core/usb.c: registered new driver hid
Feb 17 00:17:29 noone kernel: drivers/usb/input/hid-core.c: v2.0:USB HID core driver
Feb 17 00:17:29 noone kernel: EXT3 FS on hda5, internal journal
Feb 17 00:17:29 noone kernel: Adding 1028152k swap on /dev/hda3.  Priority:-1 extents:1
Feb 17 00:17:29 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 00:17:29 noone kernel: EXT3 FS on hda2, internal journal
Feb 17 00:17:29 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 00:17:29 noone kernel: kjournald starting.  Commit interval 5 seconds
Feb 17 00:17:29 noone kernel: EXT3 FS on hda6, internal journal
Feb 17 00:17:29 noone kernel: EXT3-fs: mounted filesystem with ordered data mode.
Feb 17 00:17:29 noone kernel: NTFS volume version 3.1.
Feb 17 00:17:29 noone kernel: SCSI subsystem initialized
Feb 17 00:17:29 noone kernel: ide-scsi is deprecated for cd burning! Use ide-cd and give dev=/dev/hdX as device
Feb 17 00:17:29 noone kernel: scsi0 : SCSI host adapter emulation for IDE ATAPI devices
Feb 17 00:17:29 noone kernel:   Vendor: MATSHITA  Model: UJDA730 DVD/CDRW  Rev: 1.00
Feb 17 00:17:29 noone kernel:   Type:   CD-ROM                             ANSI SCSI revision: 02
Feb 17 00:17:29 noone kernel: sr0: scsi3-mmc drive: 24x/24x writer cd/rw xa/form2 cdda tray
Feb 17 00:17:29 noone kernel: Uniform CD-ROM driver Revision: 3.20
Feb 17 00:17:29 noone kernel: IA-32 Microcode Update Driver: v1.13 <tigran@veritas.com>
Feb 17 00:17:29 noone kernel: microcode: error! Bad data in microcode data file
Feb 17 00:17:29 noone kernel: microcode: Error in the microcode data
Feb 17 00:17:29 noone kernel: ip_tables: (C) 2000-2002 Netfilter core team
Feb 17 00:17:29 noone kernel: Intel(R) PRO/100 Network Driver - version 2.3.36-k1
Feb 17 00:17:29 noone kernel: Copyright (c) 2003 Intel Corporation
Feb 17 00:17:29 noone kernel: 
Feb 17 00:17:29 noone kernel: PCI: Assigned IRQ 11 for device 0000:02:08.0
Feb 17 00:17:29 noone kernel: e100: eth0: Intel(R) PRO/100 Network Connection
Feb 17 00:17:29 noone kernel:   Hardware receive checksums enabled
Feb 17 00:17:29 noone kernel: 
Feb 17 00:17:29 noone kernel: ip_tables: (C) 2000-2002 Netfilter core team
Feb 17 00:17:29 noone kernel: e100: eth0 NIC Link is Up 100 Mbps Full duplex
Feb 17 00:17:29 noone kernel: Linux Kernel Card Services
Feb 17 00:17:29 noone kernel:   options:  [pci] [cardbus] [pm]
Feb 17 00:17:29 noone kernel: PCI: Enabling device 0000:02:0a.0 (0000 -> 0002)
Feb 17 00:17:29 noone kernel: PCI: Assigned IRQ 11 for device 0000:02:0a.0
Feb 17 00:17:29 noone kernel: Yenta: CardBus bridge found at 0000:02:0a.0 [12a3:ab01]
Feb 17 00:17:29 noone kernel: Yenta: Using CSCINT to route CSC interrupts to PCI
Feb 17 00:17:29 noone kernel: Yenta: Routing CardBus interrupts to PCI
Feb 17 00:17:29 noone kernel: spurious 8259A interrupt: IRQ7.
Feb 17 00:17:29 noone kernel: Yenta: ISA IRQ mask 0x0000, PCI irq 11
Feb 17 00:17:29 noone kernel: Socket status: 30000010
Feb 17 00:17:29 noone kernel: PCI: Enabling device 0000:02:0b.0 (0000 -> 0002)
Feb 17 00:17:29 noone kernel: PCI: Found IRQ 11 for device 0000:02:0b.0
Feb 17 00:17:29 noone kernel: PCI: Sharing IRQ 11 with 0000:00:1d.0
Feb 17 00:17:29 noone pcmcia:  cardmgr.
Feb 17 00:17:29 noone cardmgr[975]: starting, version is 3.1.31
Feb 17 00:17:29 noone kernel: PCI: Sharing IRQ 11 with 0000:02:0d.0
Feb 17 00:17:29 noone rc: Starting pcmcia:  succeeded
Feb 17 00:17:29 noone kernel: Yenta: CardBus bridge found at 0000:02:0b.0 [1179:0001]
Feb 17 00:17:29 noone cardmgr[975]: watching 3 sockets
Feb 17 00:17:29 noone kernel: Yenta: ISA IRQ mask 0x0408, PCI irq 11
Feb 17 00:17:29 noone cardmgr[975]: Card Services release does not match
Feb 17 00:17:29 noone kernel: Socket status: 30000007
Feb 17 00:17:30 noone cardmgr[975]: socket 0: Intersil PRISM2 11 Mbps Wireless Adapter
Feb 17 00:17:30 noone kernel: PCI: Enabling device 0000:02:0b.1 (0000 -> 0002)
Feb 17 00:17:30 noone kernel: PCI: Assigned IRQ 11 for device 0000:02:0b.1
Feb 17 00:17:30 noone kernel: PCI: Sharing IRQ 11 with 0000:00:1f.5
Feb 17 00:17:30 noone kernel: PCI: Sharing IRQ 11 with 0000:00:1f.6
Feb 17 00:17:30 noone kernel: PCI: Sharing IRQ 11 with 0000:02:0c.0
Feb 17 00:17:30 noone kernel: Yenta: CardBus bridge found at 0000:02:0b.1 [1179:0001]
Feb 17 00:17:30 noone kernel: Yenta: ISA IRQ mask 0x0408, PCI irq 11
Feb 17 00:17:30 noone kernel: Socket status: 30000007
Feb 17 00:17:30 noone kernel: cs: IO port probe 0x0c00-0x0cff: clean.
Feb 17 00:17:30 noone kernel: cs: IO port probe 0x0100-0x04ff: excluding 0x1e0-0x1e7 0x3c0-0x3df 0x4d0-0x4d7
Feb 17 00:17:30 noone kernel: cs: IO port probe 0x0a00-0x0aff: clean.
Feb 17 00:17:30 noone kernel: cs: memory probe 0xa0000000-0xa0ffffff: clean.
Feb 17 00:17:30 noone cardmgr[975]: executing: 'modprobe hermes'
Feb 17 00:17:30 noone cardmgr[975]: executing: 'modprobe orinoco'
Feb 17 00:17:30 noone cardmgr[975]: executing: 'modprobe orinoco_cs'
Feb 17 00:17:30 noone cardmgr[975]: executing: './network start eth1'
Feb 17 00:17:32 noone kernel: UDF-fs: No VRS found
Feb 17 00:17:34 noone netfs: Mounting other filesystems:  succeeded
Feb 17 00:17:35 noone autofs: automount startup succeeded
Feb 17 00:17:35 noone smartd[1056]: smartd version 5.21 Copyright (C) 2002-3 Bruce Allen 
Feb 17 00:17:35 noone smartd[1056]: Home page is http://smartmontools.sourceforge.net/  
Feb 17 00:17:35 noone smartd[1056]: Opened configuration file /etc/smartd.conf 
Feb 17 00:17:35 noone smartd[1056]: Configuration file /etc/smartd.conf parsed. 
Feb 17 00:17:35 noone smartd[1056]: Device: /dev/hda, opened 
Feb 17 00:17:35 noone smartd[1056]: Device: /dev/hda, found in smartd database. 
Feb 17 00:17:35 noone smartd[1056]: Device: /dev/hda, is SMART capable. Adding to "monitor" list. 
Feb 17 00:17:35 noone smartd[1056]: Monitoring 1 ATA and 0 SCSI devices 
Feb 17 00:17:35 noone smartd[1058]: smartd has fork()ed into background mode. New PID=1058. 
Feb 17 00:17:35 noone smartd: smartd startup succeeded
Feb 17 00:17:35 noone irda: irattach startup succeeded
Feb 17 00:17:35 noone irattach: Failed to open /dev/ttyS2: No such device
Feb 17 00:17:35 noone irattach: Stopping device /dev/ttyS2
Feb 17 00:17:36 noone kernel: NET: Registered protocol family 23
Feb 17 00:17:36 noone irattach: ioctl(SIOCGIFFLAGS): No such device
Feb 17 00:17:36 noone irattach: exiting ... 
Feb 17 00:17:39 noone kernel: lp: driver loaded but no devices found
Feb 17 00:17:41 noone cups: cupsd startup succeeded
Feb 17 00:17:41 noone sshd:  succeeded
Feb 17 00:17:42 noone xinetd: xinetd startup succeeded
Feb 17 00:17:43 noone xinetd[1333]: xinetd Version 2.3.12 started with libwrap loadavg options compiled in.
Feb 17 00:17:43 noone xinetd[1333]: Started working: 0 available services
Feb 17 00:17:45 noone spamassassin: spamd startup succeeded
Feb 17 00:17:46 noone gpm: gpm startup succeeded
Feb 17 00:17:47 noone crond: crond startup succeeded
Feb 17 00:17:48 noone xfs: xfs startup succeeded
Feb 17 00:17:48 noone anacron: anacron startup succeeded
Feb 17 00:17:48 noone atd: atd startup succeeded
Feb 17 00:17:48 noone xfs: ignoring font path element /usr/X11R6/lib/X11/fonts/cyrillic (unreadable) 
Feb 17 00:17:49 noone messagebus: messagebus startup succeeded
Feb 17 00:17:49 noone ieee1394: Starting FireWire...
Feb 17 00:17:49 noone ieee1394: FATAL: Module scsi_mod already in kernel.
Feb 17 00:17:49 noone kernel: ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
Feb 17 00:17:49 noone kernel: PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
Feb 17 00:17:49 noone kernel: PCI: Assigned IRQ 11 for device 0000:02:07.0
Feb 17 00:17:49 noone kernel: ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 00:17:49 noone kernel: ohci1394: fw-host0: Runaway loop while stopping context: ...
Feb 17 00:17:49 noone last message repeated 3 times
Feb 17 00:17:49 noone kernel: ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
Feb 17 00:17:49 noone kernel: ieee1394: Node manager called hpsb_create_hostinfo when hostinfo already exists
Feb 17 00:17:49 noone kernel: ieee1394: NodeMgr: out of memory in add host
Feb 17 00:17:49 noone kernel: sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
Feb 17 00:17:49 noone kernel: raw1394: /dev/raw1394 device initialized
Feb 17 00:17:49 noone ieee1394: ...you can use the device(s) now
Feb 17 00:17:49 noone rc: Starting ieee1394:  succeeded
Feb 17 00:17:51 noone kernel: ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 17 00:17:53 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 00:17:53 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
Feb 17 00:17:53 noone kernel: atkbd.c: Unknown key released (translated set 2, code 0x7a on isa0060/serio0).
Feb 17 00:17:53 noone kernel: atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.

--0-1758760873-1077000347=:93711--



