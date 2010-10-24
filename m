Message-ID: <4CC4312B.3040306@s5r6.in-berlin.de>
Date: Sun, 24 Oct 2010 15:14:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Changes to the FireWire kernel drivers in Linux 2.6.36
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux kernel 2.6.36 has been released a few days ago.  This release brings
several fixes and some new features for the newer firewire driver stack.  S=
ome
of these fixes, as far as they affect libraw1394 based software, will requi=
re
a libraw1394 update too (expected soon).  Furthermore, there is a new
(actually old) special-purpose stand-alone driver in this release:  Nosy, a
packet sniffer for PCILynx cards.

firewire-core, interface to userspace drivers
  - Fix transaction responses if multiple cards are present.
  - Fix lock transaction responses.
  - Add new incoming request event type which carries information about
    source node and extended transaction code.  This addresses deficiencies
    of the prior ABI for address range mapping and FCP which made it
    impossible to write target-like drivers in userspace.  It also prevented
    FFADO to work with two or more audio devices together on the bus.  In
    order to use this ABI fix with libraw1394 based clients like e.g. FFADO,
    libraw1394 v2.0.6 will be required.  (Due to be released soon.)
  - FW_CDEV_VERSION, defined in <linux/firewire-cdev.h>, is no longer being
    updated.  Old libraw1394 code misused this constant.  If your code needs
    to handle different firewire-cdev.h file versions, have a look at
    current libraw1394 code how it can be done.  Basically, check for
    particular defined ioctls and event types.
  - Fix fw_cdev_event_bus_reset:  Implement bm_node_id.  Fix missing event
    on the local node's /dev/fw* after descriptor addition or removal.
  - New feature:  Support multichannel isochronous reception.  A correspond=
ing
    update to libraw1394 has not been implemented yet.
  - New feature:  PHY packet transmission and reception.  Among else this
    allows to implement VersaPHY controllers or VersaPHY devices in userspa=
ce.
  - The address range allocation ioctl now allows to allocate a CSR anywhere
    in a region larger than the CSR.
  - Add more safeguards against bogus ioctl data and against multithread
    client race conditions.
  - Several updates to the inline documentation in <linux/firewire-cdev.h>.

firewire-core, bus management
  - Support the following CSRs on the local node:  STATE_CLEAR/STATE_SET
    (cmstr and abdicate bits), NODE_IDS, RESET_START (as dummy), SPLIT_TIME=
OUT
    (useful to FFADO with BeBoB devices with lots of channels), CYCLE_TIME
    write support, BUS_TIME, BUSY_TIMEOUT, PRIORITY_BUDGET, MAINT_UTILITY.
  - More careful bus manager routines WRT temporary transaction failures,
    Cycle Master activation
  - Bus resets that were issued by userspace clients via bus reset ioctl or
    indirectly by descriptor addition or removal (also firewire-net inserti=
on
    and removal) are now better integrated into bus management:  The gap co=
unt
    is kept stable, and the period between such bus resets is forced to be
    2 seconds or more.  This period is necessary for isochronous resource
    reallocation, SBP-2 reconnect, and similar procedures.

firewire-ohci
  - Enable message-signaled interrupts (MSI) on native PCIe controllers.  T=
his
    includes Agere FW643 (tested) and VIA VT6315 (untested yet AFAIK) but n=
ot
    JMicron JMB38x on which we continue to use classic pin-based interrupts
    due to hardware bugs.
  - Enable workaround for nonmonotonic Cycle Timer on Ricoh controllers.
    Cycle Timer is used by libdc1394 and by FFADO for reception timestamps.
  - Fix slow-down and data corruption on some TI TSB82AA2 based cards which
    was a regression since kernel 2.6.35.  Also soon to be fixed in kernel
    2.6.35.8.

firewire-sbp2
  - Fix stalls with "Unsolicited response" with some firmwares of 4-bay RAID
    enclosures.
  - Fix a memory leak in error cases.

nosy
  - "New" driver:  Nosy is a traffic sniffer driver for Texas Instruments
    PCILynx/ PCILynx-2 based cards.  The use cases for nosy are analysis of
    nonstandard protocols and as an aid in development of drivers,
    applications, or firmwares.
    Nosy was written by Kristian H=F8gsberg many years ago and maintained b=
y him
    in a stand-alone source repository.  Now the driver is available in the
    mainline kernel sources.  Its userspace frontend, called nosy-dump, is
    also maintained and distributed with the kernel sources under
    tools/firewire/.
    PCILynx/ PCILynx-2 is a FireWire controller which is not OHCI-1394
    compliant.  This controller is found for example on IOI IOI-1394TT (PCI
    card), Unibrain Fireboard 400 PCI Lynx-2 (PCI card), Newer Technology
    FireWire 2 Go (CardBus card), and Apple Power Mac G3 blue & white (onbo=
ard
    controller).

Still reading?  You can expect the firewire driver changelogs of the next
kernels to be shorter than this one...
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D-=3D- =3D=3D---
http://arcgraph.de/sr/



