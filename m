From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200501190528.j0J5SB4D017264@auster.physics.adelaide.edu.au>
Subject: Re: More PL3507-based enclosure errors under ieee1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 18 21:28:12 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

Hi All

On 12 Jan I reported on some errors I was getting from a Prolific PL3507 based
firewire HDD.  At the time I reported on the results of trying Dave's latest
patches.

At the end of last week, a one-line patch was posted which assisted in
eliminating some erroneous "unsolicited response packet" messages.  Since I
was also seeing these messages I thought I'd try that patch both with and
without Dave's patch.  The short answer is that the problem was not fixed
with this new patch.

Messages coming when device is plugged in (and then pulled out) with just
the "unsolicited response packet" fix:
  ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[9]  MMIO=[db005000-db0057ff]  Max Packet=[2048]
  ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0040260102010be0]
  sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
  ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occurred): 0800FFC0
  ieee1394: got invalid ack 11 from node 65473 (tcode 4)
  ieee1394: got invalid ack 11 from node 65473 (tcode 4)
  ieee1394: got invalid ack 11 from node 65473 (tcode 4)
  ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
  ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
  ieee1394: got invalid ack 11 from node 65472 (tcode 4)
  ieee1394: got invalid ack 11 from node 65472 (tcode 4)
  ieee1394: got invalid ack 11 from node 65472 (tcode 4)
  ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
  ieee1394: Node changed: 0-00:1023 -> 0-01:1023
  ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e00071002]
  ieee1394: Node changed: 0-01:1023 -> 0-00:1023
  ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0050770e00071002]

Messages when device is plugged in with Dave's patchs and the "unsolicited
response packet" patch:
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
  ieee1394: ConfigROM quadlet transaction success for node 0-00:1023
  ieee1394: nodemgr_create_node
  ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0040260102010be0]
  sbp2: $Rev: 1074dc $ Ben Collins <bcollins@debian.org>
  ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
  Loop: 2-----------------------------------------
  ieee1394: Initial bus reset...(0)
  ieee1394: Long bus reset...(0)
  ieee1394: Skip reset...(0)
  Loop: 3-----------------------------------------
  ieee1394: No bus reset...(0)
  ieee1394: got invalid ack 11 from node 65472 (tcode 4)
  ieee1394: got invalid ack 11 from node 65472 (tcode 4)
  ieee1394: got invalid ack 11 from node 65472 (tcode 4)
  ieee1394: ConfigROM quadlet transaction failure for node 0-00:1023
  ieee1394: ConfigROM quadlet transaction success for node 0-01:1023
  ieee1394: nodemgr_update_node
  ieee1394: Node changed: 0-00:1023 -> 0-01:1023
  Loop: 4-----------------------------------------
  ieee1394: Initial bus reset...(0)
  ieee1394: Long bus reset...(0)
  ieee1394: Skip reset...(0)
  Loop: 5-----------------------------------------
  ieee1394: No bus reset...(0)
  ieee1394: ConfigROM quadlet transaction success for node 0-00:1023
  ieee1394: skipping new node
  ieee1394: ConfigROM quadlet transaction success for node 0-01:1023
  ieee1394: nodemgr_update_node
  ieee1394: ConfigROM quadlet transaction success for node 0-00:1023
  ieee1394: nodemgr_create_node
  scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
  ieee1394: sbp2: Logged into SBP-2 device
  ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  ieee1394: NodeMgr: hotplug policy returned -13
  ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e00071002]
  ieee1394: unsolicited response packet received - no tlabel match

The initial patch addressed the "unsolicited response packet" and we then
started seeing "ConfigROM" errors which Dave's patch addresses.  Using
Dave's patch with the ""unsolicited response packet" patch addressed the
ConfigROM errors, but I notice that we get the "unsolicited response packet"
message back again.

Regards
  jonahan



