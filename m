From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200501112305.j0BN5Jhc029162@auster.physics.adelaide.edu.au>
Subject: More PL3507-based enclosure errors under ieee1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 11 15:06:16 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

Hi all

I have an external disk enclosure apparently using the Prolific PL3507 chip.
While it works fine under USB, the firewire interface is not usable under
Linux at the present moment.  Kernel is 2.4.26+lowlatency.

I have tried the device out with Dave's latest patch but that did not solve
my problem.  Without the patch, the following messages are logged when the
device is plugged in:

  ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[9]  MMIO=[db005000-db0057ff]  Max Packet=[2048]
  ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0040260102010be0]
  ieee1394: NodeMgr: hotplug policy returned -13
  ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0050770e00071002]
  ieee1394: unsolicited response packet received - no tlabel match
  ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
  ieee1394: Node changed: 0-01:1023 -> 0-00:1023
  ieee1394: Node changed: 0-00:1023 -> 0-01:1023
  ieee1394: unsolicited response packet received - no tlabel match
  sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
  scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
  ieee1394: sbp2: Logged into SBP-2 device
  ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]

sbp2 appears to successfully log in, but the "unsolicited response packet
received" looks suspicious to me (given other recent posts to this list).  At
this point if I do a rescan-scsi-bus, I get:

  :
  scsi singledevice 1 0 0 0
  ieee1394: sbp2: aborting sbp2 command
  0x12 00 00 00 ff 00 
  ieee1394: sbp2: aborting sbp2 command
  0x12 00 00 00 ff 00 
  ieee1394: sbp2: reset requested
  ieee1394: sbp2: Generating sbp2 fetch agent reset
  ieee1394: sbp2: aborting sbp2 command
  0x12 00 00 00 ff 00 
  ieee1394: sbp2: reset requested
  ieee1394: sbp2: Generating sbp2 fetch agent reset
  ieee1394: sbp2: aborting sbp2 command
  0x12 00 00 00 ff 00 
  scsi: device set offline - not ready or command retry failed after bus reset: host 1 channel 0 id 0 lun 0
  scsi singledevice 1 0 1 0
  :

Using Dave's patch the result of rescan-scsi-bus is exactly the same but the
messages at plugin are slightly different.

  ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[9]  MMIO=[db005000-db0057ff]  Max Packet=[2048]
  ieee1394: nodemgr_host_thread() called.
  Loop: 0-----------------------------------------
  ieee1394: Initial bus reset...(0)
  ieee1394: Long bus reset...(0)
  ieee1394: Skip reset...(0)
  Loop: 1-----------------------------------------
  ieee1394: No bus reset...(0)
  ieee1394: ConfigROM quadlet transaction success for node 0-00:1023
  ieee1394: skipping new node
  ieee1394: ConfigROM quadlet transaction success for node 0-01:1023
  ieee1394: skipping new node
  ieee1394: ConfigROM quadlet transaction success for node 0-00:1023
  ieee1394: nodemgr_create_node
  ieee1394: NodeMgr: hotplug policy returned -13
  ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e00071002]
  ieee1394: ConfigROM quadlet transaction success for node 0-01:1023
  ieee1394: nodemgr_create_node
  ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0040260102010be0]
  ieee1394: unsolicited response packet received - no tlabel match
  sbp2: $Rev: 1074dc $ Ben Collins <bcollins@debian.org>
  ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
  scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
  ieee1394: sbp2: Logged into SBP-2 device
  ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]

Does this help anyone?  I'm more than happy to provide more info and test
patches if it would be of assistance in tracking this down.

For what it's worth, after attempting to use the device on the firewire
interface it appears that the device is locked up with respect to the USB
interface.  To get USB functioning following attempts to use it on the
firewire interface I have to power the device off for a length of time (5
minutes seems to do it).  Otherwise the USB interface appears completely
dead (the kernel doesn't even see the insert - it's as if nothing was
plugged in).  This may be a "feature" of the device though, but I mention it
in case it rings bells for anyone.

Regards
  jonathan



