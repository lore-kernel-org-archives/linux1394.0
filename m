Subject: Re: 1394 ipod: transmit packet size 8 is too big
From: Tarmigan Casebolt <casebolt@stanford.edu>
In-Reply-To: <200403021952.i22JqWoV032392@einhorn.in-berlin.de>
References: <200403021952.i22JqWoV032392@einhorn.in-berlin.de>
Message-Id: <1078432157.2221.23.camel@tarm.stanford.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  4 12:46:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2004-03-02 at 11:55, Stefan Richter wrote:
> Would you please restore the original ohci1394.c and then test
> the new patch attached here?

OK I've done that.  Now the sbp2 module does not automatically load when
I plug in the Ipod.  Even after I insert the module, the ipod is seen by
ieee1394, but sbp2 never does anything with it.

Here's part of dmesg after plugging in, unplugging, inserting sbp2 and
plugging in again:

> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]  MMIO=[fafff800-faffffff]  Max Packet=[2]
> ip_tables: (C) 2000-2002 Netfilter core team
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[001106000000dbb9]
[snip from init stuff]
> ieee1394: Node added: ID:BUS[0-01:1023]  GUID[000a27000252574e]
> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[000a27000252574e]
> sbp2: $Rev: 1144 $ Ben Collins <bcollins@debian.org>
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[000a27000252574e]
> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[000a27000252574e]
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[000a27000252574e]
> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023


With your first patch, it would only work the first time I plugged in
the Ipod.  After `modprobe -r sbp2` and unplugging and plugging in
again, I would get this from dmesg (again this is with your first
patch):
> sbp2: $Rev: 1144 $ Ben Collins <bcollins@debian.org>
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[000a27000252574e]
> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> scsi5 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> sbp2: probe of 000a27000252574e-0 failed with error -16

Also, is it possible to build a new module for the kernel without
rebuilding the whole kernel?  Would I just remove the ohci1394.[k]o
files?  Would I then be able to remove the old module and insert the new
one?  Would this do weird things to initrd and System.map?

Thanks,
Tarm




