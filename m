Message-Id: <200306140915.h5E9FMnX006873@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Running Linux from a 1394 drive
In-Reply-To: <NDBBLGIKBJENLAMOLFHGIEKJCHAB.mknecht@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 02:16:12 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net

On 13 Jun, Mark Knecht wrote:
> Hi,
>    I'm interested in setting up a box where I will boot from an EIDE
> partition, but then all other partitions will be on a 1394 drive. I will
> then dismount /boot and spin down the EIDE drive.

There is no filesystem mounted when the bootloader fetches the
kernel image, IOW you don't need to umount /boot after that.

>    Has anyone done this recently. Will it work?

Some people have done this with modular 1394 drivers and initrd.

The initrd (initial RAM disk) has to
- load the 1394 drivers
- wait for the SBP-2 drive to become ready (if necessary)
- mount the new root FS from the SBP-2 drive
- swap the root between the initrd FS and the FS from the
  SBP-2 drive

> I presume that with /boot
> and grub on EIDE, and 1394 support built into the kernel, I should be able
> to do this?

There were reports that it is possible to link the sbp2 driver
statically into the kernel. But this was absolutely unsupported
and not meant to work at all for some time.

I'm not up-to-date if this is still true since the changes of
sbp2 driver initialization and interaction with SCSI that went
into the linux1394.org sources at the end of April. AFAIU those
changes make it a strict requirement that you construct an initrd
that, among other steps, runs rescan-scsi-bus.sh.

Maybe you can make it work without an initrd if you apply Erik
Andersen's linux2.4-scsi-hotplug patch. It duplicates the
registration of SCSI devices from the /proc/scsi interface to a
direct interface between sbp2 and the SCSI base driver. The patch
can be found in the feature tracker at the sourceforge site of
linux1394.
-- 
Stefan Richter
-=====-=--== -==- -===-
http://arcgraph.de/sr/




