From: Olaf Hering <olh@suse.de>
Subject: shared drive from another node
Message-ID: <20030610113734.GA9053@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 04:38:06 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have one drive on my workstation and a direct cable between it and
another Mac. 
To my surprise, the other Mac sees my local drive, but can not access
it. A hotplug event for the remote drive is triggered.
Is that a feature or a bug?

My workstation:

Linux version 2.4.21-rc7 (olaf@nectarine) (gcc version 3.2.3) #3 Fre Jun 6 11:33:42 CEST 2003
cpu		: 7400, altivec supported
temperature 	: 30-32 C (uncalibrated)
clock		: 450MHz
revision	: 2.7 (pvr 000c 0207)
bogomips	: 894.56
machine		: PowerMac3,1
motherboard	: PowerMac3,1 MacRISC Power Macintosh
detected as	: 65 (PowerMac G4 AGP Graphics)
pmac flags	: 00000004
L2 cache	: 1024K unified
memory		: 1792MB
pmac-generation	: NewWorld
Node[01:1023]  GUID[000a27fffee2f33e]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [01:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : no
    Cycle Master    : no
    IRM             : yes
    Bus Manager     : no
Node[02:1023]  GUID[00010410100036e0]:
  Vendor ID: `"DViCO" ' [0x000104]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: "DViCO"  [000104] / MOMOBAY CX-1 [001010]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 7
Node[00:1023]  GUID[000a27fffeb4ae42]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
sbp2                   17728   0
ide-floppy             14352   0 (autoclean)
sg                     29444   0 (autoclean)
cdrom                  29408   0
videodev                7520   0 (autoclean)
nfs                    75068   4 (autoclean)
lockd                  49336   0 (autoclean) [nfs]
sunrpc                 70068   1 (autoclean) [nfs lockd]
usbserial              20768   0 (autoclean) (unused)
autofs                 11424   3 (autoclean)
appletalk              24036  12 (autoclean)
hid                    20484   0 (unused)
keybdev                 2560   0 (unused)
mousedev                4964   1
evdev                   4960   0 (unused)
usb-ohci               20352   0 (unused)
usbcore                66312   1 [usbserial hid usb-ohci]
ohci1394               28016   0
ieee1394              193600   0 [sbp2 ohci1394]
sungem                 24976   1
sungem_phy              5952   0 [sungem]
00:0b.0 Host bridge: Apple Computer Inc. UniNorth AGP
00:10.0 VGA compatible controller: ATI Technologies Inc Rage 128 PF/PRO AGP 4x TMDS
10:0b.0 Host bridge: Apple Computer Inc. UniNorth PCI
10:0d.0 PCI bridge: Digital Equipment Corporation DECchip 21154 (rev 05)
11:04.0 SCSI storage controller: Adaptec AHA-7850 (rev 03)
11:07.0 Class ff00: Apple Computer Inc. KeyLargo Mac I/O (rev 02)
11:08.0 USB Controller: Apple Computer Inc. KeyLargo USB
11:09.0 USB Controller: Apple Computer Inc. KeyLargo USB
11:0a.0 FireWire (IEEE 1394): Texas Instruments TSB12LV23 IEEE-1394 Controller
21:0b.0 Host bridge: Apple Computer Inc. UniNorth Internal PCI
21:0f.0 Ethernet controller: Apple Computer Inc. UniNorth GMAC (Sun GEM)

The other system:

Linux version 2.4.21-rc7 (olaf@nectarine) (gcc version 3.2.3) #3 Fre Jun 6 11:33:42 CEST 2003
cpu		: 7400, altivec supported
temperature 	: 35-37 C (uncalibrated)
clock		: 450MHz
revision	: 2.7 (pvr 000c 0207)
bogomips	: 894.56
machine		: PowerMac3,1
motherboard	: PowerMac3,1 MacRISC Power Macintosh
detected as	: 65 (PowerMac G4 AGP Graphics)
pmac flags	: 00000004
L2 cache	: 1024K unified
memory		: 128MB
pmac-generation	: NewWorld
Node[00:1023]  GUID[000a27fffeb4ae42]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [01:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : no
    Cycle Master    : no
    IRM             : no
    Bus Manager     : no
Node[01:1023]  GUID[000a27fffee2f33e]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
Node[02:1023]  GUID[00010410100036e0]:
  Vendor ID: `"DViCO" ' [0x000104]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: "DViCO"  [000104] / MOMOBAY CX-1 [001010]
    Software Specifier ID: 00609e
    Software Version: 010483
    Length (in quads): 7
sbp2                   17728   0 (unused)
ohci1394               28016   0 (unused)
ieee1394              193648   0 [sbp2 ohci1394]
videodev                7568   0 (autoclean)
ide-cd                 30960   0 (autoclean)
cdrom                  29440   0 (autoclean) [ide-cd]
ide-floppy             14352   0 (autoclean)
evdev                   4960   0 (unused)
usb-ohci               20352   0 (unused)
usbcore                66344   1 [usb-ohci]
sungem                 24976   1
sungem_phy              5952   0 [sungem]
00:0b.0 Host bridge: Apple Computer Inc. UniNorth AGP
00:10.0 VGA compatible controller: ATI Technologies Inc Rage 128 PF/PRO AGP 4x TMDS
10:0b.0 Host bridge: Apple Computer Inc. UniNorth PCI
10:0d.0 PCI bridge: Digital Equipment Corporation DECchip 21154 (rev 05)
11:04.0 Multimedia audio controller: Ensoniq ES1371 [AudioPCI-97] (rev 08)
11:07.0 Class ff00: Apple Computer Inc. KeyLargo Mac I/O (rev 02)
11:08.0 USB Controller: Apple Computer Inc. KeyLargo USB
11:09.0 USB Controller: Apple Computer Inc. KeyLargo USB
11:0a.0 FireWire (IEEE 1394): Texas Instruments TSB12LV23 IEEE-1394 Controller
21:0b.0 Host bridge: Apple Computer Inc. UniNorth Internal PCI
21:0f.0 Ethernet controller: Apple Computer Inc. UniNorth GMAC (Sun GEM)

Memory BAT mapping: BAT2=128Mb, BAT3=0Mb, residual: 0Mb
Total memory = 128MB; using 256kB for hash table (at c0240000)
Linux version 2.4.21-rc7 (olaf@nectarine) (gcc version 3.2.3) #3 Fre Jun 6 11:33:42 CEST 2003
Found Uninorth memory controller & host bridge, revision: 3
Mapped at 0xfdffc000
Found a Keylargo mac-io controller, rev: 2, mapped at 0xfdf7c000
PowerMac motherboard: PowerMac G4 AGP Graphics
Found UniNorth PCI host bridge at 0xf0000000. Firmware bus number: 0->0
hose pci, pci_mem_offset: 00000000, start0: f1000000
  io_base_virt: fd779000, io_base_phys: f0000000, isa_mem_base: 00000000
Found UniNorth PCI host bridge at 0xf2000000. Firmware bus number: 0->1
hose pci, pci_mem_offset: 00000000, start0: f3000000
  io_base_virt: fcf77000, io_base_phys: f2000000, isa_mem_base: 00000000
Found UniNorth PCI host bridge at 0xf4000000. Firmware bus number: 0->0
hose pci, pci_mem_offset: 00000000, start0: f5000000
  io_base_virt: fc775000, io_base_phys: f4000000, isa_mem_base: 00000000
PMU driver 2 initialized for Core99, firmware: 0c
On node 0 totalpages: 32768
zone(0): 32768 pages.
zone(1): 0 pages.
zone(2): 0 pages.
Kernel command line: root=/dev/hda13
PowerMac using OpenPIC irq controller
OpenPIC Version 1.2 (4 CPUs and 64 IRQ sources) at fc72e000
OpenPIC timer frequency is 2147.483648 MHz
GMT Delta read from XPRAM: 120 minutes, DST: on
via_calibrate_decr: ticks per jiffy = 249085 (1494514 ticks)
Console: colour dummy device 80x25
Calibrating delay loop... 894.56 BogoMIPS
Memory: 126832k available (1272k kernel code, 828k data, 120k init, 0k highmem)
AGP special page: 0xc7fff000
Dentry cache hash table entries: 16384 (order: 5, 131072 bytes)
Inode cache hash table entries: 8192 (order: 4, 65536 bytes)
Mount cache hash table entries: 512 (order: 0, 4096 bytes)
Buffer-cache hash table entries: 8192 (order: 3, 32768 bytes)
Page-cache hash table entries: 32768 (order: 5, 131072 bytes)
POSIX conformance testing by UNIFIX
PCI: Probing PCI hardware
Scanning bus 00
Found 00:58 [106b/0020] 000600 00
Found 00:80 [1002/5046] 000300 00
Fixup res 1 (101) of dev 00:10.0: 400 -> 802400
Fixups for bus 00
Bus scan for 00 returning with max=00
Scanning bus 10
Found 10:58 [106b/001f] 000600 00
Found 10:68 [1011/0026] 000604 01
Fixups for bus 10
Scanning behind PCI bridge 10:0d.0, config 010100, pass 0
Scanning behind PCI bridge 10:0d.0, config 010100, pass 1
Scanning bus 11
Found 11:20 [1274/1371] 000401 00
Found 11:38 [106b/0022] 00ff00 00
Found 11:40 [106b/0019] 000c03 00
Found 11:48 [106b/0019] 000c03 00
Found 11:50 [104c/8019] 000c00 00
Fixups for bus 11
Bus scan for 11 returning with max=11
Bus scan for 10 returning with max=11
Scanning bus 21
Found 21:58 [106b/001e] 000600 00
Found 21:78 [106b/0021] 000200 00
Fixups for bus 21
Bus scan for 21 returning with max=21
PCI->OF bus map:
0 -> 0
16 -> 0
17 -> 1
33 -> 0
PCI: bridge rsrc 802000..1001fff (100), parent c016ff08
PCI: bridge rsrc f1000000..f1ffffff (200), parent c016ff24
PCI: bridge rsrc 90000000..9fffffff (200), parent c016ff24
PCI: bridge rsrc 0..7fffff (100), parent c016ff08
PCI: bridge rsrc f3000000..f3ffffff (200), parent c016ff24
PCI: bridge rsrc 80000000..8fffffff (200), parent c016ff24
PCI: bridge rsrc 1000..1fff (101), parent c0290030
PCI: bridge rsrc 80000000..800fffff (200), parent c0290068
PCI: bridge rsrc ff7fe000..ffffdfff (100), parent c016ff08
PCI: bridge rsrc f5000000..f5ffffff (200), parent c016ff24
PCI:00:10.0: Resource 0: 94000000-97ffffff (f=1208), vd: 1002, dev: 5046
PCI:00:10.0: Resource 2: 90000000-90003fff (f=200), vd: 1002, dev: 5046
PCI:11:07.0: Resource 0: 80000000-8007ffff (f=200), vd: 106b, dev: 0022
PCI:21:0f.0: Resource 0: f5200000-f53fffff (f=200), vd: 106b, dev: 0021
PCI:00:10.0: Resource 1: 00802400-008024ff (f=101), vd: 1002, dev: 5046
PCI:11:04.0: Resource 0: 00001000-0000103f (f=101), vd: 1274, dev: 1371
PCI:11:08.0: Resource 0: 80082000-80082fff (f=200), vd: 106b, dev: 0019
PCI:11:09.0: Resource 0: 80081000-80081fff (f=200), vd: 106b, dev: 0019
PCI:11:0a.0: Resource 0: 80080000-800807ff (f=200), vd: 104c, dev: 8019
PCI:11:0a.0: Resource 1: 80084000-80087fff (f=200), vd: 104c, dev: 8019
Linux NET4.0 for Linux 2.4
Based upon Swansea University Computer Society NET3.039
Initializing RT netlink socket
Thermal assist unit using timers, shrink_timer: 200 jiffies
Starting kswapd
PCI: Enabling device 00:10.0 (0086 -> 0087)
aty128fb: Rage128 Pro PF (AGP) [chip rev 0x1] 16M 128-bit SDR SGRAM (1:1)
Console: switching to colour frame buffer device 128x48
fb0: ATY Rage128 frame buffer device on PCI
input0: Macintosh mouse button emulation
pty: 256 Unix98 ptys configured
Generic RTC Driver v1.07
RAMDISK driver initialized: 16 RAM disks of 128000K size 1024 blocksize
loop: loaded (max 8 devices)
Uniform Multi-Platform E-IDE driver Revision: 7.00beta4-2.4
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
ide0: Found Apple KeyLargo ATA-4 controller, bus ID 2
ide1: Found Apple KeyLargo ATA-3 controller, bus ID 0
ide2: Found Apple KeyLargo ATA-3 controller, bus ID 1
Probing IDE interface ide0...
hda: WDC WD273BA, ATA DISK drive
hda: Enabling Ultra DMA 4
Probing IDE interface ide1...
hdc: MATSHITAPD-2 LF-D110, ATAPI CD/DVD-ROM drive
hdd: IOMEGA ZIP 100 ATAPI, ATAPI FLOPPY drive
hdc: Enabling MultiWord DMA 2
Probing IDE interface ide2...
ide0 at 0xca011000-0xca011007,0xca011160 on irq 19
ide1 at 0xca015000-0xca015007,0xca015160 on irq 20
hda: attached ide-disk driver.
hda: host protected area => 1
hda: 53464320 sectors (27374 MB) w/1961KiB Cache, CHS=53040/16/63, UDMA(66)
Partition check:
 hda: [mac] hda1 hda2 hda3 hda4 hda5 hda6 hda7 hda8 hda9 hda10 hda11 hda12 hda13
 hdd:end_request: I/O error, dev 16:40 (hdd), sector 0
end_request: I/O error, dev 16:40 (hdd), sector 2
end_request: I/O error, dev 16:40 (hdd), sector 4
end_request: I/O error, dev 16:40 (hdd), sector 6
end_request: I/O error, dev 16:40 (hdd), sector 0
end_request: I/O error, dev 16:40 (hdd), sector 2
end_request: I/O error, dev 16:40 (hdd), sector 4
end_request: I/O error, dev 16:40 (hdd), sector 6
 unable to read partition table
SCSI subsystem driver Revision: 1.00
kmod: failed to exec /sbin/modprobe -s -k scsi_hostadapter, errno = 2
Macintosh non-volatile memory driver v1.0
NET4: Linux TCP/IP 1.0 for NET4.0
IP Protocols: ICMP, UDP, TCP, IGMP
IP: routing cache hash table of 1024 buckets, 8Kbytes
TCP: Hash tables configured (established 8192 bind 16384)
NET4: Unix domain sockets 1.0/SMP for Linux NET4.0.
adb: starting probe task...
adb: finished probe task...
VFS: Mounted root (ext2 filesystem) readonly.
Freeing unused kernel memory: 120k init 4k chrp 8k prep
Adding Swap: 262972k swap-space (priority 42)
sungem.c:v0.97 3/20/02 David S. Miller (davem@redhat.com)
eth0: Sun GEM (PCI) 10/100/1000BaseT Ethernet 00:0a:27:b4:ae:42 
eth0: Found BCM5201 PHY
eth0: Link is up at 100 Mbps, full-duplex.
eth0: Pause is disabled
usb.c: registered new driver usbdevfs
usb.c: registered new driver hub
PCI: Enabling device 11:08.0 (0000 -> 0002)
PCI: Enabling bus mastering for device 11:08.0
usb-ohci.c: USB OHCI at membase 0xca263000, IRQ 27
usb-ohci.c: usb-11:08.0, Apple Computer Inc. KeyLargo USB
usb.c: new USB bus registered, assigned bus number 1
hub.c: USB hub found
hub.c: 2 ports detected
PCI: Enabling device 11:09.0 (0000 -> 0002)
PCI: Enabling bus mastering for device 11:09.0
usb-ohci.c: USB OHCI at membase 0xca265000, IRQ 28
usb-ohci.c: usb-11:09.0, Apple Computer Inc. KeyLargo USB (#2)
usb.c: new USB bus registered, assigned bus number 2
hub.c: USB hub found
hub.c: 2 ports detected
ide-floppy driver 0.99.newide
hdd: attached ide-floppy driver.
hdd: No disk in drive
hdd: 98304kB, 96/64/32 CHS, 4096 kBps, 512 sector size, 2941 rpm
ide-floppy: hdd: I/O error, pc =  0, key =  2, asc = 3a, ascq =  0
ide-floppy: hdd: I/O error, pc = 1b, key =  2, asc = 3a, ascq =  0
hdd: No disk in drive
ide-floppy: hdd: I/O error, pc =  0, key =  2, asc = 3a, ascq =  0
ide-floppy: hdd: I/O error, pc = 1b, key =  2, asc = 3a, ascq =  0
hdd: No disk in drive
ide-floppy driver 0.99.newide
hdc: attached ide-cdrom driver.
hdc: ATAPI DVD-ROM DVD-RAM drive, 2048kB Cache, DMA
Uniform CD-ROM driver Revision: 3.12
cdrom: open failed.
cdrom: open failed.
ide-floppy: hdd: I/O error, pc =  0, key =  2, asc = 3a, ascq =  0
ide-floppy: hdd: I/O error, pc = 1b, key =  2, asc = 3a, ascq =  0
hdd: No disk in drive
ide-floppy: hdd: I/O error, pc =  0, key =  2, asc = 3a, ascq =  0
ide-floppy: hdd: I/O error, pc = 1b, key =  2, asc = 3a, ascq =  0
hdd: No disk in drive
Linux video capture interface: v1.00
ohci1394: $Rev: 939 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 11:0a.0 (0010 -> 0012)
PCI: Enabling bus mastering for device 11:0a.0
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[63]  MMIO=[80080000-800807ff]  Max Packet=[2048]
ieee1394: Host added: Node[00:1023]  GUID[000a27fffeb4ae42]  [Linux OHCI-1394]
ieee1394: Device added: Node[01:1023]  GUID[000a27fffee2f33e]  [Linux OHCI-1394]
ieee1394: Device added: Node[02:1023]  GUID[00010410100036e0]  ["DViCO" ]
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
blk: queue c74e6614, I/O limit 4095Mb (mask 0xffffffff)
ieee1394: sbp2: Node 02:1023: Using 36byte inquiry workaround
scsi singledevice 0 0 0 0
ieee1394: sbp2: aborting sbp2 command
Inquiry 00 00 00 24 00 
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: reset requested
ieee1394: sbp2: reset requested
scsi: device set offline - not ready or command retry failed after bus reset: host 0 channel 0 id 0 lun 0
scsi singledevice 0 0 1 0
scsi singledevice 0 0 2 0
scsi singledevice 0 0 3 0
scsi singledevice 0 0 4 0
scsi singledevice 0 0 5 0
scsi singledevice 0 0 6 0
scsi singledevice 0 0 7 0
-- 
USB is for mice, FireWire is for men!



