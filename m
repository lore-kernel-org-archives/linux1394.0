MIME-Version: 1.0
Message-ID: <16477.34063.925279.380539@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: oops in hpsbpkt_thread
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 04:18:21 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

I am getting oopses in hpsbpkt_thread when accessing a hard disk via
firewire.  The oops will usually happen within about 10 minutes if I
rsync some large directory trees to the hard disk.  The oops occurs at
line 1036 of drivers/ieee1394/ieee1394_core.c, which is the call to
complete_routine.  In the cases I have investigated, complete_routine
was 0x32, i.e. not NULL but not a valid pointer either.

This is on a dual-processor 2GHz G5 powermac, running a 2.6.5-rc1
ppc64 kernel built from Linus' BK tree.  The disk is a 40GB IBM
Travelstar inside a firewire enclosure.  The messages I get when I
attach the disk are below.

I don't get the oops with a 2.6.4-rc1 kernel.  I looked at the diffs
between that kernel and the current kernel but I can't see anything
obviously wrong.  Given how long it takes to show up, I suspect that
the problem is either a subtle race or a missing barrier somewhere.

Has anybody else seen this?

Paul.

ohci1394: $Rev: 1087 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[f5000000-f50007ff]  Max Packet=[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000393fffe01c928]
ieee1394: got invalid ack 252 from node 65535 (tcode 0)
ieee1394: Node 0-00:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: got invalid ack 252 from node 65535 (tcode 0)
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d200000147dc]
ieee1394: got invalid ack 252 from node 65535 (tcode 0)
sbp2: $Rev: 1082 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: IC25N040  Model: ATCS05-0          Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 78140160 512-byte hdwr sectors (40008 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: [mac] sda1 sda2
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0



