From: Olaf Hering <olh@suse.de>
Subject: sysfs block device path points to legacy
Message-ID: <20031206214631.GA8736@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  6 13:47:02 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

should the sbp2 device symlink point to the real pci device instead of legacy?
Using the svn repo doesnt change that.

Linux version 2.6.0-test11-0-olaf (geeko@buildhost) (gcc version 3.2.3 (SuSE Linux)) #52 Sat Dec 6 22:38:46 CET 2003

ohci1394: $Rev: 1085 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0000:01:00.0 (0014 -> 0016)
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[24]  MMIO=[80801000-808017ff]  Max Packet=[2048]
sbp2: $Rev: 1082 $ Ben Collins <bcollins@debian.org>
eth0: MACE at 00:05:02:f4:1b:1d, chip revision 25.64
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00010410100036e0]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[00601d00000000dd]
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Node 0-00:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sdd: 58605120 512-byte hdwr sectors (30006 MB)
sdd: asking for cache data failed
sdd: assuming drive cache: write through
 sdd: [mac] sdd1 sdd2 sdd3 sdd4 sdd5
Attached scsi disk sdd at scsi1, channel 0, id 0, lun 0
ieee1394: sbp2: Reconnected to SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
(none):/# ls -l /sys/block/sdd/device
lrwxrwxrwx    1 root     root           34 Dec  6 22:39 /sys/block/sdd/device -> ../../devices/legacy/host1/1:0:0:0

The real device is here:

/sys/devices/pci0000:00/0000:00:0e.0/0000:01:00.0/fw-host0

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



