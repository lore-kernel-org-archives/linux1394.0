From: Olaf Hering <olh@suse.de>
Subject: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030426173207.GA5296@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 10:33:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I just got that one with 2.4.21-rc1-cset-1.1122-to-1.1137 on a old pmac
7200. The same config worked ok with 2.4.21-pre7-cset-1.1100-to-1.1116:

Oops: kernel access of bad area, sig: 11
NIP: C00C4D38 XER: C000BE6F LR: C00C65D4 SP: C05E7D60 REGS: c05e7cb0 TRAP: 0300    Not tainted
Using defaults from ksymoops -t elf32-powerpc -a powerpc:common
MSR: 00009030 EE: 1 PR: 0 FP: 0 ME: 1 IR/DR: 11
TASK = c05e6000[1] 'swapper' Last syscall: 120 
last math 00000000 last altivec 00000000
GPR00: 00000000 C05E7D60 C05E6000 C067D660 00000000 00000000 047FF000 00000000 
GPR08: C05BA140 00000000 C067D674 C00C4C60 000047FF DEADBEEF DEADBEEF DEADBEEF 
GPR16: DEADBEEF DEADBEEF DEADBEEF DEADBEEF 003FF000 C05E7D80 00000000 00000000 
GPR24: 00000000 C05E7D80 C05BA140 00000000 C066DC20 C05BA140 00000000 C0190000 
Call backtrace: 
C05BA140 C00C65D4 C00BDF94 C00BE8C0 C00E1D84 C00D6D94 C00E4270 
C01D1644 C01D1694 C000397C C00085E8 
Kernel panic: Attempted to kill init!
Warning (Oops_read): Code line not seen, dumping what data is available

>>NIP; c00c4d38 <initialize_merge_fn+80/148>   <=====
Trace; c05ba140 <END_OF_CODE+37ca88/????>
Trace; c00c65d4 <scan_scsis+78/4f8>
Trace; c00bdf94 <scsi_register_host+2c4/3cc>
Trace; c00be8c0 <scsi_register_module+44/58>
Trace; c00e1d84 <sbp2_add_host+90/150>
Trace; c00d6d94 <hpsb_register_highlevel+c0/118>
Trace; c00e4270 <sbp2_module_init+44/ac>
Trace; c01d1644 <do_initcalls+30/50>
Trace; c01d1694 <do_basic_setup+30/40>
Trace; c000397c <init+14/1ac>
Trace; c00085e8 <arch_kernel_thread+2c/38>


1 warning issued.  Results may not be reliable.
builds@ibook:~/kernel/linux-2.4.21-rc1-cset-1.1122-to-1.1137> 

Open Firmware, 1.0.5
To continue booting the MacOS type:
BYE<return>
To continue booting from the default boot device type:
BOOT<return>
 ok
0 > boot enet console=ttyS0,38400 root=0808 file: 192.168.1.5,//oldworld_coffloading XCOFF
tsize=594C dsize=125000 bsize=215DC entry=500000
SECTIONS:
.text    00500000 00500000 0000594C 000000D4
.data    00506000 00506000 00125000 00005A20
.bss     0062B000 0062B000 000215DC 00000000
loading .text, done..
loading .data, done..
clearing .bss, done..
coffboot starting: loaded at 0x00500000
heap at 0x0062b54c
gunzipping (0x00000000 <- 0x00506b6c:0x005f0017)...done 2104496 bytes
47224 bytes of heap consumed, max in use 40776
CLAIM failedstart address = 0x0
opening display /platinum@F8000000 failed
copying OF device tree...done
Calling quiesce ...
returning 0x00000000 from prom_init
Memory BAT mapping: BAT2=8Mb, BAT3=8Mb, residual: 72Mb
Total memory = 72MB; using 256kB for hash table (at c0280000)
Linux version 2.4.21-rc1-cset-1.1122-to-1.1137 (builds@ibook) (gcc version 3.2.3) #1 Sam Apr 26 18:42:01 CEST 2003
Found a Grand Central mac-io controller, rev: 2, mapped at 0xfdf00000
PowerMac motherboard: Unknown PowerSurge
Cache coherency enabled for bandit/PSX
Found Bandit PCI host bridge at 0xf2000000. Firmware bus number: 0->1
On node 0 totalpages: 18432
zone(0): 18432 pages.
zone(1): 0 pages.
zone(2): 0 pages.
Kernel command line: console=ttyS0,38400 root=0808
System has 32 possible interrupts
GMT Delta read from XPRAM: 60 minutes, DST: off
Console: colour dummy device 80x25
Calibrating delay loop... 89.49 BogoMIPS
Memory: 70032k available (1492k kernel code, 672k data, 148k init, 0k highmem)
System.map loaded at 0xc05f1000 for debugger, size: 235737 bytes
Dentry cache hash table entries: 16384 (order: 5, 131072 bytes)
Inode cache hash table entries: 8192 (order: 4, 65536 bytes)
Mount cache hash table entries: 512 (order: 0, 4096 bytes)
Buffer-cache hash table entries: 4096 (order: 2, 16384 bytes)
Page-cache hash table entries: 32768 (order: 5, 131072 bytes)
POSIX conformance testing by UNIFIX
PCI: Probing PCI hardware
Macintosh CUDA driver v0.5 for Unified ADB.
isapnp: Scanning for PnP cards...
isapnp: No Plug & Play device found
Linux NET4.0 for Linux 2.4
Based upon Swansea University Computer Society NET3.039
Initializing RT netlink socket
Starting kswapd
i2c-core.o: i2c core module
i2c-dev.o: i2c /dev entries driver module
i2c-core.o: driver i2c-dev dummy driver registered.
i2c-proc.o version 2.6.1 (20010825)
Total VRAM = 2MB 0011
Monitor sense value = 0x623, using video mode 17 and color mode 1.
Console: switching to colour frame buffer device 128x48
fb0: platinum frame buffer device
input0: Macintosh mouse button emulation
pty: 256 Unix98 ptys configured
Serial driver version 5.05c (2001-07-08) with MANY_PORTS SHARE_IRQ SERIAL_PCI ISAPNP enabled
Generic RTC Driver v1.07
Floppy drive(s): fd0 is 2.88M
floppy0: no floppy controllers found
RAMDISK driver initialized: 16 RAM disks of 128000K size 1024 blocksize
loop: loaded (max 8 devices)
eth0: MACE at 00:05:02:f4:1b:1d, chip revision 25.64
SCSI subsystem driver Revision: 1.00
scsi0 : 53C94
  Vendor: IBM       Model: DDRS-34560D       Rev: DC1B
  Type:   Direct-Access                      ANSI SCSI revision: 02
  Vendor: MATSHITA  Model: CD-ROM CR-8005    Rev: 2.0h
  Type:   CD-ROM                             ANSI SCSI revision: 02
  Vendor: IOMEGA    Model: ZIP 100 PLUS      Rev: J.66
  Type:   Direct-Access                      ANSI SCSI revision: 02
Attached scsi disk sda at scsi0, channel 0, id 1, lun 0
Attached scsi removable disk sdb at scsi0, channel 0, id 5, lun 0
SCSI device sda: 8925000 512-byte hdwr sectors (4570 MB)
Partition check:
 sda: [mac] sda1 sda2 sda3 sda4 sda5 sda6 sda7 sda8 sda9
sdb : READ CAPACITY failed.
sdb : status = 1, message = 00, host = 0, driver = 08
Current sd00:00: sense key Not Ready
Additional sense indicates Medium not present
sdb : block size assumed to be 512 bytes, disk size 1GB.
 sdb: I/O error: dev 08:10, sector 0
 I/O error: dev 08:10, sector 0
 unable to read partition table
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 3, lun 0
sr0: scsi-1 drive
Uniform CD-ROM driver Revision: 3.12
ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 01:00.0 (0014 -> 0016)
ohci1394_0: Unexpected PCI resource length of 1000!
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[24]  MMIO=[80801000-808017ff]  Max Packet=[2048]
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Serial port locked ON by debugger !
vector: 300 at pc = c00c4d38 (T initialize_merge_fn+0x80), lr = c00c65d4 (T scan_scsis+0x78)
msr = 9030, sp = c05e7d60 [c05e7cb0]
dar = 40, dsisr = 40000000
current = c05e6000, pid = 1, comm = swapper
mon> bt
type  address   count
mon> t
backtrace:
c05ba140
c00c65d4 (T scan_scsis+0x78)
c00bdf94 (t scsi_register_host+0x2c4)
c00be8c0 (T scsi_register_module+0x44)
c00e1d84 (t sbp2_add_host+0x90)
c00d6d94 (T hpsb_register_highlevel+0xc0)
c00e4270 (t sbp2_module_init+0x44)
c01d1644 (t do_initcalls+0x30)
c01d1694 (t do_basic_setup+0x30)
c000397c (t init+0x14)
c00085e8 (T arch_kernel_thread+0x2c)
mon> 
mon> ?
Commands:
  d     dump bytes
  di    dump instructions
  df    dump float values
  dd    dump double values
  e     print exception information
  h     dump hash table
  m     examine/change memory
  mm    move a block of memory
  ms    set a block of memory
  md    compare two blocks of memory
  M     print System.map
  r     print registers
  S     print special registers
  t     print backtrace
  la    lookup address in system.map
  ls    lookup symbol in system.map
  x     exit monitor
mon> r
R00 = 00000000   R01 = c05e7d60   R02 = c05e6000   R03 = c067d660
R04 = 00000000   R05 = 00000000   R06 = 047ff000   R07 = 00000000
R08 = c05ba140   R09 = 00000000   R10 = c067d674   R11 = c00c4c60
R12 = 000047ff   R13 = deadbeef   R14 = deadbeef   R15 = deadbeef
R16 = deadbeef   R17 = deadbeef   R18 = deadbeef   R19 = deadbeef
R20 = 003ff000   R21 = c05e7d80   R22 = 00000000   R23 = 00000000
R24 = 00000000   R25 = c05e7d80   R26 = c05ba140   R27 = 00000000
R28 = c066dc20   R29 = c05ba140   R30 = 00000000   R31 = c0190000
pc  = c00c4d38   msr = 00009030   lr  = c00c65d4   cr  = 33000033
ctr = 00000000   xer = c000be6f   trap =  300
mon> S
msr = 1030, pvr = 10002
sprg0-3 = 9032 5e7ca0 0 5e6268
srr0 = c0089c18, srr1 = 1030
sr0-15 = 20000000 20000111 20000222 20000333 20000444 20000555 20000666 20000777 20000888 20000999 20000aaa 20000bbb 20000ccc 20000ddd 20000eee 20000fff
sp = c05e7ac0 toc = c05e6000
mon> 

I will see if the svn tree fixes things, or if it goes away after reboot.
This is a cold boot.



-- 
USB is for mice, FireWire is for men!



