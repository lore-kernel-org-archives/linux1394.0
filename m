Date: Fri, 23 Jul 2010 15:11:54 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev
	ABI v4 kernel header
In-Reply-To: <tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
Message-ID: <tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Just in case that there will be no objections to the corresponding
kernel patch, and somebody wants to try this stuff conveniently, I
pushed this out to kernel.org's libraw1394 mirror repo into its testing
branch.

git clone or pull:
    git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing

gitweb:
    http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=shortlog;h=refs/heads/testing

The "testing" branch is based on a "fixes" branch which in turn is based
on the "master" branch which is identical with Dan's canonical master
branch.

Sometime soon I am going to ask Dan to pull either what is currently in
"fixes" or what is currently in "testing", depending on what was merged
into the mainline kernel until then.  Linus will apparently open the
next merge window very soon; he might release 2.6.35 perhaps already
next week.


Current content of libraw1394.git fixes:
----------------------------------------
Peter Hurley (1):
      Fix for overlooked device HUP with 'firewire' stack

Stefan Richter (11):
      Fix double free in raw1394_destroy_handle.
      Add missing malloc failure checks.
      Fix raw1394_iso_stop on the new firewire backend.
      Treat the kernel's iso context handle as opaque item.
      Always imply iso shutdown in fw_destroy_handle
      tools/testlibraw: Fix a harmless format string bug.
      tools/dumpiso: Add write() return code checks, fix harmless format string bug.
      Do not use a random FW_CDEV_VERSION as our implemented ABI version
      Rename a few kernel ABI testing helpers.
      Fix FCP and ARM source node ID on new firewire backend.
      Filter incoming requests per card.

 src/dispatch.c     |   13 +---
 src/fw-iso.c       |   42 ++++++++-----
 src/fw.c           |  169 +++++++++++++++++++++++++++++++++++-----------------
 src/fw.h           |    2 +
 src/iso.c          |   10 ++--
 tools/dumpiso.c    |   22 ++++---
 tools/testlibraw.c |    4 +-
 7 files changed, 165 insertions(+), 97 deletions(-)

This works with current linux1394-2.6.git master branch and with any
mainline kernel version.


Current content of libraw1394.git testing:
------------------------------------------
Stefan Richter (2):
      Update struct fw_cdev_allocate usage for cdev ABI v4 kernel header
      Implement raw1394_(start_)phy_packet_write() on new firewire backend

 src/dispatch.c |    2 +-
 src/fw.c       |  103 ++++++++++++++++++++++++++++++++++++++++++++++---------
 src/fw.h       |    6 ++--
 3 files changed, 90 insertions(+), 21 deletions(-)

This works with current linux1394-2.6.git testing branch and with any
mainline kernel version.

linux1394-2.6.git testing or libraw1394.git testing may be rewritten
or deleted any time if they turn out to be a bad idea or if people
object to these patches.
-- 
Stefan Richter
-=====-==-=- -=== =-===
http://arcgraph.de/sr/





