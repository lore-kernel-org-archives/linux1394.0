Message-Id: <1142598225.25906.256865850@webmail.messagingengine.com>
From: "Leon Woestenberg" <leonw@mailcan.com>
MIME-Version: 1.0
Subject: hotplug support for SCSI disks
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 17 04:24:06 2006
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,


we are working on 2.6.15 hotplug support for SCSI disks (but outside
IEEE1394 context) for a Marvell SATA controller (which is implemented as
a SCSI host device driver under Linux). However, as none of the standard
SCSI host drivers seem to support calls to scsi_add_device() and
scsi_remove_device() I am asking for advice on the IEEE1394 list, as you
guys happen to be hotplugging all over the place.

What we see happen, is that our first device unplug (of /dev/sda) is
handled correctly. Then, a replug of the same drive is handled OK as
well, BUT the device gets a new device name in /dev/, for example
/dev/sde instead of /dev/sda. Subsequent unplugs and replugs of that
drive are no longer handled correctly.

We are using the udev userspace daemon.

Does anyone have a clue where we should be seeking in the kernel sources
for this behaviour?

Thanks,

Leon Woestenberg.





