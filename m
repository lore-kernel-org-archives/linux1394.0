From: Erik Andersen <andersen@codepoet.org>
Subject: cold plugged drives and sbp2 login timeouts
Message-ID: <20031016053359.GA989@codepoet.org>
Reply-To: andersen@codepoet.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 15 22:35:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have a 4 bay 1394 raid box from granitedigital on
semi-permanent loan to me from a customer.  I am using the latest
and greatest from the subversion 2.4 branch with my
scsi_add_remove_single patch applied, and with the
SBP2_USE_SCSI_ADDREM_HACK option in sbp2.c enabled.  This makes
hot plugging drives work quite nicely.  But I seem to be having a
bit of a problem with devices that are cold plugged.

When I boot up with the raid box powered on, and then modprobe
ohci1394, the sbp2 layer times out and fails to login to the
drives, which as you might imagine prevents them from doing
anything useful and makes my customer unhappy.

This is what I see in the log after booting with the 1394
box powered on.

raw1394: /dev/raw1394 device initialized
ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 00:09.0
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e8004000-e80047ff]  Max Packet=[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00015600000006bd]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0004da00e0014991]
sbp2: $Rev$ Ben Collins <bcollins@debian.org>
ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0004da00e0014aa2]
ieee1394: Node added: ID:BUS[0-03:1023]  GUID[0004da00e0014c68]
ieee1394: Node added: ID:BUS[0-04:1023]  GUID[0004da00e0014aa5]
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
blk: queue c03c9e00, I/O limit 4095Mb (mask 0xffffffff)
blk: queue c03c9f38, I/O limit 4095Mb (mask 0xffffffff)
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: Node changed: 0-04:1023 -> 0-00:1023
ieee1394: Node changed: 0-03:1023 -> 0-01:1023
ieee1394: Node changed: 0-01:1023 -> 0-03:1023
ieee1394: Node changed: 0-00:1023 -> 0-04:1023

If I then power-down the raid box and power it back on again
(triggering the hotplug mechanism in the sbp2 driver), the drives
are all detected and show up as expected.

ieee1394: Node changed: 0-04:1023 -> 0-00:1023
ieee1394: Node removed: ID:BUS[0-03:1023]  GUID[0004da00e0014991]
ieee1394: Node removed: ID:BUS[0-02:1023]  GUID[0004da00e0014aa2]
ieee1394: Node removed: ID:BUS[0-01:1023]  GUID[0004da00e0014c68]
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0004da00e0014aa5]
ieee1394: Node 0-00:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node 0-01:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node 0-02:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node 0-03:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node changed: 0-00:1023 -> 0-04:1023
ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
ieee1394: ConfigROM quadlet transaction error for node 0-02:1023
ieee1394: ConfigROM quadlet transaction error for node 0-03:1023
ieee1394: ConfigROM quadlet transaction error for node 0-04:1023
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: Maxtor 4  Model: W080H6            Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
Attached scsi disk sda at scsi2, channel 0, id 0, lun 0
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
 sda1
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0004da00e0014aa5]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-01:1023: Max speed [S400] - Max payload [2048]
  Vendor: IBM-DTTA  Model: -351010           Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
Attached scsi disk sdb at scsi2, channel 0, id 1, lun 0
SCSI device sdb: 19807200 512-byte hdwr sectors (10141 MB)
 sdb1 sdb2 sdb4
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0004da00e0014c68]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-02:1023: Max speed [S400] - Max payload [2048]
  Vendor: IC35L040  Model: AVER07-0          Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
Attached scsi disk sdc at scsi2, channel 0, id 2, lun 0
SCSI device sdc: 19531250 512-byte hdwr sectors (10000 MB)
 sdc1 sdc2 sdc4
ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0004da00e0014aa2]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-03:1023: Max speed [S400] - Max payload [2048]
  Vendor: QUANTUM   Model: FIREBALLlct08 04  Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
Attached scsi disk sdd at scsi2, channel 0, id 3, lun 0
SCSI device sdd: 8421840 512-byte hdwr sectors (4312 MB)
 unknown partition table
ieee1394: Node added: ID:BUS[0-03:1023]  GUID[0004da00e0014991]

Any ideas on how I should proceed to try and track down why
things are not working in the cold plugging code path?  Is
this something anyone has seen before?

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



