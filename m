From: Ben Collins <bcollins@debian.org>
Subject: S800 SBP-2...
Message-ID: <20030424192542.GB808@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 12:41:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ohci1394_1: OHCI-1394 1.1 (PCI): IRQ=[6746240]  MMIO=[1ff04000000-1ff040007ff]  Max Packet=[4096]
ieee1394: Host added: Node[00:1023]  GUID[0003bafffe09662e]  [Linux OHCI-1394]
ieee1394: Device added: Node[00:1023]  GUID[0050c501500b3181]  [ADS Technologies, Inc.  ]
ieee1394: Device added: Node[02:1023]  GUID[00d04b341107b655]  [LaCie Group SA]
ieee1394: sbp2: Query logins to SBP-2 device successful
ieee1394: sbp2: Maximum concurrent logins supported: 4
ieee1394: sbp2: Number of active logins: 0
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
ieee1394: sbp2: Query logins to SBP-2 device successful
ieee1394: sbp2: Maximum concurrent logins supported: 2
ieee1394: sbp2: Number of active logins: 0
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[02:1023]: Max speed [S800] - Max payload [4096]
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
  Vendor: SONY      Model: DVD RW DRU-500A   Rev: 2.0e
  Type:   CD-ROM                             ANSI SCSI revision: 02
  Vendor: WDC WD20  Model: 00BB-00DAA1       Rev:
  Type:   Direct-Access                      ANSI SCSI revision: 06
Attached scsi CD-ROM sr0 at scsi1, channel 0, id 0, lun 0
Attached scsi disk sda at scsi1, channel 0, id 1, lun 0
sr0: scsi3-mmc drive: 32x/32x writer cd/rw xa/form2 cdda tray
SCSI device sda: 390721968 512-byte hdwr sectors (200050 MB)
 /dev/scsi/host1/bus0/target1/lun0: unknown partition table


That's with TI's new S800 PCI card and LaCie's new S800 200gb drive,
which is also capable of USB 2.0). I have to give them special thanks
for sending me the equipment to test this and to continue working on
1394b support.

I used 2.4.21-rc1 + SVN-repo-r904 on an ultrasparc. Oh, and bonnie says
I am getting about 30megabytes/second throughput to/from the drive (it's
only a 7200rpm drive internally).

This DOES NOT mean that we support 1394b quite yet :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



