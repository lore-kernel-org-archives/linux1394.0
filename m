Message-Id: <200403042153.i24LrXc1022872@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
In-Reply-To: <1078432157.2221.23.camel@tarm.stanford.edu>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  4 14:08:31 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: casebolt@stanford.edu
Cc: linux1394-devel@lists.sourceforge.net

On  4 Mar, Tarmigan Casebolt wrote:
> On Tue, 2004-03-02 at 11:55, Stefan Richter wrote:
>> Would you please restore the original ohci1394.c and then test
>> the new patch attached here?
> 
> OK I've done that.  Now the sbp2 module does not automatically load when
> I plug in the Ipod.  Even after I insert the module, the ipod is seen by
> ieee1394, but sbp2 never does anything with it.
> 
> Here's part of dmesg after plugging in, unplugging, inserting sbp2 and
> plugging in again:
> 
>> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
>> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]  MMIO=[fafff800-faffffff]  Max Packet=[2]

Thanks for trying this. So it is not a matter of order of
register writes/reads, and we must indeed overwrite the
max_packet.

> With your first patch, it would only work the first time I plugged in
> the Ipod.  After `modprobe -r sbp2` and unplugging and plugging in
> again, I would get this from dmesg (again this is with your first
> patch):
>> sbp2: $Rev: 1144 $ Ben Collins <bcollins@debian.org>
>> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
>> ieee1394: Node resumed: ID:BUS[0-01:1023]  GUID[000a27000252574e]
>> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
>> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
>> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
>> scsi5 : SCSI emulation for IEEE-1394 SBP-2 Devices
>> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
>> sbp2: probe of 000a27000252574e-0 failed with error -16

I had (other) re-login errors too with most 1394 driver revisions
under kernel 2.6. I recommend to try the newest sources from the
linux1394.org repo. The "trunk" directory replaces
linux/drivers/ieee1394/.

I don't remember what your kernel was; maybe that should be
updated too. There are still being many less or more important
bugs fixed.

> Also, is it possible to build a new module for the kernel without
> rebuilding the whole kernel?  Would I just remove the ohci1394.[k]o
> files?  Would I then be able to remove the old module and insert the new
> one?  Would this do weird things to initrd and System.map?

It is easier now than with the kernel 2.4 build system. You can
simply change something in the sources or the config and, if the
changes only affect modules, just "make modules modules_install".
Then unload and reload the modules you changed. 

If you have an initrd with kernel modules (that were changed),
you should of course also "make install" or otherwise rebuild the
initrd before the next reboot.
-- 
Stefan Richter
-=====-=-=-- --== --=--
http://arcgraph.de/sr/




