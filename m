Date: Sat, 1 Jan 2011 20:32:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 2.6.37
Message-ID: <20110101203228.1a612a27@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux kernel 2.6.37 is going to be released very soon now.  It brings
among else the following changes to the FireWire drivers:

firewire-net:
  - Fix memory leaks.
  - Fix counting of transmit statistics.
  - Fix firewire-net blocking other FireWire I/O due to using up all
    transaction labels.

firewire-ohci:
  - Fix crashes or memory corruption during reception of large
    asynchronous requests or responses.  These bugs were for example
    experienced when using firewire-net.  Also fixed in 2.6.36.2,
    2.6.35.10, and 2.6.32.27.
  - Fix bugs with some PCI Express cards since 2.6.36, i.e. regressions
    after 2.6.35:  No interrupts were received from VIA VT6315, SBP-2
    traffic was corrupted with Agere FW643 rev 06.  (FW643 rev 07 was
    not affected.)  The fixes are also submitted for an upcoming
    2.6.36.y release.

firedtv:
  - Add support for DVB-S2 HD channels.  Finally!  (HD already worked
    on DVB-C and, I guess, DVB-T.)
  - Add a module parameter to adjust CA system IDs.  This is a
    workaround for users of Content Access Module and applications
    like MythTV, in cases when manufacturer ID of a CAM and CA system ID
    differ.

dv1394, eth1394, ieee1394, ohci1394, pcilynx, raw1394, sbp2, video1394:
  - These drivers, a.k.a. the Linux1394 driver stack, have been removed.
    firewire-ohci replaces ohci1394.
    firewire-core replaces ieee1394, raw1394, video1394.
    firewire-net replaces eth1394.
    firewire-sbp2 replaces sbp2.
    There is no replacement for dv1394 and pcilynx.
    The drivers firedtv, init_ohci1394_dma, and nosy are not affected
    by these replacements.

Known issues:
  - The rare and quirky controllers ALi M52xx, Apple UniNorth v1, NVIDIA
    NForce2 are even less well supported by firewire-ohci than by
    ohci1394.  I have an ALi M5271 + TI TSB41AB3 based card myself and
    hope to get around to fix the ALi issue eventually.
  - firewire-net still performs poorly.  Fixes for this by Clemens
    Ladisch and Maxim Levitsky are already queued up for merge in Linux
    2.6.38.
  - Audio playback of a certain group of audio devices (ones based on
    DICE chipset with EAP; supported by prerelease FFADO code) does not
    work yet.  This issue is still under investigation; I too have an
    affected device.
  - There were some ieee1394 based out-of-the-mainline drivers.  Of
    them, only lisight, an audio driver for iSight webcams, seems still
    useful.  I already started to reimplement lisight on top of
    firewire-core last summer but got distracted by work.

A happy new Gregorian calendar year to you all,
-- 
Stefan Richter
-=====-==-== ---= ----=
http://arcgraph.de/sr/



