From: Robert =?ISO-8859-1?Q?F=FChricht?= <the_master_of_disaster@gmx.at>
Subject: Error when accessing firewire disc
Message-ID: <20050101224245.60baa453@hephaestos.kepler>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan  1 13:43:08 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I get this when trying to play a movie directly from a FAT32 formatted firewire disc.
I have this problem since 2.6.8, and am now using 2.6.10-gentoo-r1 with 
the latest iee1394 drivers from the SVN repository (Rev 1241).

--- DMESG OUTPUT ---
ohci1394: $Rev: 1236 $ Ben Collins <bcollins@debian.org>
ACPI: PCI interrupt 0000:01:06.0[A] -> GSI 18 (level, low) -> IRQ 209
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[209]  MMIO=[e7001000-e70017ff]  Max Packet=[2048]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001a35000023342]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[00301bb10000271f]
sbp2: $Rev: 1238 $ Ben Collins <bcollins@debian.org>
scsi3 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: IC35L120  Model: AVV207-0          Rev: 0.01
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sdc: 241254720 512-byte hdwr sectors (123522 MB)
SCSI device sdc: drive cache: write through
SCSI device sdc: 241254720 512-byte hdwr sectors (123522 MB)
SCSI device sdc: drive cache: write through
 sdc: sdc1
Attached scsi disk sdc at scsi3, channel 0, id 0, lun 0
ieee1394: sbp2: aborting sbp2 command
scsi3 : destination target 0, lun 0
        command = 0x28 00 04 b8 82 cb 00 00 80 00
cfq: depth 4 reached, tagging now on
ieee1394: sbp2: aborting sbp2 command
scsi3 : destination target 0, lun 0
        command = 0x28 00 04 b8 9c 2b 00 00 80 00
ieee1394: sbp2: aborting sbp2 command
scsi3 : destination target 0, lun 0
        command = 0x28 00 04 b8 aa 1b 00 00 80 00
--- /DMESG OUTPUT ---

-Robert

-- 
post tenebras lux, post fenestras tux



