From: Rich Walker <rw@shadow.org.uk>
Subject: Problems with Dell, PCMCIA firewire and external hard drive
Message-ID: <m3u0rc73yo.fsf@shadow.org.uk>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 26 17:01:13 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Very generic PCMCIA firewire card.
External 2.5" IDE <-> USB2.0+Firewire disk adapter
(Works with USB 1.1 on laptop motherboard)

When device inserted, it is recognised by the hardware - I can fdisk -l
/dev/sda successfully. But mount fails:


ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0030dd00300029ae]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[0030dd00300029ae]
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: WDIGTL    Model: WDxxxA001RTL      Rev: 52.1
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sda: 78140160 512-byte hdwr sectors (40008 MB)
sda: cache data unavailable
sda: assuming drive cache: write through
 /dev/scsi/host2/bus0/target0/lun0: p1 p2 p3 < p5 p6 p7 p8 p9 p10 p11 >
Attached scsi disk sda at scsi2, channel 0, id 0, lun 0
Attached scsi generic sg1 at scsi2, channel 0, id 0, lun 0,  type 0
SCSI error : <2 0 0 0> return code = 0x8000002
Info fld=0x2dc4400 (nonstd), Current sda: sense key Hardware Error
end_request: I/O error, dev sda, sector 65
printk: 210 messages suppressed.
Buffer I/O error on device sda1, logical block 1
lost page write due to I/O error on sda1
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 09 0d 00 00 02 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 0a 2f 00 00 02 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 40 45 00 00 02 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 40 4d 00 00 06 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 40 61 00 00 02 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 40 75 00 00 06 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 40 7f 00 00 02 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 00 00 c0 5b 00 00 08 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
scsi: Device offlined - not ready after error recovery: host 2 channel 0 id 0 lun 0
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 2317
Buffer I/O error on device sda1, logical block 1127
lost page write due to I/O error on sda1
scsi2 (0:0): rejecting I/O to offline device
Buffer I/O error on device sda1, logical block 24596
lost page write due to I/O error on sda1
scsi2 (0:0): rejecting I/O to offline device
Buffer I/O error on device sda1, logical block 24605
lost page write due to I/O error on sda1
scsi2 (0:0): rejecting I/O to offline device
Buffer I/O error on device sda1, logical block 32774
lost page write due to I/O error on sda1
scsi2 (0:0): rejecting I/O to offline device
Buffer I/O error on device sda1, logical block 32871
lost page write due to I/O error on sda1
Buffer I/O error on device sda1, logical block 32872
lost page write due to I/O error on sda1
Buffer I/O error on device sda1, logical block 32873
lost page write due to I/O error on sda1
Buffer I/O error on device sda1, logical block 32874
lost page write due to I/O error on sda1
Buffer I/O error on device sda1, logical block 32875
lost page write due to I/O error on sda1
Buffer I/O error on device sda1, logical block 32876
lost page write due to I/O error on sda1
scsi2 (0:0): rejecting I/O to offline device
[repeated]
scsi2 (0:0): rejecting I/O to offline device
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 2607
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 16453
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 16461
scsi2 (0:0): rejecting I/O to offline device
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 16481
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 16501
scsi2 (0:0): rejecting I/O to offline device
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 16511
SCSI error : <2 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 49243
scsi2 (0:0): rejecting I/O to offline device
[repeated]
scsi2 (0:0): rejecting I/O to offline device
kjournald starting.  Commit interval 5 seconds
scsi2 (0:0): rejecting I/O to offline device
EXT3-fs error (device sda1): ext3_get_inode_loc: unable to read inode block - inode=2, block=5
Aborting journal on device sda1.
scsi2 (0:0): rejecting I/O to offline device
scsi2 (0:0): rejecting I/O to offline device
EXT3-fs: corrupt root inode, run e2fsck
scsi2 (0:0): rejecting I/O to offline device
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0030dd00300029ae]
usb 1-1: new full speed USB device using address 2
Initializing USB Mass Storage driver...
scsi3 : SCSI emulation for USB Mass Storage devices
  Vendor: Genesys   Model: USB to IDE Disk   Rev: 0002
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sda: 78140160 512-byte hdwr sectors (40008 MB)
sda: assuming Write Enabled
sda: assuming drive cache: write through
 /dev/scsi/host3/bus0/target0/lun0: p1 p2 p3 < p5 p6 p7 p8 p9 p10 p11 >
Attached scsi removable disk sda at scsi3, channel 0, id 0, lun 0
Attached scsi generic sg1 at scsi3, channel 0, id 0, lun 0,  type 0
USB Mass Storage device found at 2
usbcore: registered new driver usb-storage
USB Mass Storage support registered.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on sda1, internal journal
EXT3-fs: recovery complete.
EXT3-fs: mounted filesystem with ordered data mode.
kjournald starting.  Commit interval 5 seconds
EXT3 FS on sda5, internal journal
EXT3-fs: recovery complete.
EXT3-fs: mounted filesystem with ordered data mode.
IA-32 Microcode Update Driver: v1.14 <tigran@veritas.com>



This is lspci:

0000:00:00.0 Host bridge: Intel Corp. 440BX/ZX/DX - 82443BX/ZX/DX Host bridge (rev 03)
	Flags: bus master, medium devsel, latency 32
	Memory at f4000000 (32-bit, prefetchable) [size=64M]
	Capabilities: [a0] AGP version 1.0

0000:00:01.0 PCI bridge: Intel Corp. 440BX/ZX/DX - 82443BX/ZX/DX AGP bridge (rev 03) (prog-if 00 [Normal decode])
	Flags: bus master, 66MHz, medium devsel, latency 32
	Bus: primary=00, secondary=01, subordinate=01, sec-latency=32
	I/O behind bridge: 0000e000-0000efff
	Memory behind bridge: fc000000-feffffff

0000:00:03.0 CardBus bridge: Texas Instruments PCI1225 (rev 01)
	Subsystem: Dell: Unknown device 00aa
	Flags: bus master, medium devsel, latency 168, IRQ 11
	Memory at 10000000 (32-bit, non-prefetchable) [size=4K]
	Bus: primary=00, secondary=02, subordinate=05, sec-latency=176
	Memory window 0: 10400000-107ff000 (prefetchable)
	Memory window 1: 10800000-10bff000
	I/O window 0: 00004000-000040ff
	I/O window 1: 00004400-000044ff
	16-bit legacy interface ports at 0001

0000:00:03.1 CardBus bridge: Texas Instruments PCI1225 (rev 01)
	Subsystem: Dell: Unknown device 00aa
	Flags: bus master, medium devsel, latency 168, IRQ 11
	Memory at 10001000 (32-bit, non-prefetchable) [size=4K]
	Bus: primary=00, secondary=06, subordinate=09, sec-latency=176
	Memory window 0: 10c00000-10fff000 (prefetchable)
	Memory window 1: 11000000-113ff000
	I/O window 0: 00004800-000048ff
	I/O window 1: 00004c00-00004cff
	16-bit legacy interface ports at 0001

0000:00:07.0 Bridge: Intel Corp. 82371AB/EB/MB PIIX4 ISA (rev 02)
	Flags: bus master, medium devsel, latency 0

0000:00:07.1 IDE interface: Intel Corp. 82371AB/EB/MB PIIX4 IDE (rev 01) (prog-if 80 [Master])
	Flags: bus master, medium devsel, latency 32
	I/O ports at 0860 [size=16]

0000:00:07.2 USB Controller: Intel Corp. 82371AB/EB/MB PIIX4 USB (rev 01) (prog-if 00 [UHCI])
	Flags: bus master, medium devsel, latency 32, IRQ 11
	I/O ports at dce0 [size=32]

0000:00:07.3 Bridge: Intel Corp. 82371AB/EB/MB PIIX4 ACPI (rev 03)
	Flags: medium devsel, IRQ 9

0000:00:08.0 Multimedia audio controller: ESS Technology ES1978 Maestro 2E (rev 10)
	Subsystem: Dell: Unknown device 00aa
	Flags: bus master, medium devsel, latency 32, IRQ 5
	I/O ports at d800 [size=256]
	Capabilities: [c0] Power Management version 2

0000:01:00.0 VGA compatible controller: ATI Technologies Inc Rage Mobility P/M AGP 2x (rev 64) (prog-if 00 [VGA])
	Subsystem: Dell Latitude CPt
	Flags: bus master, stepping, medium devsel, latency 32, IRQ 11
	Memory at fd000000 (32-bit, non-prefetchable) [size=16M]
	I/O ports at ec00 [size=256]
	Memory at fcfff000 (32-bit, non-prefetchable) [size=4K]
	Capabilities: [50] AGP version 1.0
	Capabilities: [5c] Power Management version 1

0000:02:00.0 Ethernet controller: Abocom Systems Inc ADMtek Centaur-C rev 17 [D-Link DFE-680TX] CardBus Fast Ethernet Adapter (rev 11)
	Subsystem: Abocom Systems Inc ADMtek Centaur-C rev 17 [D-Link DFE-680TX] CardBus Fast Ethernet Adapter
	Flags: bus master, medium devsel, latency 64, IRQ 11
	I/O ports at 4000 [size=256]
	Memory at 10800000 (32-bit, non-prefetchable) [size=1K]
	Expansion ROM at 10400000 [disabled] [size=128K]
	Capabilities: [c0] Power Management version 2

0000:06:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46) (prog-if 10 [OHCI])
	Flags: bus master, stepping, medium devsel, latency 64, IRQ 11
	Memory at 11000000 (32-bit, non-prefetchable) [size=2K]
	I/O ports at 4800 [size=128]
	Memory at 11000800 (32-bit, non-prefetchable) [size=256]
	Capabilities: [50] Power Management version 1


Current Debian kernel for 2.6-686 - I think 2.6.8.

Laptop is a Dell Latitude CPx.

cheers, Rich.


-- 
rich walker         |  Shadow Robot Company | rw@shadow.org.uk
technical director     251 Liverpool Road   |
need a Hand?           London  N1 1LX       | +UK 20 7700 2487
www.shadow.org.uk/products/newhand.shtml




