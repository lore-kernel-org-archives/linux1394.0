Message-ID: <4C569BDC.5040004@s5r6.in-berlin.de>
Date: Mon, 02 Aug 2010 12:20:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Changes to the FireWire kernel drivers in Linux 2.6.35
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux kernel 2.6.35 has been released yesterday.  This release brings
minor fixes to the new firewire driver stack:

firewire-core
  - Fix inaccessibility of certain Sony camcorders, caused by bus reset
    loops because of conflicts between firewire-core's and the camcorder
    firmware's bus management.  Fixed by checking for IEEE 1394a
    compliance of the isochronous resource manager.  Also fixed in Linux
    2.6.34.1, 2.6.33.6, 2.6.32.16.
  - more robust allocation of transaction labels and time-out of
    transactions
  - lseek() is not useful with /dev/fw*;  it is now failed instead of
    seemingly succeeding

firewire-ohci
  - access PHY registers more safely
  - enable IEEE 1394a enhancements in the physical layer and link layer
    consistently (or disable consistently on IEEE 1394-1995 hardware)
  - enable Texas Instruments OHCI-Lynx enhancements if the onboard
    EEPROM did not

raw1394, video1394, dv1394
  - lseek() is not useful with /dev/raw1394, /dev/video1394/*,
    /dev/dv1394/*;  it is now failed instead of seemingly succeeding

The old ieee1394 driver stack =E2=80=94 i.e. ieee1394, ohci1394, pcilynx, s=
bp2,
eth1394, raw1394, video1394, dv1394 =E2=80=94 is now scheduled for removal =
in
Linux 2.6.37.

This warrants a look at the (most relevant of) known issues of the new
drivers firewire-core, -ohci, -net...:
  - FFADO still cannot access more than a single FireWire audio device
    on a bus when run on top of the new firewire drivers instead of the
    old stack.  A fix will be released in Linux 2.6.36-rc1.  An update
    to libraw1394 will be required too.=C2=B9
  - One particular DICE based device, Saffire Pro24, does not play back
    audio on top of firewire-core.  This is currently under
    investigation.  Alas this issue prevents me from confirming whether
    the pending multiple-devices-related fixes really fix device
    aggregation for FFADO, since one of the two FFADO supported devices
    in my possession happens to be a Saffire Pro24.
  - When I am done with some more Saffire Pro24 diagnosis, I am going
    to swap out a PCILynx card in my test PC by an ALi card again, to
    look further into a problem between the new firewire drivers and
    some ALi based cards.  (Though at some point I encountered also
    random problems of my ALi card with the old drivers too.  Perhaps
    my test card is defective.)
  - There is an out-of-the-mainline driver called liSight for the
    microphone in the Apple iSight FireWire webcam.=C2=B2  This driver works
    on top of the old ieee1394 core driver.  If I find the time, I will
    attempt to port it onto firewire-core.
  - One of the features of the old stack that was missing in the new
    stack =E2=80=94 multichannel reception =E2=80=94 is going to be merged =
in kernel
    2.6.36-rc1.  A corresponding libraw1394 update still needs to be
    written.  Hopefully I will get to that soon.
  - Last time when I tested firewire-net I encountered a kernel crash,
    see bugzilla.kernel.org.  eth1394 never became really reliable
    either, but it has been long ago that it crashed outright.  Hence,
    firewire-net still deserves some more care.  For now it remains
    marked EXPERIMENTAL in the kernel configurator.

=C2=B9http://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git;a=3Dshortlog;=
h=3Drefs/heads/fixes
=C2=B2https://ieee1394.wiki.kernel.org/index.php/Out-of-tree_Kernel_Drivers
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D--- ---=3D-
http://arcgraph.de/sr/



