Message-ID: <4797543E.2020708@s5r6.in-berlin.de>
Date: Wed, 23 Jan 2008 15:50:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: graceful shutdown of a card while fw-sbp2 is in use (was Re:
	firewire_sbp2 not logging out on module reload)
References: <1201054840.3221.8.camel@home-desk>
	<1201056318.3221.17.camel@home-desk>
In-Reply-To: <1201056318.3221.17.camel@home-desk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sean Bruno <sean.bruno@dsl-only.net>
Cc: linux1394-devel@lists.sourceforge.net

Sean Bruno wrote:
> Ah, I see what's going on.  "rmmod firewire_sbp2" _IS_ sending a logout
> and behaving properly.
> 
> When I "rmmod firewire_ohci" I don't get a logout from firewire_sbp2.
> 
> But, this shouldn't happen(at least I thought).  firewire_sbp2 properly
> detects my sbp2 disk device as in use, but firewire_ohci doesn't see
> that it is in use and just unloads.  Ewwww.  
> 
> So, I connect my sbp2 target, and it is detected.  Then I "rmmod
> firewire_ohci" and I don't see a logout.  In this case I also get some
> weirdness where a bunch of carriage returns appear in my console.
> Weird.

I'm not sure about the console, but I can explain the rest.

In short, it's a feature.  ;-)

Unloading firewire-ohci is almost the same as ejecting a CardBus card or
ExpressCard.  It is first and foremost your responsibility to not unload
drivers when you need them.  Of course the kernel _does_ provide some
hand-holding to the administrator by means of module use counts:
  1. When a module provides a character device file or block device
file, the use count of the module goes up when userspace opens the file.
 (The use count goes down again when the file is closed.)
  2. When a module uses symbols (functions, variables) which are
exported by another module, then the other module's use count goes up
when the former module is loaded.  (Likewise, the use count goes down
when the former module is unloaded.)

AFAIU both measures plain and simply prevent that the kernel
dereferences invalid pointers.  There are other occasions when a danger
of invalid pointers due to unloaded modules exists.  On these occasions
the kernel explicitly raises the use count of modules as well.  For
example, the Linux SCSI core raises the use count of SCSI low-level
drivers (such as firewire-sbp2, or any Parallel SCSI host adapter
driver) when a device file is opened by userspace which belongs to a
peripheral device which is driven via that low-level driver (e.g. when
you mounted a partition on a FireWire disk).  That's SCSI core's way to
make sure that certain pointers into low-level driver functions and
variables are always valid when needed.

Now, the interfaces above and beneath the firewire-core driver are
designed to allow for low-level driver removal any time.  The validity
of any pointers is ensured not by module count but by other means.

So, a FireWire low-level driver (there is only firewire-ohci for now)
can go away anytime and thus disrupt the connection anytime --- just as
if you ejected the card or as if you ripped out the cable or switched
off the external device.  As things are implemented now, firewire-sbp2
can't anticipate any of this, hence it can't send a logout beforehand.

We should look into firewire-core's card deregistration procedure once
more though.  Perhaps we can improve it in a way so that firewire-sbp2
gets a chance to do some cleanup on affected devices before they go
away.  But in the end, the gains might not be worth the effort.


PS:
A while ago I added some tampering with the low-level driver's module
use count to the old sbp2 driver (and to raw1394 too).  As long as sbp2
is logged in into a target, it keeps the module use count of the card
driver up.  I did not add this to prevent dereferences of invalid
pointers --- that wasn't an issue in the old stack either.  I added this
only because "modprobe -r dv1394" or "modprobe -r video1394" would
magically unload ohci1394 too and thus disrupt sbp2's connection to any
target --- quite a surprise to an administrator.  That's because dv1394
and video1394 use symbols of ohci1394, hence their loading and unloading
has effects on the automatic use count of ohci1394.

In the new firewire stack however there will be no other module which
uses symbols of firewire-ohci, ever.  Hence there will never be such
unexpected side effects on firewire-ohci's use count as on ohci1394's
use count.

We could make an attempt though to extend SCSI core's API such that
firewire-sbp2 could raise firewire-ohci's use count whenever SCSI core
raises firewire-sbp2's use count.  I.e. when somebody mounts a
filesystem on a FireWire disk, he will not only be unable to unload
firewire-sbp2, he will also be unable to unload firewire-ohci.  However,
to get such a change might involve a considerable amount of discussion
and patience.
-- 
Stefan Richter
-=====-==--- ---= =-===
http://arcgraph.de/sr/



