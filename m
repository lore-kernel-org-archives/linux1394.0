From: Andre Eisenbach <andre@eisenbach.com>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
References: <200406210125.23577.andre@eisenbach.com> <20040621040741.7a07d160.akpm@osdl.org>
In-Reply-To: <20040621040741.7a07d160.akpm@osdl.org>
MIME-Version: 1.0
Message-Id: <200406211659.24495.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 15:41:04 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-acpi@intel.com

Am Montag 21 Juni 2004 04:07 schrieb Andrew Morton:
> (switched mailing lists)

Not sure I can post to all lists. Let's see...

> There are no 1394 changes in 2.6.7-mm1.  Does 2.6.7 work OK?

Apparently not. I've just finished compiling and testing 2.6.7, 2.6.6, 2.6.5, 
2.6.4 and 2.6.3.

It works onnly with 2.6.3. All subsequent kernels do not work.

> and send us the output from
>
> 	diff -u good bad

Output below. Good kernel is 2.6.3, bad kernel is 2.6.4.

Thanks for your help, Andrew! I am quite honored.

Cheers,
   Andre

--- dmesg_263	2004-06-21 14:33:48.000000000 -0700
+++ dmesg_264	2004-06-21 14:58:59.000000000 -0700
@@ -1,4 +1,4 @@
-Linux version 2.6.3 (root@2100z) (gcc version 3.3.3 20040412 (Gentoo Linux 
3.3.3-r6, ssp-3.3.2-2, pie-8.7.6)) #1 Mon Jun 21 13:30:16 PDT 2004
+Linux version 2.6.4 (root@2100z) (gcc version 3.3.3 20040412 (Gentoo Linux 
3.3.3-r6, ssp-3.3.2-2, pie-8.7.6)) #1 Mon Jun 21 14:56:47 PDT 2004
 BIOS-provided physical RAM map:
  BIOS-e820: 0000000000000000 - 000000000009f800 (usable)
  BIOS-e820: 000000000009f800 - 00000000000a0000 (reserved)
@@ -21,13 +21,13 @@
 ACPI: SSDT (v001 PTLTD  POWERNOW 0x06040000  LTP 0x00000001) @ 0x1befeec7
 ACPI: DSDT (v001    ATI U1_M1535 0x06040000 MSFT 0x0100000d) @ 0x00000000
 Built 1 zonelists
-Kernel command line: BOOT_IMAGE=gentoo_263 ro root=305
+Kernel command line: BOOT_IMAGE=gentoo_264 ro root=305
 Initializing CPU#0
 PID hash table entries: 2048 (order 11: 16384 bytes)
-Detected 1788.741 MHz processor.
+Detected 1789.000 MHz processor.
 Using tsc for high-res timesource
 Console: colour VGA+ 80x25
-Memory: 448276k/457664k available (2607k kernel code, 8612k reserved, 1121k 
data, 164k init, 0k highmem)
+Memory: 448248k/457664k available (2625k kernel code, 8640k reserved, 1130k 
data, 168k init, 0k highmem)
 Checking if this processor honours the WP bit even in supervisor mode... Ok.
 Calibrating delay loop... 3538.94 BogoMIPS
 Dentry cache hash table entries: 65536 (order: 6, 262144 bytes)
@@ -49,7 +49,7 @@
 PCI: PCI BIOS revision 2.10 entry at 0xfd87b, last bus=2
 PCI: Using configuration type 1
 mtrr: v2.0 (20020519)
-ACPI: Subsystem revision 20040116
+ACPI: Subsystem revision 20040220
 ACPI: IRQ9 SCI: Level Trigger.
 ACPI: Interpreter enabled
 ACPI: Using PIC for interrupt routing
@@ -91,8 +91,7 @@
 radeonfb: Power Management enabled for Mobility chipsets
 mtrr: base(0xe0000000) is not aligned on a size(0xf000000) boundary
 radeonfb: ATI Radeon C6  SDR SGRAM 240 MB
-SBF: Simple Boot Flag extension found and enabled.
-SBF: Setting boot flags 0x1
+Simple Boot Flag 0x1
 Machine check exception polling timer started.
 powernow: PowerNOW! Technology present. Can scale: frequency and voltage.
 powernow: Found PSB header at c00f15c0
@@ -112,9 +111,8 @@
 ACPI: Power Button (FF) [PWRF]
 ACPI: Lid Switch [LID]
 ACPI: Processor [CPU0] (supports C1 C2)
-ACPI: Thermal Zone [THRM] (65 C)
+ACPI: Thermal Zone [THRM] (68 C)
 Console: switching to colour frame buffer device 175x65
-pty: 256 Unix98 ptys configured
 lp: driver loaded but no devices found
 Linux agpgart interface v0.100 (c) Dave Jones
 agpgart: Detected Ati IGP320/M chipset
@@ -156,10 +154,10 @@
  hda: hda1 hda2 hda3 hda4 < hda5 hda6 hda7 >
 hdc: ATAPI 24X DVD-ROM CD-R/RW drive, 2048kB Cache, DMA
 Uniform CD-ROM driver Revision: 3.20
-ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
+ohci1394: $Rev: 1172 $ Ben Collins <bcollins@debian.org>
 ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[9]  MMIO=[d0007000-d00077ff]  
Max Packet=[2048]
 video1394: Installed video1394 module
-raw1394: /dev/raw1394 device initialized
+ieee1394: raw1394: /dev/raw1394 device initialized
 Console: switching to colour frame buffer device 175x65
 ohci_hcd: 2004 Feb 02 USB 1.1 'Open' Host Controller (OHCI) Driver (PCI)
 ohci_hcd: block sizes: ed 64 td 64
@@ -191,22 +189,22 @@
 ALSA device list:
   #0: ALI 5451 at 0x8400, irq 5
 NET: Registered protocol family 2
-ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000bcd009e53243d]
 IP: routing cache hash table of 4096 buckets, 32Kbytes
 TCP: Hash tables configured (established 32768 bind 65536)
-ip_conntrack version 2.1 (3575 buckets, 28600 max) - 300 bytes per conntrack
+ip_conntrack version 2.1 (3575 buckets, 28600 max) - 296 bytes per conntrack
 ip_tables: (C) 2000-2002 Netfilter core team
 ipt_recent v0.3.1: Stephen Frost <sfrost@snowman.net>.  
http://snowman.net/projects/ipt_recent/
 arp_tables: (C) 2002 David S. Miller
 NET: Registered protocol family 1
 NET: Registered protocol family 17
 ACPI: (supports S0 S3 S4 S5)
+ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000bcd009e53243d]
 found reiserfs format "3.6" with standard journal
 Reiserfs journal params: device hda5, size 8192, journal first block 18, max 
trans len 1024, max batch 900, max commit age 30, max trans age 30
 reiserfs: checking transaction log (hda5) for (hda5)
 Using r5 hash to sort names
 VFS: Mounted root (reiserfs filesystem) readonly.
-Freeing unused kernel memory: 164k freed
+Freeing unused kernel memory: 168k freed
 Adding 506036k swap on /dev/hda3.  Priority:-1 extents:1
 found reiserfs format "3.6" with standard journal
 Reiserfs journal params: device hda6, size 8192, journal first block 18, max 
trans len 1024, max batch 900, max commit age 30, max trans age 30
@@ -216,24 +214,14 @@
 Reiserfs journal params: device hda7, size 8192, journal first block 18, max 
trans len 1024, max batch 900, max commit age 30, max trans age 30
 reiserfs: checking transaction log (hda7) for (hda7)
 Using r5 hash to sort names
+blk: queue dbd52200, I/O limit 4095Mb (mask 0xffffffff)
 Linux Kernel Card Services
   options:  [pci] [cardbus] [pm]
 Yenta: CardBus bridge found at 0000:00:0a.0 [0000:0000]
 Yenta: ISA IRQ mask 0x0818, PCI irq 10
 Socket status: 30000007
-blk: queue dbd51400, I/O limit 4095Mb (mask 0xffffffff)
-sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
+sbp2: $Rev: 1170 $ Ben Collins <bcollins@debian.org>
 ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001a35000019228]
 ieee1394: The root node is not cycle master capable; selecting a new root 
node and resetting...
 ieee1394: Node changed: 0-01:1023 -> 0-00:1023
 ieee1394: Node changed: 0-00:1023 -> 0-01:1023
-scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
-ieee1394: sbp2: Logged into SBP-2 device
-ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
-  Vendor: TOSHIBA   Model: MK3021GAS         Rev: 0.01
-  Type:   Direct-Access                      ANSI SCSI revision: 02
-SCSI device sda: 58605120 512-byte hdwr sectors (30006 MB)
-SCSI device sda: drive cache: write through
- sda: sda1 sda2 sda3 sda4
-Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
-Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0



