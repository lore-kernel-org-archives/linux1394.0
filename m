From: Bill Fink <billfink@mindspring.com>
Subject: Re: sbp2: initial bus scan gone
Message-Id: <20030428195755.22eadd7c.billfink@mindspring.com>
In-Reply-To: <200304282130.h3SLUbRo002039@hirsch.in-berlin.de>
References: <20030428160207.7baef7cc.billfink@mindspring.com>
	<200304282130.h3SLUbRo002039@hirsch.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 28 16:59:04 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

On Mon, 28 Apr 2003, Stefan Richter wrote:

> On 28 Apr, Bill Fink wrote:
> >> >> To get around that, the new logic doesn't autoscan on sbp2 load, so you
> >> >> need to use the infamous rescan-scsi-bus.sh scipt.
> >> Or /etc/hotplug/ieee1394.agent running that script or echo'ing
> >> into /proc itself.
> > 
> > Which also doesn't help with _direct_ booting from FireWire disks.
> 
> Currently you can have the root filesystem on a FireWire disk if
> you set up an appropriate initrd. The fact that the SCSI layer
> now needs a bit more help by userland tools to recognize SBP-2
> disks adds to the complexity of this initrd but does not remove
> the possibility.
> 
> (Moving not only the root but also the kernel to a FireWire disk
> is another matter, involving BIOSes and bootloaders.)

The latter is what I was addressing, and why I said _direct_ booting
from FireWire disks, i.e. without the use of an initrd on a separate
device.

> >> couldn't that be accomplished easier in kernel 2.[56]
> >> instead of kernel 2.4?
> > 
> > I don't plan on running a development kernel on any of my production
> > systems,
> 
> Take kernel 2.4.18, and you get an unreliable sbp2 driver which
> has serious difficulties to log into devices. Take kernel 2.4.19
> and you have a fairly good sbp2 driver but a nodemgr that
> stumbles over null pointers now and then.* Take kernel 2.4.20 and
> you have the same nodemgr but a sbp2 driver that sometimes
> mangles SCSI commands.** In fact, take any IEEE 1394 capable
> Linux kernel and you get one that is considered experimental.***

I realize that the Linux IEEE1394 code is still considered experimental,
but for my normal usage (I always rmmod sbp2 before ohci1394), it seems
to be fairly stable.  I do get an occasional kernel oops when I turn my
Sony video converter on and off a lot, but for the most part it works
pretty well.  Considering that I occasionally get kernel oops from other
non-experimental parts of the kernel such as the video driver, I don't
know that the ieee1394 code is much worse.

> Apart from kernel instabilities, why would you put the root
> filesystem on a drive where the data cable cannot (easily) be
> mechanically protected against being pulled out, unlike parallel
> SCSI cables? Or do you plan to use a 1394 bus internal in a
> server case? If so, a direct IDE connection would be cheaper and
> more performant. :) --- Nonetheless, the ability to put root on a
> FireWire disk in an easy way is indeed a desirable feature.

My primary desire is to have a backup bootable disk in case of a
corrupted primary internal disk (I currently use a SCSI disk for
this purpose on my home system but would prefer FireWire), and also
to have an easily transportable bootable disk such as a pocket
Firewire disk, to ease new installations and upgrades (most of the
newer systems we're getting don't have SCSI cards any more).  Being
able to _directly_ boot root on a FireWire disk would be a major
plus in my environment (recent Apple G4 systems for the most part).

> *) fixed recently
> **) fixed some time ago when I didn't watch
> ***) Time again to discuss this?

On your last point, regarding the experimental nature of the Linux
IEEE1394 code, what is the proper test of stability?  At least as
stable as Windows (hardly use it myself so can't comment)?  Works
well for 90, 95, 98 % or whatever level of users?  Never causes a
kernel oops (which is probably unattainable)?  I assume the major
developers know best, but it would be nice to see the experimental
tag removed sometime soon.  Maybe another adjective would be better
but I can't come up with a great one at the moment.  Experimental
to me has the connotation of alpha level code, whereas the Linux
IEEE1394 code I would consider at least an advanced beta.

						-Bill



