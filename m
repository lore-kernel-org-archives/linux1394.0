Message-ID: <4C52AE11.40407@s5r6.in-berlin.de>
Date: Fri, 30 Jul 2010 12:48:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire ABI changes and feature additions for 2.6.36
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

it appears the 2.6.35 kernel release is imminent, and thus the time for
the post 2.6.35/ pre 2.6.36-rc1 pull request approaches.  I updated
linux1394.git master and testing branch yesterday with some very recent
patches:

http://git.kernel.org/?p=3Dlinux/kernel/git/ieee1394/linux1394-2.6.git;a=3D=
shortlog;h=3Drefs/heads/testing

I would like to include all of this into said upcoming pull request.

Some of the changes present a departure from Juju as a minimalistic
implementation towards a more fully featured set of kernel drivers,
notably the support of some more obscure CSR architecture registers and
Serial Bus dependent registers, the implementation of PHY packet
transmission and reception by (userspace) drivers, and multichannel
isochronous reception by (userspace) drivers.  Hence,

$ git diff --stat=3D72 mainline...testing drivers/firewire/
include/linux/firewire* | tail -1
 13 files changed, 1741 insertions(+), 508 deletions(-)

Plus small bits of noise in drivers/ieee1394.
Plus this from the nosy merge:
 12 files changed, 2508 insertions(+), 0 deletions(-)

Other improvements and fixes include:  MSI support on Agere FW643 and
perhaps some VIA PCIe controllers, fix-up of the userspace ABI to
inbound transactions so that requester node identity and extended tcode
are included (among else this is required to use >1 devices with FFADO),
improved ABI to address range allocation.

BTW, the previous merge-window pull requests had
post 2.6.34: 11 files changed,  258 insertions(+), 106 deletions(-)
post 2.6.33: 10 files changed,  493 insertions(+), 552 deletions(-)
post 2.6.32:  9 files changed,  159 insertions(+), 147 deletions(-)
post 2.6.31:  8 files changed,   34 insertions(+),  36 deletions(-)
post 2.6.30: 17 files changed, 2428 insertions(+), 684 deletions(-) =B9
post 2.6.29: 22 files changed, 1684 insertions(+), 925 deletions(-) =B2
plus occasional small pull requests outside of merge windows.

=B9) addition of firewire-net
=B2) addition of iso resource management facility and userspace ABI

Anyway.  Since feature additions and ABI changes are not done very often
to the kernel's IEEE 1394/ FireWire subsystem but have implications in
the long term, I would appreciate if you would have a look at above
shortlog URL, at individual commits, or at the latest proposed version
of the userspace ABI

http://git.kernel.org/?p=3Dlinux/kernel/git/ieee1394/linux1394-2.6.git;a=3D=
blob_plain;f=3Dinclude/linux/firewire-cdev.h;h=3Dbc5c26fc1c64bdd008d6107fa8=
6fcbc9a8289e95

and raise any concerns that you might have with them, soon.  Thanks,
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D=3D =3D=3D=3D=3D-
http://arcgraph.de/sr/



