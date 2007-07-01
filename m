Date: Sun, 1 Jul 2007 14:49:36 +0200
From: Olaf Hering <olh@suse.de>
Subject: Re: fw-sbp2 can not login to momobay
Message-ID: <20070701124936.GA15561@suse.de>
References: <20070630193711.GA10325@suse.de>
	<4686DF54.8060705@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4686DF54.8060705@s5r6.in-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jul 01, Stefan Richter wrote:

> Olaf Hering wrote:
> > I installed openSuSE 10.2 onto a momobay CX-1 on my iBook2.
> > Booting works ok with 2.6.18.8. Sometimes sbp2 can not login to the device,
> > it needs a few retries.
> 
> How do these retries happen?

As you said below, sbp2 does a few login attempts.

> Possible fixes:
> 
>   - If a login attempt is answered with "Access denied", send a logout.
>     (We can't try a reconnect because we can't take over OpenFirmware's
>     login ID and status FIFO.)

How can I send a logout? 2.6.18 behaves the same on a G5. Using the
firmware bootmenu makes no difference.
I have not seen this with the LMP Rayo on the G5.

>   - Use longer delays between login retries, in hope that the old login
>     is eventually invalidated.  Alas we don't know which reconnect_hold
>     period was negotiated by the OpenFirmware.
> 
> The second one is easy for you to test:  In fw-sbp2.c::sbp2_login(),
> replace "DIV_ROUND_UP(HZ, 5)" by for example HZ.  You can in addition
> raise the limit of sd->retries there.

I tried this patch. It does not help, see below.

Index: linux-2.6/drivers/firewire/fw-sbp2.c
===================================================================
--- linux-2.6.orig/drivers/firewire/fw-sbp2.c
+++ linux-2.6/drivers/firewire/fw-sbp2.c
@@ -558,8 +558,9 @@ static void sbp2_login(struct work_struc
 
        if (sbp2_send_management_orb(unit, node_id, generation,
                                     SBP2_LOGIN_REQUEST, lun, &response) < 0) {
-               if (sd->retries++ < 5) {
-                       schedule_delayed_work(&sd->work, DIV_ROUND_UP(HZ, 5));
+               if (sd->retries++ < 42) {
+                       fw_error("retry %u\n", sd->retries);
+                       schedule_delayed_work(&sd->work, HZ);
                } else {
                        fw_error("failed to login to %s\n",
                                 unit->device.bus_id);

Using PowerMac machine description
Total memory = 640MB; using 2048kB for hash table (at cfe00000)
Linux version 2.6.22-rc6-ibook (olaf@ibook) (gcc version 4.1.2 20061115 (prerelease) (SUSE Linux)) #3 Sun Jul 1 09:20:25 CEST 2007
Found initrd at 0xc4100000:0xc43a9800
Found UniNorth memory controller & host bridge @ 0xf8000000 revision: 0xc0
Mapped at 0xfdfc0000
Found a Pangea mac-io controller, rev: 0, mapped at 0xfdf40000
Processor NAP mode on idle enabled.
PowerMac motherboard: iBook 2
via-pmu: Server Mode is disabled
PMU driver v2 initialized for Core99, firmware: 0c
Entering add_active_range(0, 0, 163840) 0 entries of 256 used
Found UniNorth PCI host bridge at 0x00000000f0000000. Firmware bus number: 0->0
Found UniNorth PCI host bridge at 0x00000000f2000000. Firmware bus number: 0->0
Found UniNorth PCI host bridge at 0x00000000f4000000. Firmware bus number: 0->0
nvram: Checking bank 0...
nvram: gen0=426, gen1=425
nvram: Active bank is: 0
nvram: OF partition at 0x410
nvram: XP partition at 0x1830
nvram: NR partition at 0x1930
Top of RAM: 0x28000000, Total RAM: 0x28000000
Memory hole size: 0MB
Zone PFN ranges:
  DMA             0 ->   163840
  Normal     163840 ->   163840
early_node_map[1] active PFN ranges
    0:        0 ->   163840
On node 0 totalpages: 163840
  DMA zone: 1280 pages used for memmap
  DMA zone: 0 pages reserved
  DMA zone: 162560 pages, LIFO batch:31
  Normal zone: 0 pages used for memmap
Built 1 zonelists.  Total pages: 162560
Kernel command line:  quiet sysrq=1 panic=42 debug root=/dev/sda4 s
mpic: Setting up MPIC " MPIC 1   " version 1.2 at 80040000, max 4 CPUs
mpic: ISU size: 64, shift: 6, mask: 3f
mpic: Initializing for 64 sources
PID hash table entries: 4096 (order: 12, 16384 bytes)
GMT Delta read from XPRAM: 0 minutes, DST: off
time_init: decrementer frequency = 24.960000 MHz
time_init: processor frequency   = 600.000000 MHz
Console: colour dummy device 80x25
console handover: boot [udbg0] -> real [tty0]
Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
Memory: 638592k/655360k available (4488k kernel code, 16316k reserved, 668k data, 196k bss, 192k init)
Calibrating delay loop... 49.86 BogoMIPS (lpj=249344)
Mount-cache hash table entries: 512
device-tree: Duplicate name in /cpus/PowerPC,750@0, renamed to "l2-cache#1"
NET: Registered protocol family 16
KeyWest i2c @0xf8001003 irq 42 /uni-n@f8000000/i2c@f8001000
 channel 0 bus <multibus>
 channel 1 bus <multibus>
KeyWest i2c @0x80018000 irq 26 /pci@f2000000/mac-io@17/i2c@18000
 channel 0 bus <multibus>
PMU i2c /pci@f2000000/mac-io@17/via-pmu@16000
 channel 1 bus <multibus>
 channel 2 bus <multibus>
PCI: Probing PCI hardware
SCSI subsystem initialized
usbcore: registered new interface driver usbfs
usbcore: registered new interface driver hub
usbcore: registered new device driver usb
NET: Registered protocol family 2
IP route cache hash table entries: 32768 (order: 5, 131072 bytes)
TCP established hash table entries: 131072 (order: 8, 1048576 bytes)
TCP bind hash table entries: 65536 (order: 6, 262144 bytes)
TCP: Hash tables configured (established 131072 bind 65536)
TCP reno registered
Unpacking initramfs... done
Freeing initrd memory: 2726k freed
Thermal assist unit using timers, shrink_timer: 200 jiffies
Registering PowerMac CPU frequency driver
Low: 400 Mhz, High: 600 Mhz, Boot: 600 Mhz
Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
io scheduler noop registered
io scheduler cfq registered (default)
PCI: Enabling device 0000:00:10.0 (0086 -> 0087)
aty128fb: Invalid ROM signature 8c31 should  be 0xaa55
aty128fb: BIOS not located, guessing timings.
aty128fb: Rage128 LF M3 AGP [chip rev 0x0] 8M 128-bit SDR SGRAM (1:1)
aty128: Backlight initialized (aty128bl0)
Console: switching to colour frame buffer device 128x48
fb0: ATY Rage128 frame buffer device on Rage128 LF M3 AGP
Generic RTC Driver v1.07
Macintosh non-volatile memory driver v1.1
Linux agpgart interface v0.102 (c) Dave Jones
agpgart: Detected Apple UniNorth/Pangea chipset
agpgart: configuring for size idx: 8
agpgart: AGP aperture is 32M @ 0x0
[drm] Initialized drm 1.1.0 20060810
[drm] Initialized r128 2.5.0 20030725 on minor 0
loop: module loaded
sungem.c:v0.98 8/24/03 David S. Miller (davem@redhat.com)
PHY ID: 4061e4, addr: 0
eth0: Sun GEM (PCI) 10/100/1000BaseT Ethernet 00:03:93:85:74:cc 
eth0: Found BCM5221 PHY
PPP generic driver version 2.4.2
PPP Deflate Compression module registered
PPP BSD Compression module registered
PPP MPPE Compression module registered
NET: Registered protocol family 24
tun: Universal TUN/TAP device driver, 1.6
tun: (C) 1999-2004 Max Krasnyansky <maxk@qualcomm.com>
pegasus: v0.6.14 (2006/09/27), Pegasus/Pegasus II USB Ethernet driver
usbcore: registered new interface driver pegasus
usbcore: registered new interface driver asix
usbcore: registered new interface driver cdc_ether
MacIO PCI driver attached to Pangea chipset
input: Macintosh mouse button emulation as /class/input/input0
apm_emu: PMU APM Emulation initialized.
adb: starting probe task...
Uniform Multi-Platform E-IDE driver Revision: 7.00alpha2
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
adb devices: [2]: 2 c4 [3]: 3 1 [7]: 7 1f
ADB keyboard at 2, handler 1
Detected ADB keyboard, type ISO, swapping keys.
input: ADB keyboard as /class/input/input1
input: ADB Powerbook buttons as /class/input/input2
ADB mouse at 3, handler set to 4 (trackpad)
input: ADB mouse as /class/input/input3
adb: finished probe task...
ide0: Found Apple KeyLargo ATA-4 controller, bus ID 2, irq 19
Probing IDE interface ide0...
hda: HTS548040M9AT00, ATA DISK drive
hdb: TOSHIBA DVD-ROM SD-R2002, ATAPI CD/DVD-ROM drive
hda: Enabling Ultra DMA 2
hdb: Enabling MultiWord DMA 2
ide0 at 0xe901e000-0xe901e007,0xe901e160 on irq 19
hda: max request size: 512KiB
hda: 78140160 sectors (40007 MB) w/7877KiB Cache, CHS=16383/255/63, UDMA(33)
hda: cache flushes supported
 hda: [mac] hda1 hda2 hda3 hda4 hda5 hda6 hda7 hda8 hda9 hda10 hda11 hda12 hda13 hda14
hdb: ATAPI 24X DVD-ROM CD-R/RW drive, 2048kB Cache, DMA
Uniform CD-ROM driver Revision: 3.20
eth0: Link is up at 100 Mbps, full-duplex.
firewire_ohci: Added fw-ohci device 0002:20:0e.0, OHCI version 1.0
ohci_hcd: 2006 August 04 USB 1.1 'Open' Host Controller (OHCI) Driver
PCI: Enabling device 0001:10:18.0 (0000 -> 0002)
ohci_hcd 0001:10:18.0: OHCI Host Controller
ohci_hcd 0001:10:18.0: new USB bus registered, assigned bus number 1
ohci_hcd 0001:10:18.0: irq 27, io mem 0x80081000
usb usb1: configuration #1 chosen from 1 choice
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 2 ports detected
PCI: Enabling device 0001:10:19.0 (0000 -> 0002)
ohci_hcd 0001:10:19.0: OHCI Host Controller
ohci_hcd 0001:10:19.0: new USB bus registered, assigned bus number 2
ohci_hcd 0001:10:19.0: irq 28, io mem 0x80080000
usb usb2: configuration #1 chosen from 1 choice
hub 2-0:1.0: USB hub found
hub 2-0:1.0: 2 ports detected
usbcore: registered new interface driver cdc_acm
/home/olaf/kernel/git/linux-2.6/drivers/usb/class/cdc-acm.c: v0.25:USB Abstract Control Model driver for USB modems and ISDN adapters
usbcore: registered new interface driver usblp
/home/olaf/kernel/git/linux-2.6/drivers/usb/class/usblp.c: v0.13: USB Printer Device Class driver
Initializing USB Mass Storage driver...
firewire_core: created new fw device fw0 (0 config rom retries)
usbcore: registered new interface driver usb-storage
USB Mass Storage support registered.
usbcore: registered new interface driver libusual
usbcore: registered new interface driver usbserial
/home/olaf/kernel/git/linux-2.6/drivers/usb/serial/usb-serial.c: USB Serial Driver core
/home/olaf/kernel/git/linux-2.6/drivers/usb/serial/usb-serial.c: USB Serial support registered for Keyspan - (without firmware)
/home/olaf/kernel/git/linux-2.6/drivers/usb/serial/usb-serial.c: USB Serial support registered for Keyspan 1 port adapter
/home/olaf/kernel/git/linux-2.6/drivers/usb/serial/usb-serial.c: USB Serial support registered for Keyspan 2 port adapter
/home/olaf/kernel/git/linux-2.6/drivers/usb/serial/usb-serial.c: USB Serial support registered for Keyspan 4 port adapter
usbcore: registered new interface driver keyspan
/home/olaf/kernel/git/linux-2.6/drivers/usb/serial/keyspan.c: v1.1.4:Keyspan USB to Serial Converter Driver
mice: PS/2 mouse device common for all mice
i2c /dev entries driver
scsi0 : SBP-2 IEEE-1394
firewire_sbp2: Workarounds for node fw1.0: 0x6 (firmware_revision 0x002800, model_id 0x001010)
firewire_core: created new fw device fw1 (0 config rom retries)
firewire_core: phy config: card 0, new root=ffc1, gap_count=5
PowerMac i2c bus pmu 2 registered
PowerMac i2c bus pmu 1 registered
PowerMac i2c bus mac-io 0 registered
PowerMac i2c bus uni-n 1 registered
PowerMac i2c bus uni-n 0 registered
usbcore: registered new interface driver hiddev
usbcore: registered new interface driver usbhid
/home/olaf/kernel/git/linux-2.6/drivers/hid/usbhid/hid-core.c: v2.6:USB HID core driver
Advanced Linux Sound Architecture Driver Version 1.0.14 (Thu May 31 09:03:25 2007 UTC).
input: PowerMac Beep as /class/input/input4
usbcore: registered new interface driver snd-usb-audio
usbcore: registered new interface driver snd-usb-usx2y
usbcore: registered new interface driver snd-usb-caiaq
ALSA device list:
  #0: PowerMac Tumbler (Dev 16) Sub-frame 0
Netfilter messages via NETLINK v0.30.
nf_conntrack version 0.5.0 (5120 buckets, 40960 max)
IPv4 over IPv4 tunneling driver
GRE over IPv4 tunneling driver
ip_tables: (C) 2000-2006 Netfilter Core Team
TCP cubic registered
Initializing XFRM netlink socket
NET: Registered protocol family 1
NET: Registered protocol family 17
NET: Registered protocol family 15
NET: Registered protocol family 5
input: PMU as /class/input/input5
firewire_sbp2: orb reply timed out, rcode=0x11
firewire_sbp2: retry 1
Freeing unused kernel memory: 192k init
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 1
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 2
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 3
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 4
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 5
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 6
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 7
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 8
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 9
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 10
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 11
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 12
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 13
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 14
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 15
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 16
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 17
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 18
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 19
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 20
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 21
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 22
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 23
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 24
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 25
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 26
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 27
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 28
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 29
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 30
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 31
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 32
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 33
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 34
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 35
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 36
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 37
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 38
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 39
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 40
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 41
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: retry 42
firewire_sbp2: management write failed, rcode 0x10
firewire_sbp2: failed to login to fw1.0
firewire_sbp2: management write failed, rcode 0x13
firewire_sbp2: removed sbp2 unit fw1.0
scsi1 : SBP-2 IEEE-1394
firewire_sbp2: Workarounds for node fw1.0: 0x6 (firmware_revision 0x002800, model_id 0x001010)
firewire_core: created new fw device fw1 (0 config rom retries)
firewire_sbp2: logged in to sbp2 unit fw1.0 (0 retries)
firewire_sbp2:  - management_agent_address:    0xfffff0010000
firewire_sbp2:  - command_block_agent_address: 0xfffff0010020
firewire_sbp2:  - status write address:        0x000100000000
scsi 1:0:0:0: Direct-Access     "DViCO"  MOMOBAY CX-1     REV2 PQ: 0 ANSI: 0
sd 1:0:0:0: [sda] 78242976 512-byte hardware sectors (40060 MB)
sd 1:0:0:0: [sda] Write Protect is off
sd 1:0:0:0: [sda] Mode Sense: 10 00 00 00
sd 1:0:0:0: [sda] Assuming drive cache: write through
sd 1:0:0:0: [sda] 78242976 512-byte hardware sectors (40060 MB)
sd 1:0:0:0: [sda] Write Protect is off
sd 1:0:0:0: [sda] Mode Sense: 10 00 00 00
sd 1:0:0:0: [sda] Assuming drive cache: write through
 sda: [mac] sda1 sda2 sda3 sda4 sda5 sda6
sd 1:0:0:0: [sda] Attached SCSI disk
sd 1:0:0:0: Attached scsi generic sg0 type 0
firewire_core: phy config: card 0, new root=ffc0, gap_count=5
firewire_sbp2: reconnected to unit fw1.0 (0 retries)
kjournald starting.  Commit interval 5 seconds
EXT3 FS on sda4, internal journal
EXT3-fs: mounted filesystem with ordered data mode.



