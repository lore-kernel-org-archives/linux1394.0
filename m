Date: Tue, 7 Sep 2010 13:16:48 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: git pull: libraw1394 fixes
In-Reply-To: <4C5A8968.1090805@s5r6.in-berlin.de>
Message-ID: <tkrat.f44d70c3a13d4b21@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
	<AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
	<4C57CDD0.3000104@s5r6.in-berlin.de>
	<AANLkTi=R3=Q_MOckEgJMEOWesAqqgLWrtYjfZbztwaBp@mail.gmail.com>
	<4C5A8968.1090805@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,

after I said one month ago that I would address your comments on the
queued libraw1394 patches, I actually did so now. :-)

Please have a look at the rebuilt "fixes" branch at

    git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git fixes

and pull it into your master if all is well.  Changes since your review
are:
  - Removed bogus double-free patch.
  - Removed unnecessary hunks from 'Fix raw1394_iso_stop on firewire-core'.
  - Folded 'Update struct fw_cdev_allocate usage for cdev ABI v4...' into
    'Fix FCP and ARM source node ID on firewire-core'.
  - Added 'Be more careful when copying response...'.
  - Minor edits of some of the changelogs.

FFADO users who already ran the testing branch will see the return of a
"double free or corruption" crash dump at jackd exit.  Seems to be a
libffado bug and not a libraw1394 bug after all.

To summarize the contents of this patch queue again, as it has been a
long time since the individual patches were posted and the shortlog is
somewhat cryptic:

[firewire-core backend]
  - Device disconnection went undetected; fix by Peter Hurley.
  - Address range mapping (i.e. request reception) and hence some AV/C
    applications --- notably FFADO --- did not actually work except on
    the most trivial setups (only one peer node on the bus, permission
    only to that node's char device file).  The fix here requires
    kernel headers 2.6.36 or later at compile time and kernel 2.6.36 or
    later at runtime.
  - raw1394_read and other transactions with response payload wrote
    into the client's buffer even if a transaction did not succeed.
    Caused random misbehavior especially with buggy device firmwares and
    csr1212.c based client code.
  - Added a raw1394 feature that was initially missing in firewire-core:
    PHY packet transmission.  Requires 2.6.36 kernel headers and kernel
    or later.
  - Various small fixes.
[tools]
  - Cleanups, address compile warnings.

I will post the changelog and full diff in a follow-up, just in case that
anyone wants to comment on them.  Shortlog and diffstat:

Peter Hurley (1):
      Fix for overlooked device HUP with 'firewire' stack

Stefan Richter (12):
      Add missing malloc failure checks
      Fix raw1394_iso_stop on firewire-core
      Treat the kernel's iso context handle as opaque item
      Always imply iso shutdown in fw_destroy_handle
      tools/testlibraw: Fix a harmless format string bug
      tools/dumpiso: Add write() return code checks, fix harmless format string bug
      Do not use a random FW_CDEV_VERSION as our implemented ABI version
      Rename a few kernel ABI testing helpers
      Fix FCP and ARM source node ID on firewire-core
      Filter incoming requests per card
      Implement raw1394_(start_)phy_packet_write() on firewire-core
      Be more careful when copying response payloads on firewire-core

 src/dispatch.c     |    2 +-
 src/fw-iso.c       |   37 +++++---
 src/fw.c           |  276 +++++++++++++++++++++++++++++++++++++--------------
 src/fw.h           |    9 +-
 tools/dumpiso.c    |   22 +++--
 tools/testlibraw.c |    4 +-
 6 files changed, 244 insertions(+), 106 deletions(-)

After these updates there are of course still some things to do, all
concerning the firewire-core backend:
  - The device removal handling that was noted as incomplete last year
    or so still needs some care; i.e. handover to different default
    ioctl fd and iso ioctl fd if necessary (and if possible at all in a
    given situation).
  - Multichannel iso reception which became available with kernel 2.6.36
    still should be added to libraw1394.  Several weeks ago I started to
    implement it but got distracted by real life again.  I have got the
    simple part of context setup but still need to implement interrupt
    handling.
  - As an optimization, raw1394_read could be tweaked to use the
    kernel's Configuration ROM cache whenever a client attempts to read
    somewhere in the Config ROM, by means of FW_CDEV_IOC_GET_INFO.
    This would not only eliminate bus traffic, it would also make all
    the userspace Config ROM reading code much more robust.
Plus, readability of the codebase could be improved with more consistent
and obvious naming of "handle" variables (raw1394_handle vs. fw_handle_t
vs. ieee1394_handle pointers).
-- 
Stefan Richter
-=====-==-=- =--= --===
http://arcgraph.de/sr/




