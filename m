Subject: 1394 ipod: transmit packet size 8 is too big
From: Tarmigan Casebolt <casebolt@stanford.edu>
Message-Id: <1078107845.3951.31.camel@tarm.stanford.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 18:39:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I get the following error when I plug in my ipod:
> ohci1394: fw-host0: Transmit packet size 8 is too big

I was wondering if you had any ideas on how to fix it.

More information:

Ipod hfs+ formatted
Kernel: 2.6.4-rc1 (people.redhat.com/arjanv Kernel 2.6.3-2.1.222smp)
module-init-tools version 0.9.12

relevant lsmod:
hfsplus                54404  0
sbp2                   23048  0
ohci1394               33688  0
ieee1394              297652  2 sbp2,ohci1394

Chipset: Via VT6306

More relevant dmesg (after plugging in three times):
> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]
MMIO=[fafff800-faffffff]  Max Packet=[2]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[001106000000dbb9]
> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a27000252574e]
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> sbp2: $Rev: 1144 $ Ben Collins <bcollins@debian.org>
> scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ohci1394: fw-host0: Transmit packet size 8 is too big
> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> sbp2: probe of 000a27000252574e-0 failed with error -16
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[000a27000252574e]
> ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[000a27000252574e]
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> scsi3 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ohci1394: fw-host0: Transmit packet size 8 is too big
> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> sbp2: probe of 000a27000252574e-0 failed with error -16
> Attached scsi generic sg0 at scsi0, channel 0, id 1, lun 0,  type 0
> Attached scsi generic sg1 at scsi1, channel 0, id 6, lun 0,  type 1
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[000a27000252574e]
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[000a27000252574e]
> ieee1394: The root node is not cycle master capable; selecting a new
> root node and resetting...
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> scsi4 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ohci1394: fw-host0: Transmit packet size 8 is too big
> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> sbp2: probe of 000a27000252574e-0 failed with error -16

Let me know what other information you need, or how I might be able to
fix it.  Googling hasn't given me anything useful.

Thanks,
Tarm





