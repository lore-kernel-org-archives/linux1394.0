From: Olaf Hering <olh@suse.de>
Subject: Re: 2.4.21-pre5 hotplug oops
Message-ID: <20030310171213.GA9709@suse.de>
References: <20030310160539.GB17386@suse.de> <20030310165945.GC753@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="azLHFNyN32YCQGCU"
Content-Disposition: inline
In-Reply-To: <20030310165945.GC753@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 09:13:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--azLHFNyN32YCQGCU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

 On Mon, Mar 10, Ben Collins wrote:

> On Mon, Mar 10, 2003 at 05:05:40PM +0100, Olaf Hering wrote:
> > Hi,
> > 
> > this happens with I do a
> > 
> > modprobe ieee1394
> > for i in ohci1394 pcilynx ; do
> >         modprobe $i
> > done
> 
> Do you actually have two cards in the machine? I've been noticing that
> the nodemgr isn't safe for multiple hosts.

Nope, its only one usb+firewire combe card.
I got another oops on the momobay reconnect. See attached mail


Gruss Olaf

-- 
A: No.
Q: Should I include quotations after my reply?

--azLHFNyN32YCQGCU
Content-Type: message/rfc822
Content-Disposition: inline

Return-Path: <root@suse.de>
Date: Mon, 10 Mar 2003 17:56:41 +0100
To: olh@suse.de
Subject: hotplug_oops2
Message-ID: <3E6CC3C9.mail1IH14Q2A9@smirnow.suse.de>
User-Agent: nail 10.3 11/29/02
MIME-Version: 1.0
From: root@suse.de (root)
X-Spam-Status: No, hits=-100.0 required=5.0 tests=USER_IN_WHITELIST version=2.11
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

ksymoops 2.4.8 on i686 2.4.20-usbtest.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.4.20-usbtest/ (default)
     -m /boot/System.map-2.4.20-usbtest (default)

Warning: You did not tell me where to find symbol information.  I will
assume that the log matches the kernel and modules that are running
right now and I'll use the default options above for symbol resolution.
If the current kernel and/or modules do not match the log, you can get
more accurate output by telling me the kernel version and where to find
map, modules, ksyms etc.  ksymoops -h explains the options.

cpu: 0, clocks: 1002273, slice: 501136
3c59x: Donald Becker and others. www.scyld.com/network/vortex.html
Unable to handle kernel NULL pointer dereference at virtual address 00000000
c897e882
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<c897e882>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010246
eax: 00000000   ebx: 00000000   ecx: 00000000   edx: c11be000
esi: c11be000   edi: 0000000e   ebp: 0000000e   esp: c6ba3fb4
ds: 0018   es: 0018   ss: 0018
Process knodemgrd (pid: 610, stackpage=c6ba3000)
Stack: 00000000 c11be0f8 ffffffc3 c897e934 c11be000 0000000e c78a6fa0 c78a6fb8 
       c8981144 c11be000 c897e99b c11be000 00000f00 c6cd3e74 c11be000 c0107373 
       c78a6fa0 c897e940 c78a6fa4 
Call Trace:    [<c897e934>] [<c8981144>] [<c897e99b>] [<c0107373>] [<c897e940>]
Code: 8b 1b 3d 54 11 98 c8 74 1c 39 70 10 75 f0 39 78 20 74 eb 50 


>>EIP; c897e882 <[ieee1394]nodemgr_node_probe_cleanup+22/50>   <=====

>>edx; c11be000 <_end+e51194/84ad1f4>
>>esi; c11be000 <_end+e51194/84ad1f4>
>>esp; c6ba3fb4 <_end+6837148/84ad1f4>

Trace; c897e934 <[ieee1394]nodemgr_node_probe+84/90>
Trace; c8981144 <[ieee1394]nodemgr_serialize+0/10>
Trace; c897e99b <[ieee1394]nodemgr_host_thread+5b/a0>
Trace; c0107373 <kernel_thread+23/30>
Trace; c897e940 <[ieee1394]nodemgr_host_thread+0/a0>

Code;  c897e882 <[ieee1394]nodemgr_node_probe_cleanup+22/50>
00000000 <_EIP>:
Code;  c897e882 <[ieee1394]nodemgr_node_probe_cleanup+22/50>   <=====
   0:   8b 1b                     mov    (%ebx),%ebx   <=====
Code;  c897e884 <[ieee1394]nodemgr_node_probe_cleanup+24/50>
   2:   3d 54 11 98 c8            cmp    $0xc8981154,%eax
Code;  c897e889 <[ieee1394]nodemgr_node_probe_cleanup+29/50>
   7:   74 1c                     je     25 <_EIP+0x25>
Code;  c897e88b <[ieee1394]nodemgr_node_probe_cleanup+2b/50>
   9:   39 70 10                  cmp    %esi,0x10(%eax)
Code;  c897e88e <[ieee1394]nodemgr_node_probe_cleanup+2e/50>
   c:   75 f0                     jne    fffffffe <_EIP+0xfffffffe>
Code;  c897e890 <[ieee1394]nodemgr_node_probe_cleanup+30/50>
   e:   39 78 20                  cmp    %edi,0x20(%eax)
Code;  c897e893 <[ieee1394]nodemgr_node_probe_cleanup+33/50>
  11:   74 eb                     je     fffffffe <_EIP+0xfffffffe>
Code;  c897e895 <[ieee1394]nodemgr_node_probe_cleanup+35/50>
  13:   50                        push   %eax


1 warning issued.  Results may not be reliable.
Linux version 2.4.20-usbtest (2.4.21-pre5@USB-test.suse.de) (gcc version 3.3 20030226 (prerelease) (SuSE Linux)) #1 Fri Feb 28 13:15:28 UTC 2003
BIOS-provided physical RAM map:
 BIOS-e820: 0000000000000000 - 000000000009f000 (usable)
 BIOS-e820: 000000000009f000 - 00000000000a0000 (reserved)
 BIOS-e820: 00000000000f0000 - 0000000000100000 (reserved)
 BIOS-e820: 0000000000100000 - 0000000007ffd000 (usable)
 BIOS-e820: 0000000007ffd000 - 0000000007fff000 (ACPI data)
 BIOS-e820: 0000000007fff000 - 0000000008000000 (ACPI NVS)
 BIOS-e820: 00000000ffff0000 - 0000000100000000 (reserved)
127MB LOWMEM available.
On node 0 totalpages: 32765
zone(0): 4096 pages.
zone(1): 28669 pages.
zone(2): 0 pages.
Kernel command line: root=/dev/sda2 video=atyfb:off 3
Local APIC disabled by BIOS -- reenabling.
Found and enabled local APIC!
Initializing CPU#0
Detected 400.913 MHz processor.
Console: colour VGA+ 80x25
Calibrating delay loop... 799.53 BogoMIPS
Memory: 126232k/131060k available (1404k kernel code, 4440k reserved, 521k data, 144k init, 0k highmem)
Dentry cache hash table entries: 16384 (order: 5, 131072 bytes)
Inode cache hash table entries: 8192 (order: 4, 65536 bytes)
Mount cache hash table entries: 512 (order: 0, 4096 bytes)
Buffer-cache hash table entries: 4096 (order: 2, 16384 bytes)
Page-cache hash table entries: 32768 (order: 5, 131072 bytes)
CPU: L1 I cache: 16K, L1 D cache: 16K
CPU: L2 cache: 512K
Intel machine check architecture supported.
Intel machine check reporting enabled on CPU#0.
CPU:     After generic, caps: 0183fbff 00000000 00000000 00000000
CPU:             Common caps: 0183fbff 00000000 00000000 00000000
CPU: Intel Pentium II (Deschutes) stepping 02
Enabling fast FPU save and restore... done.
Checking 'hlt' instruction... OK.
POSIX conformance testing by UNIFIX
enabled ExtINT on CPU#0
ESR value before enabling vector: 00000000
ESR value after enabling vector: 00000000
Using local APIC timer interrupts.
calibrating APIC timer ...
..... CPU clock speed is 400.9101 MHz.
..... host bus clock speed is 100.2273 MHz.
cpu: 0, clocks: 1002273, slice: 501136
CPU0<T0:1002272,T1:501136,D:0,S:501136,C:1002273>
mtrr: v1.40 (20010327) Richard Gooch (rgooch@atnf.csiro.au)
mtrr: detected mtrr type: Intel
PCI: PCI BIOS revision 2.10 entry at 0xf0720, last bus=2
PCI: Using configuration type 1
PCI: Probing PCI hardware
PCI: Using IRQ router PIIX [8086/7110] at 00:04.0
Limiting direct PCI/PCI transfers.
Linux NET4.0 for Linux 2.4
Based upon Swansea University Computer Society NET3.039
Initializing RT netlink socket
apm: BIOS version 1.2 Flags 0x0b (Driver version 1.16)
Starting kswapd
VFS: Diskquotas version dquot_6.4.0 initialized
ACPI: APM is already active, exiting
pty: 256 Unix98 ptys configured
Serial driver version 5.05c (2001-07-08) with MANY_PORTS SHARE_IRQ SERIAL_PCI enabled
ttyS00 at 0x03f8 (irq = 4) is a 16550A
ttyS01 at 0x02f8 (irq = 3) is a 16550A
Real Time Clock Driver v1.10e
Floppy drive(s): fd0 is 1.44M
FDC 0 is a post-1991 82077
RAMDISK driver initialized: 16 RAM disks of 64000K size 1024 blocksize
loop: loaded (max 8 devices)
Uniform Multi-Platform E-IDE driver Revision: 7.00beta-2.4
ide: Assuming 33MHz system bus speed for PIO modes; override with idebus=xx
PIIX4: IDE controller at PCI slot 00:04.1
PIIX4: chipset revision 1
PIIX4: not 100% native mode: will probe irqs later
    ide0: BM-DMA at 0xb800-0xb807, BIOS settings: hda:pio, hdb:pio
ide-floppy driver 0.99.newide
ide-floppy driver 0.99.newide
SCSI subsystem driver Revision: 1.00
kmod: failed to exec /sbin/modprobe -s -k scsi_hostadapter, errno = 2
md: md driver 0.90.0 MAX_MD_DEVS=256, MD_SB_DISKS=27
md: Autodetecting RAID arrays.
md: autorun ...
md: ... autorun DONE.
NET4: Linux TCP/IP 1.0 for NET4.0
IP Protocols: ICMP, UDP, TCP, IGMP
IP: routing cache hash table of 512 buckets, 4Kbytes
TCP: Hash tables configured (established 8192 bind 16384)
NET4: Unix domain sockets 1.0/SMP for Linux NET4.0.
RAMDISK: Compressed image found at block 0
Freeing initrd memory: 512k freed
VFS: Mounted root (ext2 filesystem).
PCI: Found IRQ 5 for device 00:06.0
PCI: Sharing IRQ 5 with 00:04.2
scsi0 : Adaptec AIC7XXX EISA/VLB/PCI SCSI HBA DRIVER, Rev 6.2.8
        <Adaptec aic7890/91 Ultra2 SCSI adapter>
        aic7890/91: Ultra2 Wide Channel A, SCSI Id=7, 32/253 SCBs

  Vendor: IBM       Model: DNES-309170W      Rev: SAH0
  Type:   Direct-Access                      ANSI SCSI revision: 03
(scsi0:A:0): 40.000MB/s transfers (20.000MHz, offset 31, 16bit)
  Vendor: TEAC      Model: CD-ROM CD-532S    Rev: 1.0A
  Type:   CD-ROM                             ANSI SCSI revision: 02
scsi0:A:0:0: Tagged Queuing enabled.  Depth 32
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
SCSI device sda: 17916240 512-byte hdwr sectors (9173 MB)
Partition check:
 sda: sda1 sda2 sda3
PCI: Found IRQ 15 for device 00:0a.0
3c59x: Donald Becker and others. www.scyld.com/network/vortex.html
See Documentation/networking/vortex.txt
00:0a.0: 3Com PCI 3c595 Vortex 100baseTx at 0xa800. Vers LK1.1.16
00:0a.0: Overriding PCI latency timer (CFLT) setting of 32, new value is 248.
 00:a0:24:3d:1d:2f, IRQ 15
  product code 4255 rev 00.0 date 11-13-95
  Internal config register is 41001b, transceivers 0xe10a.
  64K word-wide RAM 3:1 Rx:Tx split, 100baseTX interface.
00:0a.0: scatter/gather disabled. h/w checksums disabled
cramfs: wrong magic
reiserfs: checking transaction log (device 08:02) ...
Using r5 hash to sort names
ReiserFS version 3.6.25
VFS: Mounted root (reiserfs filesystem) readonly.
Trying to move old root to /initrd ... failed
Unmounting old root
Trying to free ramdisk memory ... okay
Freeing unused kernel memory: 144k freed
md: Autodetecting RAID arrays.
md: autorun ...
md: ... autorun DONE.
LVM version 1.0.5+(22/07/2002) module loaded
Adding Swap: 257000k swap-space (priority 42)
IPv6 v0.8 for NET4.0
IPv6 over IPv4 tunneling driver
ohci1394: $Rev: 758 $ Ben Collins <bcollins@debian.org>
ohci1394_0: Unexpected PCI resource length of 1000!
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[e0800000-e08007ff]  Max Packet=[2048]
ieee1394: SelfID completion called outside of bus reset!
ieee1394: Host added: Node[00:1023]  GUID[00601d00000000dd]  [Linux OHCI-1394]
ieee1394: Device added: Node[01:1023]  GUID[0080458050eec283]  [Panasonic]
ieee1394: SelfID completion called outside of bus reset!
raw1394: /dev/raw1394 device initialized
usb.c: registered new driver usbdevfs
usb.c: registered new driver hub
usb-uhci.c: $Revision: 1.275 $ time 14:15:20 Feb 28 2003
usb-uhci.c: High bandwidth mode enabled
PCI: Found IRQ 5 for device 00:04.2
PCI: Sharing IRQ 5 with 00:06.0
usb-uhci.c: USB UHCI at I/O 0xb400, IRQ 5
usb-uhci.c: Detected 2 ports
usb.c: new USB bus registered, assigned bus number 1
hub.c: USB hub found
hub.c: 2 ports detected
usb-uhci.c: v1.275:USB Universal Host Controller Interface driver
uhci.c: USB Universal Host Controller Interface driver v1.1
hub.c: new USB device 00:04.2-1, assigned address 2
usb-ohci.c: USB OHCI at membase 0xc89ac000, IRQ 10
usb-ohci.c: usb-02:09.0, Lucent Microelectronics USS-312 USB Controller
usb.c: new USB bus registered, assigned bus number 2
hub.c: USB hub found
hub.c: 2 ports detected
usb.c: USB device 2 (vend/prod 0xd50/0x10) is not claimed by any active driver.
hub.c: new USB device 00:04.2-2, assigned address 3
hub.c: USB hub found
hub.c: 4 ports detected
mice: PS/2 mouse device common for all mice
hub.c: new USB device 00:04.2-2.1, assigned address 4
usb.c: USB device 4 (vend/prod 0x5ac/0x202) is not claimed by any active driver.
hub.c: new USB device 00:04.2-2.2, assigned address 5
usb.c: USB device 5 (vend/prod 0x5ac/0x301) is not claimed by any active driver.
hub.c: new USB device 00:04.2-2.3, assigned address 6
usb.c: USB device 6 (vend/prod 0x1645/0x8093) is not claimed by any active driver.
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 6, lun 0
(scsi0:A:6): 20.000MB/s transfers (20.000MHz, offset 16)
sr0: scsi3-mmc drive: 0x/0x cd/rw caddy
Uniform CD-ROM driver Revision: 3.12
usb.c: registered new driver hiddev
usb.c: registered new driver hid
usb-uhci.c: interrupt, status 2, frame# 702
hiddev0: USB HID v1.00 Pointer [Cleware GmbH USB temp] on usb1:2.0
input0: USB HID v1.00 Keyboard [Alps Electric?M2452 M2452] on usb1:4.0
input1: USB HID v1.00 Mouse [Logitech M4848] on usb1:5.0
hid-core.c: v1.8.1 Andreas Gal, Vojtech Pavlik <vojtech@suse.cz>
hid-core.c: USB HID support drivers
usb.c: registered new driver serial
usbserial.c: USB Serial support registered for Generic
usbserial.c: USB Serial Driver core v1.4
usbserial.c: USB Serial support registered for Keyspan PDA
usbserial.c: USB Serial support registered for Keyspan PDA - (prerenumeration)
usbserial.c: USB Serial support registered for Xircom / Entregra PGS - (prerenumeration)
usbserial.c: Xircom / Entregra PGS - (prerenumeration) converter detected
keyspan_pda.c: USB Keyspan PDA Converter driver v1.1
usb.c: USB disconnect on device 00:04.2-2.3 address 6
usbserial.c: Xircom / Entregra PGS - (prerenumeration) converter now disconnected from ttyUSB0
hub.c: new USB device 00:04.2-2.3, assigned address 7
usbserial.c: Keyspan PDA converter detected
usbserial.c: Keyspan PDA converter now attached to ttyUSB0 (or usb/tts/0 for devfs)
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
ieee1394: SelfID completion called outside of bus reset!
ieee1394: Device added: Node[00:1023]  GUID[00010410100036e0]  ["DViCO" ]
ieee1394: Node 00:1023 changed to 01:1023
ieee1394: Node 01:1023 changed to 02:1023
ieee1394: SelfID completion called outside of bus reset!
ieee1394: sbp2: Node 00:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
scsi1 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
$Rev: 792 $ James Goodwin <jamesg@filanet.com>
SBP-2 module load options:
- Max speed supported: S400
- Max sectors per I/O supported: 255
- Max outstanding commands supported: 64
- Max outstanding commands per lun supported: 1
- Serialized I/O (debug): no
- Exclusive login: yes
  Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
  Type:   Direct-Access                      ANSI SCSI revision: 02
Attached scsi disk sdb at scsi1, channel 0, id 0, lun 0
SCSI device sdb: 58605120 512-byte hdwr sectors (30006 MB)
 sdb: [mac] sdb1 sdb2 sdb3 sdb4 sdb5
ieee1394: SelfID completion called outside of bus reset!
ieee1394: Node 01:1023 changed to 00:1023
ieee1394: Node 02:1023 changed to 01:1023
ieee1394: Host removed: Node[00:1023]  GUID[00010410100036e0]  ["DViCO" ]
ieee1394: SelfID completion called outside of bus reset!
ieee1394: sbp2: Logged out of SBP-2 device
scsi : 1 host left.
ieee1394: SelfID completion called outside of bus reset!
ieee1394: Device added: Node[00:1023]  GUID[00010410100036e0]  ["DViCO" ]
ieee1394: Node 00:1023 changed to 01:1023
ieee1394: Node 01:1023 changed to 02:1023
Unable to handle kernel NULL pointer dereference at virtual address 00000000
 printing eip:
c897e882
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<c897e882>]    Not tainted
EFLAGS: 00010246
eax: 00000000   ebx: 00000000   ecx: 00000000   edx: c11be000
esi: c11be000   edi: 0000000e   ebp: 0000000e   esp: c6ba3fb4
ds: 0018   es: 0018   ss: 0018
Process knodemgrd (pid: 610, stackpage=c6ba3000)
Stack: 00000000 c11be0f8 ffffffc3 c897e934 c11be000 0000000e c78a6fa0 c78a6fb8 
       c8981144 c11be000 c897e99b c11be000 00000f00 c6cd3e74 c11be000 c0107373 
       c78a6fa0 c897e940 c78a6fa4 
Call Trace:    [<c897e934>] [<c8981144>] [<c897e99b>] [<c0107373>] [<c897e940>]

Code: 8b 1b 3d 54 11 98 c8 74 1c 39 70 10 75 f0 39 78 20 74 eb 50 
 <5>ieee1394: SelfID completion called outside of bus reset!
Module                  Size  Used by    Not tainted
sbp2                   16384   1  (initializing)
isa-pnp                30480   0  (unused)
keyspan_pda            10296   0  (unused)
usbserial              18524   0  [keyspan_pda]
keybdev                 1892   0  (unused)
hid                    18756   0  (unused)
st                     27708   0  (autoclean) (unused)
sr_mod                 14680   0  (autoclean)
cdrom                  26944   0  (autoclean) [sr_mod]
sg                     26844   0  (autoclean)
mousedev                4308   0  (unused)
joydev                  5856   0  (unused)
evdev                   4320   0  (unused)
input                   3104   0  [keybdev hid mousedev joydev evdev]
usb-ohci               18632   0  (unused)
usb-uhci               22256   0  (unused)
usbcore                57996   1  [keyspan_pda usbserial hid usb-ohci usb-uhci]
raw1394                15292   0  (unused)
ohci1394               16340   0  (unused)
ieee1394               33520   0  [sbp2 raw1394 ohci1394]
ipv6                  140916  -1  (autoclean)
lvm-mod                56192   0  (autoclean)
autofs                 10004   3 
3c59x                  26288   1 
reiserfs              180532   1 
aic7xxx               119896   3 
00:00.0 Host bridge: Intel Corp. 440BX/ZX/DX - 82443BX/ZX/DX Host bridge (rev 03)
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR+ FastB2B-
	Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort+ >SERR- <PERR-
	Latency: 64
	Region 0: Memory at e4000000 (32-bit, prefetchable) [size=64M]
	Capabilities: [a0] AGP version 1.0
		Status: RQ=32 Iso- ArqSz=0 Cal=0 SBA+ ITACoh- GART64- HTrans- 64bit- FW- AGP3- Rate=x1,x2
		Command: RQ=1 ArqSz=0 Cal=0 SBA- AGP- GART64- 64bit- FW- Rate=<none>

00:01.0 PCI bridge: Intel Corp. 440BX/ZX/DX - 82443BX/ZX/DX AGP bridge (rev 03) (prog-if 00 [Normal decode])
	Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr- Stepping- SERR+ FastB2B-
	Status: Cap- 66Mhz+ UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 64
	Bus: primary=00, secondary=01, subordinate=01, sec-latency=64
	I/O behind bridge: 0000d000-0000dfff
	Memory behind bridge: e1800000-e3dfffff
	Prefetchable memory behind bridge: e3f00000-e3ffffff
	BridgeCtl: Parity- SERR- NoISA- VGA+ MAbort- >Reset- FastB2B+

00:04.0 ISA bridge: Intel Corp. 82371AB/EB/MB PIIX4 ISA (rev 02)
	Control: I/O+ Mem+ BusMaster+ SpecCycle+ MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 0

00:04.1 IDE interface: Intel Corp. 82371AB/EB/MB PIIX4 IDE (rev 01) (prog-if 80 [Master])
	Control: I/O+ Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 32
	Region 4: I/O ports at b800 [size=16]

00:04.2 USB Controller: Intel Corp. 82371AB/EB/MB PIIX4 USB (rev 01) (prog-if 00 [UHCI])
	Control: I/O+ Mem- BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 32
	Interrupt: pin D routed to IRQ 5
	Region 4: I/O ports at b400 [size=32]

00:04.3 Bridge: Intel Corp. 82371AB/EB/MB PIIX4 ACPI (rev 02)
	Control: I/O+ Mem+ BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap- 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Interrupt: pin ? routed to IRQ 9

00:06.0 SCSI storage controller: Adaptec AHA-2940U2/U2W / 7890/7891
	Subsystem: Adaptec 2940U2W SCSI Controller
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 32 (9750ns min, 6250ns max), cache line size 08
	Interrupt: pin A routed to IRQ 5
	BIST result: 00
	Region 0: I/O ports at b000 [disabled] [size=256]
	Region 1: Memory at e1000000 (64-bit, non-prefetchable) [size=4K]
	Expansion ROM at <unassigned> [disabled] [size=128K]
	Capabilities: [dc] Power Management version 1
		Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
		Status: D0 PME-Enable- DSel=0 DScale=0 PME-

00:0a.0 Ethernet controller: 3Com Corporation 3c595 100BaseTX [Vortex]
	Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap- 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 248 (750ns min, 2000ns max)
	Interrupt: pin A routed to IRQ 15
	Region 0: I/O ports at a800 [size=32]
	Expansion ROM at <unassigned> [disabled] [size=64K]

00:0c.0 PCI bridge: Texas Instruments PCI2250 PCI-to-PCI Bridge (rev 01) (prog-if 00 [Normal decode])
	Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 32, cache line size 08
	Bus: primary=00, secondary=02, subordinate=02, sec-latency=32
	Memory behind bridge: e0000000-e0ffffff
	BridgeCtl: Parity- SERR- NoISA+ VGA- MAbort- >Reset- FastB2B-
	Capabilities: [dc] Power Management version 2
		Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
		Status: D0 PME-Enable- DSel=0 DScale=0 PME-
		Bridge: PM- B3+
	Capabilities: [e4] #06 [0000]

01:00.0 VGA compatible controller: ATI Technologies Inc 3D Rage Pro AGP 1X/2X (rev 5c) (prog-if 00 [VGA])
	Subsystem: ATI Technologies Inc Rage Pro Turbo AGP 2X
	Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping+ SERR- FastB2B-
	Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 64 (2000ns min), cache line size 08
	Interrupt: pin A routed to IRQ 11
	Region 0: Memory at e2000000 (32-bit, non-prefetchable) [size=16M]
	Region 1: I/O ports at d800 [size=256]
	Region 2: Memory at e1800000 (32-bit, non-prefetchable) [size=4K]
	Expansion ROM at e3fe0000 [disabled] [size=128K]
	Capabilities: [50] AGP version 1.0
		Status: RQ=256 Iso- ArqSz=0 Cal=0 SBA+ ITACoh- GART64- HTrans- 64bit- FW- AGP3- Rate=x1,x2
		Command: RQ=1 ArqSz=0 Cal=0 SBA- AGP- GART64- 64bit- FW- Rate=<none>

02:00.0 FireWire (IEEE 1394): Lucent Microelectronics FW323 (rev 04) (prog-if 10 [OHCI])
	Subsystem: Lucent Microelectronics FW323
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 32 (3000ns min, 6000ns max), cache line size 08
	Interrupt: pin A routed to IRQ 11
	Region 0: Memory at e0800000 (32-bit, non-prefetchable) [size=4K]
	Capabilities: [44] Power Management version 2
		Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0+,D1+,D2+,D3hot+,D3cold-)
		Status: D0 PME-Enable- DSel=0 DScale=0 PME+

02:09.0 USB Controller: Lucent Microelectronics USS-312 USB Controller (rev 10) (prog-if 10 [OHCI])
	Subsystem: Lucent Microelectronics USS-312 USB Controller
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
	Status: Cap- 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
	Latency: 32 (750ns min, 21500ns max)
	Interrupt: pin A routed to IRQ 10
	Region 0: Memory at e0000000 (32-bit, non-prefetchable) [size=4K]

--azLHFNyN32YCQGCU--



