Message-Id: <200304282130.h3SLUbRo002039@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2: initial bus scan gone
In-Reply-To: <20030428160207.7baef7cc.billfink@mindspring.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 28 14:31:25 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 28 Apr, Bill Fink wrote:
>> >> To get around that, the new logic doesn't autoscan on sbp2 load, so you
>> >> need to use the infamous rescan-scsi-bus.sh scipt.
>> Or /etc/hotplug/ieee1394.agent running that script or echo'ing
>> into /proc itself.
> 
> Which also doesn't help with _direct_ booting from FireWire disks.

Currently you can have the root filesystem on a FireWire disk if
you set up an appropriate initrd. The fact that the SCSI layer
now needs a bit more help by userland tools to recognize SBP-2
disks adds to the complexity of this initrd but does not remove
the possibility.

(Moving not only the root but also the kernel to a FireWire disk
is another matter, involving BIOSes and bootloaders.)

>> couldn't that be accomplished easier in kernel 2.[56]
>> instead of kernel 2.4?
> 
> I don't plan on running a development kernel on any of my production
> systems,

Take kernel 2.4.18, and you get an unreliable sbp2 driver which
has serious difficulties to log into devices. Take kernel 2.4.19
and you have a fairly good sbp2 driver but a nodemgr that
stumbles over null pointers now and then.* Take kernel 2.4.20 and
you have the same nodemgr but a sbp2 driver that sometimes
mangles SCSI commands.** In fact, take any IEEE 1394 capable
Linux kernel and you get one that is considered experimental.***

Apart from kernel instabilities, why would you put the root
filesystem on a drive where the data cable cannot (easily) be
mechanically protected against being pulled out, unlike parallel
SCSI cables? Or do you plan to use a 1394 bus internal in a
server case? If so, a direct IDE connection would be cheaper and
more performant. :) --- Nonetheless, the ability to put root on a
FireWire disk in an easy way is indeed a desirable feature.

*) fixed recently
**) fixed some time ago when I didn't watch
***) Time again to discuss this?
-- 
Stefan Richter
-=====-=--== -=-- ===--
http://arcgraph.de/sr/




