Message-ID: <4A1572A5.7070806@s5r6.in-berlin.de>
Date: Thu, 21 May 2009 17:26:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: unwise IEEE 1394 udev rules from Ubuntu merged into mainline udev
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-hotplug@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

A word of warning to udev distributors:

If your distro uses the older "ieee1394" kernel drivers (I think all=20
distros except Fedora use the old ones, as opposed to the newer=20
alternative "firewire" a.k.a. "Juju" kernel drivers), then take care=20
whether you want to use the the current vanilla udev ruleset.

The ieee1394 related rules have been changed by the following commits:

"rules: more changes toward Ubuntu rules merge"
Sun, 21 Dec 2008, in udev 136
http://git.kernel.org/?p=3Dlinux/hotplug/udev.git;a=3Dcommitdiff;h=3D41e7f5=
5711db043370e1681bb5a97ebdeda5d6d3

This breaks video1394 and dv1394.  Fixed by:

"rules: fix ieee1394 rules"
Tue, 5 May 2009, in udev 142
http://git.kernel.org/?p=3Dlinux/hotplug/udev.git;a=3Dcommitdiff;h=3Dd67e32=
aeb2b64bba0db8840f5e679d3f76b3ffc5

But raw1394 was also disabled for non-root users, and it still is in=20
current udev:

"rules: do not put raw1394 in "video" group"
Mon, 22 Dec 2008, in udev 136
http://git.kernel.org/?p=3Dlinux/hotplug/udev.git;a=3Dcommitdiff;h=3Da8cf7c=
f2c7b4c41c14508a808b09a5fa9256a024

This change forces users
   - either to modify udev rules to revert this,
   - or to run video acquisition software and other A/V applications as
     root.

Nice.

Yes, there are security considerations regarding the older ieee1394=20
drivers.  But first of all, these security considerations have nothing=20
to do with access permission of /dev/raw1394.  Instead, they have to do=20
with how the ohci1394 enables physical DMA on OHCI-1394 host=20
controllers.  Physical DMA is one of the DMA modes offered by OHCI-1394=20
drivers and it is necessary for the sbp2 driver (FireWire storage) to=20
function.

By default, the ohci1394 driver switches physical DMA on without=20
filters.  Alternatively, it can be switched off by a module parameter=20
but then sbp2 won't work anymore.

When physical DMA is switched on, remote nodes can read and write any=20
memory to which the OHCI-1394 PCI device has access to.  On systems=20
without IOMMU, this is the first 4 GB of physical memory of course.=20
Basically, physical DMA lets the OHCI-1394 controller act as a bus=20
bridge between PCI and 1394; the 1394 port becomes somewhat of a plug=20
into PCI.

In the past, this nifty OHCI-1394 feature has been used in one or two=20
media-effective demos of how a FireWire iPod with modified firmware=20
(e.g. runing ucLinux) can be used to own an Apple Mac.  Nothing else=20
than these demos ever came out of this.  Apple have since fixed their=20
OHCI-1394 driver implementation to properly filter physical DMA.

We fixed this too eventually --- but not in ohci1394, only by providing=20
the new alternative firewire driver stack which has physical DMA filtering.

Now, people who are concerned about this (arguably mostly theoretical)=20
FireWire security issue could have
   - sat down to learn what the issue is about,
   - ported the fix from the new firewire drivers to the old 1394
     drivers,
   - or helped getting the new firewire drivers ready to fully replace
     the old drivers.

But wait, why actually fix the issue if you can instead provide a=20
workaround which (a) demonstrates that you don't actually know what you=20
are doing, (b) doesn't actually fix the problem, (c) entirely destroys=20
the ability to run FireWire enabled software --- desktop/ consumer=20
oriented software as well as professional software.

This workaround of making /dev/raw1394 accessible to root improves=20
security only in one respect:  The hole that is opened by ohci1394 can=20
now no longer be used by a client terminal which runs raw1394 (modulo=20
root on this terminal).=B9  Your Linux box is still vulnerable to any=20
other of such terminals, be it another Linux box with privileged or=20
unprivileged access to raw1394, or a Windows PC or Mac or iPod or=20
whatever with respective hacker toolset.

=B9) As mentioned in the changelog of the udev commit in question, based=20
on a comment which I made at the respective Ubuntu bug tracker item, the=20
terminal can also be the same PC if it has at least two FireWire=20
controllers which are the plugged together.

PS:
Perhaps I should finally copy the physical DMA filtering from the new=20
drivers to the old drivers --- but then I have endless other things to=20
do, things with actual practical importance.  Like getting the new=20
drivers fully featured.  However, I'm seeing an increase of trivial end=20
user support questions coming onto myself and all the Linux 1394=20
libraries & applications developers in the near future. --- One way or=20
another, we need to get back usable FireWire access defaults.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D-=3D -=3D=3D-=3D
http://arcgraph.de/sr/



