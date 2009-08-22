Message-ID: <4A8FE564.5020001@s5r6.in-berlin.de>
Date: Sat, 22 Aug 2009 14:32:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: ieee1394 changes in Linux 2.6.31
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

with the 7th release candidate out, Linux kernel 2.6.31 is rapidly 
nearing its completion.  Time for the ieee1394 and firewire drivers 
changelog which I used to post at linux1394-user.  I'm Cc'ing 
linux1394-devel on it as well now since it can't hurt to do so.

So, here are the most visible changes:

firewire-core, firewire-ohci, firewire-sbp2:

   - No longer marked as "experimental" in the kernel configuration menu.
     Distributors are encouraged to build and install both driver stacks.
     Blacklist either the old stack (at least ohci1394, video1394,
     dv1394) or if there are reasons to do so, the new stack (at least
     firewire-ohci) in modprobe.d or modprobe.conf so that only one of
     the stacks is autoloaded.

     Note, the new stack does not yet support studio audio devices, nor
     FireDTV DVB interfaces.  People are working on that but it may still
     take a while.

     As always, http://ieee1394.wiki.kernel.org/index.php/Juju_Migration
     carries further information on what to look at when switching to the
     new drivers.

   - Driver source files and header files have been reorganized.  This
     only affects kernel driver developers.

firewire-core:

   - Added the sysfs attribute "units" to node representations.  Its path
     is /sys/bus/firewire/devices/fw[0-9]+/units and it contains
     tuples of specifier-ID:software-version of all units found on a
     node.

     This is used in new udev rules, released in udev v144, which
     selectively grant non-root users access to FireWire character device
     files of AV/C devices (camcorders, set top boxes, audio devices and
     more) and IIDC cameras (alias DCAM, industrial cameras and webcams)
     while other device types remain inaccessible to unprivileged users
     by default.

   - Be even more careful with Broadcast_Channel CSR accesses to avoid
     clashes with buggy firmwares.

   - Fixed rarely occurring bugs related to shutdown of isochronous DMA
     contexts and to DMA-mapping on platforms with non-cachecoherent DMA.

firewire-net:

   - Added as new driver for IPv4 over 1394 for the new firewire stack,
     replacement of et1394 in the old stack.  Both eth1394 and
     firewire-net are still considered experimental due to some
     remaining, though different, bugs in them.

firewire-sbp2, sbp2:

   - Added support for disks bigger than 2 TB.  The necessary fix in our
     two SBP-2 initiator drivers has also been released in kernel
     2.6.30.5 and 2.6.27.30.

     Note, volume sizes bigger than 2 TB also require specific support
     in the SBP-2 target chipset of FireWire disk or RAID enclosures.
     This is true for any operating system as initiator, not just Linux.
     As far as I have seen in product briefs, this is only implemented in
     OXUF936 based enclosures at the moment.  Check with your enclosure
     vendor if in doubt.

Enjoy,
-- 
Stefan Richter
-=====-==--= =--- =-==-
http://arcgraph.de/sr/



